#include <fcntl.h>
#include <linux/joystick.h>
#include <unistd.h>

#include <functional>
#include <optional>
#include <string>

#include "utils.h"

namespace gamepad {
struct GamepadInfo {
  std::string device_id;
  std::string name;
  int file_descriptor;
  bool alive;
  int vendor_id;
  int product_id;
};

std::optional<GamepadInfo> get_gamepad_info(const std::string& device);

// Whether the joystick node [device] (e.g. "/dev/input/js0") is a game
// controller. joydev also exposes devices that are not: an absolute mouse such
// as Sunshine's virtual one, and the motion sensors a DualSense reports as a
// separate device. Those have no joystick or gamepad buttons, or are marked as
// accelerometers. A device whose capabilities can't be read counts as a
// controller, so a real pad is never hidden.
bool is_gamepad(const std::string& device);

void listen(GamepadInfo* gamepad,
            const std::function<void(const js_event&)>& event_consumer);
}  // namespace gamepad