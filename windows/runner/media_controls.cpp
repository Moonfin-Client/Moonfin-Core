#include "media_controls.h"

#include <roapi.h>
#include <systemmediatransportcontrolsinterop.h>
#include <windows.foundation.h>
#include <windows.storage.streams.h>
#include <wrl/event.h>
#include <wrl/wrappers/corewrappers.h>

#include <flutter/standard_method_codec.h>

#include <cwchar>
#include <string>

#include "method_call_args.h"

namespace {

namespace media = ABI::Windows::Media;
using ABI::Windows::Foundation::ITypedEventHandler;
using ABI::Windows::Foundation::TimeSpan;
using Microsoft::WRL::Callback;
using Microsoft::WRL::ComPtr;
using Microsoft::WRL::Wrappers::HString;
using Microsoft::WRL::Wrappers::HStringReference;

// The wparam of a seek, above every SystemMediaTransportControlsButton.
constexpr WPARAM kSeekCommand = 0x100;

// A TimeSpan counts in 100 ns ticks.
constexpr INT64 kTicksPerMs = 10000;

template <typename T>
ComPtr<T> Factory(const wchar_t* class_name) {
  ComPtr<T> factory;
  RoGetActivationFactory(
      HStringReference(class_name,
                       static_cast<unsigned int>(std::wcslen(class_name)))
          .Get(),
      IID_PPV_ARGS(&factory));
  return factory;
}

// The UTF-8 string Dart sent under |key|, empty when it sent none.
HString Text(const flutter::EncodableMap& args, const char* key) {
  const std::string utf8 = method_call_args::GetString(args, key);
  const int size = static_cast<int>(utf8.size());
  std::wstring utf16(
      MultiByteToWideChar(CP_UTF8, 0, utf8.data(), size, nullptr, 0), L'\0');
  MultiByteToWideChar(CP_UTF8, 0, utf8.data(), size, utf16.data(),
                      static_cast<int>(utf16.size()));
  HString text;
  text.Set(utf16.c_str(), static_cast<unsigned int>(utf16.size()));
  return text;
}

TimeSpan Milliseconds(const flutter::EncodableMap& args, const char* key) {
  return {method_call_args::GetInt(args, key, 0) * kTicksPerMs};
}

}  // namespace

MediaControls::MediaControls(flutter::BinaryMessenger* messenger,
                             HWND top_level)
    : top_level_(top_level) {
  channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      messenger, "moonfin/media_controls",
      &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler([this](const auto& call, auto result) {
    HandleMethod(call, std::move(result));
  });
}

MediaControls::~MediaControls() {
  if (!controls_) {
    return;
  }
  Clear();
  controls_->remove_ButtonPressed(button_token_);
  ComPtr<media::ISystemMediaTransportControls2> seekable;
  if (SUCCEEDED(controls_.As(&seekable))) {
    seekable->remove_PlaybackPositionChangeRequested(seek_token_);
  }
}

void MediaControls::OnCommand(WPARAM command, LPARAM position_ms) {
  if (command == kSeekCommand) {
    channel_->InvokeMethod("seek",
                           std::make_unique<flutter::EncodableValue>(
                               static_cast<int64_t>(position_ms)));
    return;
  }
  const char* method = nullptr;
  switch (static_cast<media::SystemMediaTransportControlsButton>(command)) {
    case media::SystemMediaTransportControlsButton_Play:
      method = "play";
      break;
    case media::SystemMediaTransportControlsButton_Pause:
      method = "pause";
      break;
    case media::SystemMediaTransportControlsButton_Stop:
      method = "stop";
      break;
    case media::SystemMediaTransportControlsButton_Next:
      method = "next";
      break;
    case media::SystemMediaTransportControlsButton_Previous:
      method = "previous";
      break;
    default:
      return;
  }
  channel_->InvokeMethod(method, nullptr);
}

void MediaControls::HandleMethod(
    const flutter::MethodCall<flutter::EncodableValue>& call,
    std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
  const auto* args = std::get_if<flutter::EncodableMap>(call.arguments());
  const std::string& method = call.method_name();

  if (method == "clear") {
    Clear();
  } else if (method == "setMetadata" && args != nullptr) {
    SetMetadata(*args);
  } else if (method == "setPlayback" && args != nullptr) {
    SetPlayback(*args);
  } else {
    result->NotImplemented();
    return;
  }
  result->Success();
}

bool MediaControls::EnsureSession() {
  if (controls_) {
    return true;
  }
  const auto interop = Factory<ISystemMediaTransportControlsInterop>(
      RuntimeClass_Windows_Media_SystemMediaTransportControls);
  if (!interop ||
      FAILED(interop->GetForWindow(top_level_, IID_PPV_ARGS(&controls_)))) {
    controls_.Reset();
    return false;
  }

  // Windows raises both events off the runner's thread, so they only post.
  const HWND window = top_level_;
  controls_->add_ButtonPressed(
      Callback<ITypedEventHandler<
          media::SystemMediaTransportControls*,
          media::SystemMediaTransportControlsButtonPressedEventArgs*>>(
          [window](
              media::ISystemMediaTransportControls*,
              media::ISystemMediaTransportControlsButtonPressedEventArgs*
                  args) {
            media::SystemMediaTransportControlsButton button;
            if (SUCCEEDED(args->get_Button(&button))) {
              PostMessage(window, kCommandMessage,
                          static_cast<WPARAM>(button), 0);
            }
            return S_OK;
          })
          .Get(),
      &button_token_);
  ComPtr<media::ISystemMediaTransportControls2> seekable;
  if (SUCCEEDED(controls_.As(&seekable))) {
    seekable->add_PlaybackPositionChangeRequested(
        Callback<ITypedEventHandler<
            media::SystemMediaTransportControls*,
            media::PlaybackPositionChangeRequestedEventArgs*>>(
            [window](media::ISystemMediaTransportControls*,
                     media::IPlaybackPositionChangeRequestedEventArgs* args) {
              TimeSpan position;
              if (SUCCEEDED(args->get_RequestedPlaybackPosition(&position))) {
                PostMessage(
                    window, kCommandMessage, kSeekCommand,
                    static_cast<LPARAM>(position.Duration / kTicksPerMs));
              }
              return S_OK;
            })
            .Get(),
        &seek_token_);
  }

  controls_->put_IsPlayEnabled(true);
  controls_->put_IsPauseEnabled(true);
  controls_->put_IsStopEnabled(true);
  controls_->put_IsPreviousEnabled(true);
  return true;
}

void MediaControls::SetMetadata(const flutter::EncodableMap& args) {
  ComPtr<media::ISystemMediaTransportControlsDisplayUpdater> updater;
  if (!EnsureSession() || FAILED(controls_->get_DisplayUpdater(&updater))) {
    return;
  }
  updater->ClearAll();

  if (method_call_args::GetBool(args, "audio", false)) {
    ComPtr<media::IMusicDisplayProperties> music;
    ComPtr<media::IMusicDisplayProperties2> album;
    updater->put_Type(media::MediaPlaybackType_Music);
    if (SUCCEEDED(updater->get_MusicProperties(&music))) {
      music->put_Title(Text(args, "title").Get());
      music->put_Artist(Text(args, "artist").Get());
      if (SUCCEEDED(music.As(&album))) {
        album->put_AlbumTitle(Text(args, "album").Get());
      }
    }
  } else {
    ComPtr<media::IVideoDisplayProperties> video;
    updater->put_Type(media::MediaPlaybackType_Video);
    if (SUCCEEDED(updater->get_VideoProperties(&video))) {
      video->put_Title(Text(args, "title").Get());
      video->put_Subtitle(Text(args, "artist").Get());
    }
  }

  const HString art_url = Text(args, "artUrl");
  const auto uris = Factory<ABI::Windows::Foundation::IUriRuntimeClassFactory>(
      RuntimeClass_Windows_Foundation_Uri);
  const auto streams = Factory<
      ABI::Windows::Storage::Streams::IRandomAccessStreamReferenceStatics>(
      RuntimeClass_Windows_Storage_Streams_RandomAccessStreamReference);
  ComPtr<ABI::Windows::Foundation::IUriRuntimeClass> uri;
  ComPtr<ABI::Windows::Storage::Streams::IRandomAccessStreamReference>
      thumbnail;
  if (art_url.Get() != nullptr && uris && streams &&
      SUCCEEDED(uris->CreateUri(art_url.Get(), &uri)) &&
      SUCCEEDED(streams->CreateFromUri(uri.Get(), &thumbnail))) {
    updater->put_Thumbnail(thumbnail.Get());
  }
  updater->Update();
}

void MediaControls::SetPlayback(const flutter::EncodableMap& args) {
  if (!EnsureSession()) {
    return;
  }
  controls_->put_IsEnabled(true);
  controls_->put_IsNextEnabled(
      method_call_args::GetBool(args, "canGoNext", false));
  controls_->put_PlaybackStatus(
      method_call_args::GetBool(args, "playing", false)
          ? media::MediaPlaybackStatus_Playing
          : media::MediaPlaybackStatus_Paused);

  ComPtr<media::ISystemMediaTransportControls2> seekable;
  ComPtr<IInspectable> instance;
  ComPtr<media::ISystemMediaTransportControlsTimelineProperties> timeline;
  if (FAILED(controls_.As(&seekable)) ||
      FAILED(RoActivateInstance(
          HStringReference(
              RuntimeClass_Windows_Media_SystemMediaTransportControlsTimelineProperties)
              .Get(),
          &instance)) ||
      FAILED(instance.As(&timeline))) {
    return;
  }
  const TimeSpan start = {0};
  const TimeSpan end = Milliseconds(args, "durationMs");
  timeline->put_StartTime(start);
  timeline->put_MinSeekTime(start);
  timeline->put_Position(Milliseconds(args, "positionMs"));
  timeline->put_MaxSeekTime(end);
  timeline->put_EndTime(end);
  seekable->UpdateTimelineProperties(timeline.Get());
}

void MediaControls::Clear() {
  if (!controls_) {
    return;
  }
  ComPtr<media::ISystemMediaTransportControlsDisplayUpdater> updater;
  if (SUCCEEDED(controls_->get_DisplayUpdater(&updater))) {
    updater->ClearAll();
    updater->Update();
  }
  controls_->put_PlaybackStatus(media::MediaPlaybackStatus_Closed);
  controls_->put_IsEnabled(false);
}
