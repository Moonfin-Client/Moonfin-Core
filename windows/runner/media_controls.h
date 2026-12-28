#ifndef RUNNER_MEDIA_CONTROLS_H_
#define RUNNER_MEDIA_CONTROLS_H_

#include <windows.h>

#include <windows.media.h>
#include <wrl/client.h>

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>

#include <memory>

// The player's session in the System Media Transport Controls. Windows sends
// media keys and headset buttons to it while another window has focus, and
// shows its title and artwork in the media flyout. Dart drives it over
// moonfin/media_controls and gets the presses back on the same channel.
class MediaControls {
 public:
  // Carries a press from the system's thread to the runner's. WM_APP + 1 is
  // native_game's and WM_APP + 2 is the runner's own.
  static constexpr UINT kCommandMessage = WM_APP + 3;

  // |top_level| is the runner window, which owns the session and receives
  // kCommandMessage.
  MediaControls(flutter::BinaryMessenger* messenger, HWND top_level);
  ~MediaControls();

  MediaControls(const MediaControls&) = delete;
  MediaControls& operator=(const MediaControls&) = delete;

  // Hands a kCommandMessage on to Dart.
  void OnCommand(WPARAM command, LPARAM position_ms);

 private:
  void HandleMethod(
      const flutter::MethodCall<flutter::EncodableValue>& call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);

  // Opens the session on first use, so nothing shows before playback starts.
  bool EnsureSession();
  void SetMetadata(const flutter::EncodableMap& args);
  void SetPlayback(const flutter::EncodableMap& args);
  void Clear();

  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;
  HWND top_level_ = nullptr;
  Microsoft::WRL::ComPtr<ABI::Windows::Media::ISystemMediaTransportControls>
      controls_;
  EventRegistrationToken button_token_ = {};
  EventRegistrationToken seek_token_ = {};
};

#endif  // RUNNER_MEDIA_CONTROLS_H_
