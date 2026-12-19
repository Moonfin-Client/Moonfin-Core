#include "include/gamepads_linux/gamepads_linux_plugin.h"

#include <flutter_linux/flutter_linux.h>

#include <atomic>
#include <cstdlib>
#include <iostream>
#include <map>
#include <optional>
#include <sstream>
#include <thread>

#include "connection_listener.h"
#include "gamepad.h"

#define GAMEPADS_LINUX_PLUGIN(obj)                                     \
  (G_TYPE_CHECK_INSTANCE_CAST((obj), gamepads_linux_plugin_get_type(), \
                              GamepadsLinuxPlugin))

struct _GamepadsLinuxPlugin {
  GObject parent_instance;
};

G_DEFINE_TYPE(GamepadsLinuxPlugin, gamepads_linux_plugin, g_object_get_type())

static FlMethodChannel* channel;

bool keep_reading_events = false;
std::map<std::string, gamepad::GamepadInfo> gamepads = {};

// Steam Input reads the real controllers and hands the app a virtual one,
// which it holds back while the Steam overlay is open. The real ones keep
// reporting, so they're dropped the way SDL drops them. Steam sets these for
// the apps it launches, and they don't change while the app runs.
static const std::optional<std::vector<uint32_t>> steam_allowed =
    parse_vid_pid_list(std::getenv("SDL_GAMECONTROLLER_IGNORE_DEVICES_EXCEPT"));
static const std::optional<std::vector<uint32_t>> steam_ignored =
    parse_vid_pid_list(std::getenv("SDL_GAMECONTROLLER_IGNORE_DEVICES"));
static std::atomic<int> steam_virtual_pads{0};

static std::optional<std::string> parse_event_type(js_event event) {
  switch (event.type & ~JS_EVENT_INIT) {
    case JS_EVENT_BUTTON: {
      return "button";
    }
    case JS_EVENT_AXIS: {
      return "analog";
    }
    default: {
      // Called from a detached input thread, so skip unknown events rather
      // than throwing and taking the app down with std::terminate.
      std::cerr << "Unknown event type " << event.type << std::endl;
      return std::nullopt;
    }
  }
}

static void emit_gamepad_event(gamepad::GamepadInfo* gamepad,
                               const js_event& event) {
  if (channel) {
    if (should_ignore_controller(gamepad->vendor_id, gamepad->product_id,
                                 steam_allowed, steam_ignored,
                                 steam_virtual_pads.load() > 0)) {
      return;
    }
    std::optional<std::string> type = parse_event_type(event);
    if (!type) {
      return;
    }
    g_autoptr(FlValue) map = fl_value_new_map();
    fl_value_set_string(map, "gamepadId",
                        fl_value_new_string(gamepad->device_id.c_str()));
    fl_value_set_string(map, "time", fl_value_new_int(event.time));
    fl_value_set_string(map, "type",
                        fl_value_new_string(type->c_str()));
    fl_value_set_string(
        map, "key", fl_value_new_string(std::to_string(event.number).c_str()));
    fl_value_set_string(map, "value", fl_value_new_float(event.value));
    fl_value_set_string(map, "vendorId", fl_value_new_int(gamepad->vendor_id));
    fl_value_set_string(map, "productId",
                        fl_value_new_int(gamepad->product_id));
    fl_method_channel_invoke_method(channel, "onGamepadEvent", map, nullptr,
                                    nullptr, nullptr);
  }
}

static void respond_not_found(FlMethodCall* method_call) {
  g_autoptr(FlMethodResponse) response =
      FL_METHOD_RESPONSE(fl_method_not_implemented_response_new());
  fl_method_call_respond(method_call, response, nullptr);
}

static void respond(FlMethodCall* method_call, FlValue* value) {
  g_autoptr(FlMethodResponse) response =
      FL_METHOD_RESPONSE(fl_method_success_response_new(value));
  fl_method_call_respond(method_call, response, nullptr);
}

static void gamepads_linux_plugin_handle_method_call(
    GamepadsLinuxPlugin* self,
    FlMethodCall* method_call) {
  const gchar* method = fl_method_call_get_name(method_call);

  if (strcmp(method, "listGamepads") == 0) {
    g_autoptr(FlValue) list = fl_value_new_list();
    for (auto [device_id, gamepad] : gamepads) {
      g_autoptr(FlValue) map = fl_value_new_map();
      fl_value_set(map, fl_value_new_string("id"),
                   fl_value_new_string(device_id.c_str()));
      fl_value_set(map, fl_value_new_string("name"),
                   fl_value_new_string(gamepad.name.c_str()));
      fl_value_append(list, map);
    }
    respond(method_call, list);
  } else {
    respond_not_found(method_call);
  }
}

static void method_call_cb([[maybe_unused]] FlMethodChannel* flutter_channel,
                           FlMethodCall* method_call,
                           gpointer user_data) {
  GamepadsLinuxPlugin* plugin = GAMEPADS_LINUX_PLUGIN(user_data);
  gamepads_linux_plugin_handle_method_call(plugin, method_call);
}

void gamepads_linux_plugin_register_with_registrar(
    FlPluginRegistrar* registrar) {
  GamepadsLinuxPlugin* plugin = GAMEPADS_LINUX_PLUGIN(
      g_object_new(gamepads_linux_plugin_get_type(), nullptr));

  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  channel = fl_method_channel_new(fl_plugin_registrar_get_messenger(registrar),
                                  "xyz.luan/gamepads", FL_METHOD_CODEC(codec));

  fl_method_channel_set_method_call_handler(
      channel, method_call_cb, g_object_ref(plugin), g_object_unref);

  g_object_unref(plugin);
}

void process_connection_event(gamepad::GamepadInfo* gamepad) {
  gamepad::listen(gamepad, [gamepad](const js_event& value) {
    emit_gamepad_event(gamepad, value);
  });
}

void event_loop_start() {
  connection_listener::listen(
      &keep_reading_events,
      [](const connection_listener::ConnectionEvent& event) {
        std::string key = event.device_id;
        if (event.type == connection_listener::ConnectionEventType::CONNECTED &&
            !gamepad::is_gamepad(key)) {
          std::cout << "Not a gamepad; skipping " << key << std::endl;
          return;
        }
        std::optional<gamepad::GamepadInfo> existingGamepad = gamepads[key];
        if (event.type == connection_listener::ConnectionEventType::CONNECTED) {
          if (existingGamepad && existingGamepad->alive) {
            std::cout << "Existing gamepad found; skipping" << std::endl;
            return;
          }

          std::optional<gamepad::GamepadInfo> info =
              gamepad::get_gamepad_info(key);
          if (!info) {
            std::cerr << "Unable to open joystick for reading " << key
                      << std::endl;
            return;
          }

          std::cout << "Gamepad connected " << key << " - " << info->name
                    << std::endl;
          gamepads[key] = *info;
          if (is_steam_virtual_controller(info->vendor_id, info->product_id)) {
            steam_virtual_pads++;
          }

          std::thread input_thread(process_connection_event, &gamepads[key]);
          input_thread.detach();
        } else {
          std::cout << "Gamepad disconnected " << key << std::endl;
          if (existingGamepad) {
            if (existingGamepad->alive &&
                is_steam_virtual_controller(existingGamepad->vendor_id,
                                            existingGamepad->product_id)) {
              steam_virtual_pads--;
            }
            gamepads[key].alive = false;
            gamepads.erase(key);
          }
        }
      });
}

static void gamepads_linux_plugin_dispose(GObject* object) {
  keep_reading_events = false;
  G_OBJECT_CLASS(gamepads_linux_plugin_parent_class)->dispose(object);
}

static void gamepads_linux_plugin_class_init(GamepadsLinuxPluginClass* klass) {
  G_OBJECT_CLASS(klass)->dispose = gamepads_linux_plugin_dispose;
}

static void gamepads_linux_plugin_init(GamepadsLinuxPlugin* self) {
  keep_reading_events = true;

  std::thread event_loop_thread(event_loop_start);
  event_loop_thread.detach();
}
