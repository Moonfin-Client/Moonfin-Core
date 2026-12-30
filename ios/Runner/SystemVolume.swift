import MediaPlayer
import UIKit

/// Sets the device volume, which iOS only allows through the slider inside an
/// MPVolumeView. iOS hides its own volume slider while that view is on screen,
/// so the view goes in for a change and comes out once the changes stop.
@MainActor
final class SystemVolume {
  static let shared = SystemVolume()

  let volumeView = MPVolumeView(frame: CGRect(x: -400, y: -400, width: 200, height: 40))
  private var target: Float = 0
  private var isReady = false
  private var removal: DispatchWorkItem?

  private init() {
    volumeView.alpha = 0.01
  }

  func set(_ volume: Float, completion: @escaping () -> Void = {}) {
    target = volume
    if volumeView.window == nil {
      isReady = false
      UIApplication.shared.connectedScenes
        .compactMap { ($0 as? UIWindowScene)?.keyWindow }.first?
        .addSubview(volumeView)
    }
    if isReady {
      apply()
      completion()
    } else {
      // The slider ignores a value set right after the view goes in.
      DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
        self.isReady = true
        self.apply()
        completion()
      }
    }

    // Waits for the volume to settle, or iOS shows its slider for the last change.
    removal?.cancel()
    let work = DispatchWorkItem { self.volumeView.removeFromSuperview() }
    removal = work
    DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: work)
  }

  private func apply() {
    volumeView.subviews.lazy.compactMap { $0 as? UISlider }.first?.value = target
  }
}
