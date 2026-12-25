import ImageIO
import UniformTypeIdentifiers
import BackgroundTasks
import Flutter
import UIKit
import AVKit
import GoogleCast
import UserNotifications
import WidgetKit
import moonfin_game_host

private final class NativeCastEventStreamHandler: NSObject, FlutterStreamHandler {
  weak var appDelegate: AppDelegate?

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    appDelegate?.castEventSink = events
    appDelegate?.emitGoogleCastEvent(
      state: appDelegate?.currentCastSession() != nil ? "connected" : "disconnected"
    )
    appDelegate?.emitCurrentGoogleCastStatus()
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    appDelegate?.castEventSink = nil
    return nil
  }
}

private final class NativeDlnaEventStreamHandler: NSObject, FlutterStreamHandler {
  weak var appDelegate: AppDelegate?

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    appDelegate?.dlnaController.setEventSink { event in events(event) }
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    appDelegate?.dlnaController.setEventSink(nil)
    return nil
  }
}

private final class NativeAirPlayEventStreamHandler: NSObject, FlutterStreamHandler {
  weak var appDelegate: AppDelegate?

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    appDelegate?.airPlayController.setEventSink { event in events(event) }
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    appDelegate?.airPlayController.setEventSink(nil)
    return nil
  }
}

@main
@objc class AppDelegate: FlutterAppDelegate, GCKSessionManagerListener {
  private static let isSimulator: Bool = {
    #if targetEnvironment(simulator)
      return true
    #else
      return false
    #endif
  }()

  private let castDiscoveryDelaySeconds: TimeInterval = 1.5
  private let castSessionStartTimeoutSeconds: TimeInterval = 15
  // The Cast SDK reports to Google once it starts, so it waits until it's needed.
  private var hasConfiguredGoogleCast = false
  private var castWasActive: Bool {
    get { UserDefaults.standard.bool(forKey: "moonfin.castWasActive") }
    set { UserDefaults.standard.set(newValue, forKey: "moonfin.castWasActive") }
  }
  private var isCastDiscoveryActive = false
  private var pendingCastRequest: PendingCastRequest?
  private var castErrorReported = false
  private var pendingCastTimeoutWorkItem: DispatchWorkItem?
  private let castEventStreamHandler = NativeCastEventStreamHandler()
  private let dlnaEventStreamHandler = NativeDlnaEventStreamHandler()
  private let airPlayEventStreamHandler = NativeAirPlayEventStreamHandler()
  fileprivate let dlnaController = DlnaController()
  fileprivate let airPlayController = AirPlayController()
  fileprivate var castEventSink: FlutterEventSink?

  private var aetherVideoChannel: AetherVideoChannel?
  private var nativeVideoChannel: NativeApplePlayerChannel?
  private var pipController: IosPiPController?
  private var themeMusicChannel: AppleTvThemeMusicChannel?
  private var arcadeSoundChannel: AppleArcadeSoundChannel?
  private var previewChannel: AppleTvPreviewChannel?
  private var sfSymbolChannel: FlutterMethodChannel?

  private struct PendingCastRequest {
    let targetId: String
    let streamUrl: URL
    let contentType: String?
    let title: String
    let subtitle: String?
    let posterUrl: URL?
    let queueItems: [[String: Any]]
    let startPositionTicks: Int64?
    let autoplay: Bool
    let result: FlutterResult
  }

  /// Resolves the root `FlutterViewController` from the active window scene.
  ///
  /// Under the UIScene lifecycle the window is owned by `SceneDelegate`, so the
  /// controller is no longer reachable via `self.window` at launch time and
  /// must be looked up from the connected scenes when a channel call needs it.
  private var flutterViewController: FlutterViewController? {
    // Prefer the foreground-active scene so a background or placeholder scene can't
    // shadow the live Flutter window and leave PiP without a host view.
    let scenes = UIApplication.shared.connectedScenes
      .compactMap { $0 as? UIWindowScene }
      .sorted {
        Self.sceneActivationRank($0.activationState) < Self.sceneActivationRank($1.activationState)
      }
    for windowScene in scenes {
      let windows = windowScene.windows
      let keyed = windows.first(where: { $0.isKeyWindow }) ?? windows.first
      if let controller = keyed?.rootViewController as? FlutterViewController {
        return controller
      }
    }
    // Fallback for the legacy (non-scene) path.
    return window?.rootViewController as? FlutterViewController
  }

  private static func sceneActivationRank(_ state: UIScene.ActivationState) -> Int {
    switch state {
    case .foregroundActive: return 0
    case .foregroundInactive: return 1
    case .background: return 2
    case .unattached: return 3
    @unknown default: return 4
    }
  }

  private func topViewController(from root: UIViewController?) -> UIViewController? {
    guard let root else { return nil }
    if let nav = root as? UINavigationController {
      return topViewController(from: nav.visibleViewController)
    }
    if let tab = root as? UITabBarController {
      return topViewController(from: tab.selectedViewController)
    }
    if let presented = root.presentedViewController {
      return topViewController(from: presented)
    }
    return root
  }

  // One explicit engine for the whole app. The phone UI scene and the CarPlay
  // scene both use it, and starting it in didFinishLaunchingWithOptions makes
  // Dart run even when iOS launches the app for CarPlay only (no window scene,
  // so a storyboard-created implicit engine would never exist).
  let sharedEngine = FlutterEngine(name: "moonfin")
  private var engineStarted = false
  private var gameChannel: NativeGameChannel?

  /// Auto-download subscription checks while the app is in the background.
  /// Registered before launch finishes (a BGTaskScheduler rule) and driven
  /// from Dart over `backgroundRefreshChannel`.
  private(set) var backgroundRefresh: BackgroundRefreshScheduler?
  private var backgroundRefreshChannel: FlutterMethodChannel?

  func startEngineIfNeeded() {
    guard !engineStarted else { return }
    engineStarted = true
    sharedEngine.run()
    GeneratedPluginRegistrant.register(with: sharedEngine)
    if let registrar = sharedEngine.registrar(forPlugin: "moonfin_game_host") {
      gameChannel = NativeGameChannel(registrar: registrar)
    }
    setUpPlatformChannels(messenger: sharedEngine.binaryMessenger)
  }

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Starting it here lets a cast that was still running when the app closed
    // reconnect.
    if castWasActive {
      configureGoogleCast()
      castWasActive = currentCastSession() != nil
    }
    startEngineIfNeeded()
    registerBackgroundRefresh()

    let launched = super.application(application, didFinishLaunchingWithOptions: launchOptions)

    // firebase_messaging swizzles the notification-center delegate, which stops
    // flutter_local_notifications from presenting while the app is foreground and
    // from receiving action taps. Hand the delegate back to FlutterAppDelegate,
    // which forwards to both plugins. Firebase's separate APNs handling is
    // untouched, so push registration still works.
    if #available(iOS 10.0, *), let delegate = self as? UNUserNotificationCenterDelegate {
      UNUserNotificationCenter.current().delegate = delegate
    }

    return launched
  }

  private func registerBackgroundRefresh() {
    guard backgroundRefresh == nil,
      let bundleId = Bundle.main.bundleIdentifier,
      let channel = backgroundRefreshChannel
    else { return }
    let scheduler = BackgroundRefreshScheduler(
      bundleIdentifier: bundleId,
      scheduler: BGTaskScheduler.shared,
      defaults: .standard,
      runner: { budgetSeconds, completion in
        // When the task itself launched the app, Dart's main() may not have
        // bound the channel yet; retry for a few seconds. Once bound, the Dart
        // side parks the call until its services are up.
        Self.performRefresh(
          on: channel,
          deadline: Date(timeIntervalSinceNow: TimeInterval(budgetSeconds)),
          completion: completion
        )
      }
    )
    scheduler.register()
    backgroundRefresh = scheduler
  }

  private static func performRefresh(
    on channel: FlutterMethodChannel,
    deadline: Date,
    completion: @escaping (Bool) -> Void
  ) {
    DispatchQueue.main.async {
      let remaining = Int(deadline.timeIntervalSinceNow.rounded(.down))
      guard remaining > 2 else {
        completion(false)
        return
      }
      channel.invokeMethod("performRefresh", arguments: ["budgetSeconds": remaining]) { result in
        if let flutterResult = result as? NSObject, flutterResult === FlutterMethodNotImplemented {
          // Dart has not bound the channel yet (cold launch by the task).
          DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            performRefresh(on: channel, deadline: deadline, completion: completion)
          }
          return
        }
        completion((result as? Bool) ?? false)
      }
    }
  }

  private func setUpBackgroundRefreshChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "com.moonfin/background_refresh",
      binaryMessenger: messenger
    )
    backgroundRefreshChannel = channel
    channel.setMethodCallHandler { [weak self] call, result in
      switch call.method {
      case "configure":
        let args = call.arguments as? [String: Any]
        let enabled = args?["enabled"] as? Bool ?? false
        self?.backgroundRefresh?.configure(enabled: enabled)
        result(nil)
      case "refreshStatus":
        switch UIApplication.shared.backgroundRefreshStatus {
        case .available: result("available")
        case .denied: result("denied")
        case .restricted: result("restricted")
        @unknown default: result("unknown")
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  /// Free space on the volume holding the downloads, for the checks that
  /// refuse an episode that would not fit.
  private func setUpDeviceStorageChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(
      name: "com.moonfin/device_storage",
      binaryMessenger: messenger
    )
    channel.setMethodCallHandler { call, result in
      guard call.method == "freeBytes" else {
        result(FlutterMethodNotImplemented)
        return
      }
      let args = call.arguments as? [String: Any]
      let path = args?["path"] as? String ?? NSHomeDirectory()
      let values = try? URL(fileURLWithPath: path).resourceValues(
        forKeys: [.volumeAvailableCapacityForImportantUsageKey]
      )
      if let free = values?.volumeAvailableCapacityForImportantUsage {
        result(Int(free))
      } else {
        result(nil)
      }
    }
  }

  private func setUpAppIconChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "moonfin/app_icon", binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      switch call.method {
      case "current":
        result(UIApplication.shared.alternateIconName)
      case "set":
        UIApplication.shared.setAlternateIconName(call.arguments as? String) { error in
          DispatchQueue.main.async {
            result(error.map {
              FlutterError(code: "set_failed", message: $0.localizedDescription, details: nil)
            })
          }
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  private func setUpWidgetChannel(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: "moonfin/ios_widgets", binaryMessenger: messenger)
    let writes = DispatchQueue(label: "org.moonfin.widgets.cache")
    channel.setMethodCallHandler { call, result in
      let folder = MoonfinWidgetStorage.container
      if call.method == "isAvailable" {
        result(folder != nil)
        return
      }
      guard ["update", "clear", "palette"].contains(call.method) else {
        result(FlutterMethodNotImplemented)
        return
      }
      guard let folder else {
        // Sideloads without an App Group can still request an empty timeline.
        if call.method == "clear" { WidgetCenter.shared.reloadAllTimelines() }
        result(nil)
        return
      }

      writes.async {
        let response: Any?
        do {
          switch call.method {
          case "clear":
            if let keep = call.arguments as? String,
               MoonfinWidgetStorage.load(String.self, filename: Self.widgetOwnerFile, in: folder) == keep {
              response = nil
              break
            }
            defer { WidgetCenter.shared.reloadAllTimelines() }
            var clearError: Error?
            // Try both operations so either can hide the old snapshots if the other fails.
            do {
              try MoonfinWidgetStorage.invalidateSnapshots(in: folder)
            } catch {
              clearError = error
            }
            for filename in Set(MoonfinWidgetSection.allCases.map(\.filename))
              .union(Self.oldWidgetCacheFiles + [Self.widgetOwnerFile]) {
              do {
                try Self.removeWidgetCache(folder.appendingPathComponent(filename))
              } catch {
                clearError = clearError ?? error
              }
            }
            if let clearError { throw clearError }
            response = nil
          case "palette":
            guard let values = call.arguments as? [String: UInt32],
                  let background = values["background"], let surface = values["surface"],
                  let text = values["text"], let accent = values["accent"]
            else { throw CocoaError(.coderInvalidValue) }
            let palette = MoonfinWidgetPalette(background: background, surface: surface, text: text, accent: accent)
            if palette != .load() {
              try MoonfinWidgetStorage.save(palette, to: folder.appendingPathComponent("widget-palette.json"))
              WidgetCenter.shared.reloadAllTimelines()
            }
            response = nil
          default:
            guard let payload = call.arguments as? [String: Any],
                  let owner = payload["owner"] as? String
            else { throw CocoaError(.coderInvalidValue) }
            let generation = try MoonfinWidgetStorage.generation(in: folder)
            try MoonfinWidgetStorage.save(owner, to: folder.appendingPathComponent(Self.widgetOwnerFile))
            let homeSections = MoonfinWidgetSection.allCases.filter { $0 != .lockScreen }
            var updatedSections = Set<MoonfinWidgetSection>()
            var failedSections = [String]()
            defer {
              // A Home Screen widget can show any feed, regardless of its gallery kind.
              if !updatedSections.isEmpty {
                for section in homeSections {
                  WidgetCenter.shared.reloadTimelines(ofKind: section.kind)
                }
              }
              if updatedSections.contains(.continueWatching) {
                WidgetCenter.shared.reloadTimelines(ofKind: MoonfinWidgetSection.lockScreen.kind)
              }
            }
            for section in homeSections {
              guard let records = payload[section.rawValue] as? [[String: Any]] else { continue }
              let items = records.prefix(6).compactMap(Self.widgetItem)
              let previous = MoonfinWidgetSnapshot.load(section, in: folder)
              if previous?.items == items, (previous?.expiresAt.timeIntervalSinceNow ?? 0) >= 12 * 3600 {
                continue
              }
              let snapshot = MoonfinWidgetSnapshot(items: items, updatedAt: Date(), generation: generation)
              do {
                try MoonfinWidgetStorage.save(snapshot, to: folder.appendingPathComponent(section.filename))
                updatedSections.insert(section)
              } catch {
                failedSections.append(section.rawValue)
              }
            }
            response = failedSections.isEmpty ? nil : FlutterError(
              code: "widget_cache_failed", message: nil, details: failedSections
            )
          }
        } catch {
          response = FlutterError(code: "widget_cache_failed", message: nil, details: nil)
        }
        DispatchQueue.main.async { result(response) }
      }
    }
  }

  private static let oldWidgetCacheFiles = ["continue-watching.json", "widget-library.json"]
  // Switching to any other account clears the snapshots, so this file always names their writer.
  private static let widgetOwnerFile = "widget-owner.json"

  private static func removeWidgetCache(_ url: URL) throws {
    do {
      try FileManager.default.removeItem(at: url)
    } catch CocoaError.fileNoSuchFile {}
  }

  private static func widgetItem(_ values: [String: Any]) -> MoonfinWidgetItem? {
    guard let id = values["id"] as? String,
          let title = values["title"] as? String,
          let rawURL = values["destination"] as? String,
          let destination = URLComponents(string: rawURL),
          destination.scheme == "moonfin", destination.host == "play" || destination.host == "item",
          let url = destination.url
    else { return nil }
    return MoonfinWidgetItem(
      id: id, title: title,
      detail: values["detail"] as? String, subtitle: values["subtitle"] as? String,
      progress: (values["progress"] as? Double).flatMap { $0.isFinite ? min(1, max(0, $0)) : nil },
      minutesLeft: values["minutesLeft"] as? Int, destination: url,
      poster: widgetJPEG(values["poster"], maxSide: 360),
      backdrop: widgetJPEG(values["backdrop"], maxSide: 620)
    )
  }

  private static func widgetJPEG(_ value: Any?, maxSide: Int) -> Data? {
    guard let input = (value as? FlutterStandardTypedData)?.data,
          input.count <= 1536 * 1024,
          let source = CGImageSourceCreateWithData(input as CFData, [kCGImageSourceShouldCache: false] as CFDictionary),
          let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any],
          let width = properties[kCGImagePropertyPixelWidth] as? Int, (1...8192).contains(width),
          let height = properties[kCGImagePropertyPixelHeight] as? Int, (1...8192).contains(height),
          width * height <= 40_000_000,
          let image = CGImageSourceCreateThumbnailAtIndex(source, 0, [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: maxSide,
          ] as CFDictionary)
    else { return nil }
    let data = NSMutableData()
    guard let destination = CGImageDestinationCreateWithData(data, UTType.jpeg.identifier as CFString, 1, nil)
    else { return nil }
    CGImageDestinationAddImage(destination, image, [kCGImageDestinationLossyCompressionQuality: 0.78] as CFDictionary)
    return CGImageDestinationFinalize(destination) ? data as Data : nil
  }

  private func setUpPlatformChannels(messenger: FlutterBinaryMessenger) {
    setUpWidgetChannel(messenger: messenger)
    setUpBackgroundRefreshChannel(messenger: messenger)
    setUpDeviceStorageChannel(messenger: messenger)
    setUpAppIconChannel(messenger: messenger)

    let storageChannel = FlutterMethodChannel(
      name: "com.moonfin/ios_storage",
      binaryMessenger: messenger
    )

    let sfSymbolChannel = FlutterMethodChannel(
      name: "moonfin/sf_symbols",
      binaryMessenger: messenger
    )
    self.sfSymbolChannel = sfSymbolChannel
    sfSymbolChannel.setMethodCallHandler { (call, result) in
      guard call.method == "render",
        let args = call.arguments as? [String: Any],
        let name = args["name"] as? String
      else {
        result(FlutterMethodNotImplemented)
        return
      }
      let size = CGFloat(args["size"] as? Double ?? 18)
      let scale = CGFloat(args["scale"] as? Double ?? 2)
      let color = UIColor(
        red: CGFloat(args["r"] as? Double ?? 1),
        green: CGFloat(args["g"] as? Double ?? 1),
        blue: CGFloat(args["b"] as? Double ?? 1),
        alpha: CGFloat(args["a"] as? Double ?? 1)
      )
      let config = UIImage.SymbolConfiguration(pointSize: size, weight: .regular)
      guard let symbol = UIImage(systemName: name, withConfiguration: config) else {
        result(nil)
        return
      }
      let tinted = symbol.withTintColor(color, renderingMode: .alwaysOriginal)
      let format = UIGraphicsImageRendererFormat()
      format.scale = scale
      let renderer = UIGraphicsImageRenderer(size: tinted.size, format: format)
      let data = renderer.pngData { _ in tinted.draw(at: .zero) }
      result(FlutterStandardTypedData(bytes: data))
    }

      // Theme music + inline previews: AVFoundation channels shared with tvOS
      // (same channel names, so the Dart callers work unchanged on iOS).
      self.themeMusicChannel = AppleTvThemeMusicChannel(messenger: messenger)
      self.arcadeSoundChannel = AppleArcadeSoundChannel(messenger: messenger)
      // FlutterEngine isn't a FlutterTextureRegistry on iOS, so the registry
      // has to come off a plugin registrar.
      if let previewRegistrar = sharedEngine.registrar(forPlugin: "moonfin_appletv_preview") {
        self.previewChannel = AppleTvPreviewChannel(
          messenger: messenger, textures: previewRegistrar.textures())
      }

      // AetherEngine playback: control/event channels, the UiKitView video
      // surface factory, and PiP (which owns the org.moonfin.ios/pip channel).
      let aetherChannel = AetherVideoChannel(messenger: messenger)
      self.aetherVideoChannel = aetherChannel
      // The native player option plays video through the Apple TV player,
      // which has its own channel and its own wrapper around the shared engine.
      let nativeChannel = NativeApplePlayerChannel(
        messenger: messenger,
        textures: sharedEngine.registrar(forPlugin: "moonfin_native_apple_player")?.textures(),
        rootProvider: { [weak self] in self?.flutterViewController })
      self.nativeVideoChannel = nativeChannel
      let pip = IosPiPController(
        messenger: messenger,
        wrapperProvider: { [weak nativeChannel, weak aetherChannel] in
          nativeChannel?.activePlayer ?? aetherChannel?.playerIfCreated
        },
        engine: AetherPlayerWrapper.sharedEngine())
      self.pipController = pip
      nativeChannel.onPlayerChanged = { [weak pip] in pip?.rebind() }
      if let registrar = sharedEngine.registrar(forPlugin: "moonfin_aether_video") {
        registrar.register(
          AetherVideoViewFactory(
            messenger: messenger,
            wrapperProvider: { [weak aetherChannel] in
              aetherChannel?.player ?? AetherPlayerWrapper()
            }),
          withId: AetherVideoViewFactory.viewType)
      }

    let castChannel = FlutterMethodChannel(
      name: "com.moonfin/native_cast",
      binaryMessenger: messenger
    )
    let castEventsChannel = FlutterEventChannel(
      name: "com.moonfin/native_cast_events",
      binaryMessenger: messenger
    )
    castEventStreamHandler.appDelegate = self
    castEventsChannel.setStreamHandler(castEventStreamHandler)

    let dlnaChannel = FlutterMethodChannel(
      name: "com.moonfin/native_dlna",
      binaryMessenger: messenger
    )
    let dlnaEventsChannel = FlutterEventChannel(
      name: "com.moonfin/native_dlna_events",
      binaryMessenger: messenger
    )
    dlnaEventStreamHandler.appDelegate = self
    dlnaEventsChannel.setStreamHandler(dlnaEventStreamHandler)

    let airPlayEventsChannel = FlutterEventChannel(
      name: "com.moonfin/native_airplay_events",
      binaryMessenger: messenger
    )
    airPlayEventStreamHandler.appDelegate = self
    airPlayEventsChannel.setStreamHandler(airPlayEventStreamHandler)

    dlnaChannel.setMethodCallHandler { [weak self] (call, result) in
      guard let self else {
        result(
          FlutterError(
            code: "DLNA_UNAVAILABLE",
            message: "AppDelegate not available.",
            details: nil
          )
        )
        return
      }

      switch call.method {
      case "discoverDlnaTargets":
        self.dlnaController.discoverTargets { targets in
          result(targets)
        }
      case "startDlnaDiscovery":
        self.dlnaController.startContinuousDiscovery()
        result(nil)
      case "stopDlnaDiscovery":
        self.dlnaController.stopContinuousDiscovery()
        result(nil)
      case "playToDlnaDevice":
        guard let args = call.arguments as? [String: Any],
              let targetId = args["targetId"] as? String,
              let streamUrl = args["streamUrl"] as? String,
              let title = args["title"] as? String else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid DLNA playback arguments.",
              details: nil
            )
          )
          return
        }
        let startPositionTicks = (args["startPositionTicks"] as? NSNumber)?.int64Value
        self.dlnaController.playToDevice(
          targetId: targetId,
          streamUrl: streamUrl,
          title: title,
          mimeType: args["mimeType"] as? String ?? "video/*",
          dlnaFeatures: args["dlnaFeatures"] as? String ?? "*",
          startPositionTicks: startPositionTicks,
          durationTicks: (args["durationTicks"] as? NSNumber)?.int64Value
        ) { error in
          if let error {
            // A newer cast or a Stop took over while this one was starting.
            let superseded: Bool
            if case DlnaError.castSuperseded = error { superseded = true } else { superseded = false }
            result(
              FlutterError(
                code: superseded ? "DLNA_CAST_SUPERSEDED" : "DLNA_PLAY_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(nil)
          }
        }
      case "pauseDlna":
        self.dlnaController.pause { error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_ACTION_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(nil)
          }
        }
      case "playDlna":
        self.dlnaController.play { error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_ACTION_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(nil)
          }
        }
      case "seekDlna":
        guard let args = call.arguments as? [String: Any],
              let positionTicks = (args["positionTicks"] as? NSNumber)?.int64Value,
              positionTicks >= 0 else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid positionTicks.",
              details: nil
            )
          )
          return
        }
        self.dlnaController.seek(positionTicks: positionTicks) { error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_ACTION_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(nil)
          }
        }
      case "stopDlna":
        self.dlnaController.stop { error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_ACTION_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(nil)
          }
        }
      case "getDlnaVolume":
        self.dlnaController.getVolume { volume, error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_ACTION_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(volume)
          }
        }
      case "setDlnaVolume":
        guard let args = call.arguments as? [String: Any],
              let volume = (args["volume"] as? NSNumber)?.doubleValue else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid volume.",
              details: nil
            )
          )
          return
        }
        self.dlnaController.setVolume(volume) { error in
          if let error {
            result(
              FlutterError(
                code: "DLNA_ACTION_FAILED",
                message: error.localizedDescription,
                details: nil
              )
            )
          } else {
            result(nil)
          }
        }
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    storageChannel.setMethodCallHandler { (call, result) in
      if call.method == "excludeFromBackup" {
        guard let args = call.arguments as? [String: Any],
              let path = args["path"] as? String else {
          result(FlutterError(code: "BAD_ARGS", message: "Missing path", details: nil))
          return
        }
        var fileUrl = URL(fileURLWithPath: path)
        var resourceValues = URLResourceValues()
        resourceValues.isExcludedFromBackup = true
        do {
          try fileUrl.setResourceValues(resourceValues)
          result(nil)
        } catch {
          result(FlutterError(code: "FAILED", message: error.localizedDescription, details: nil))
        }
      } else {
        result(FlutterMethodNotImplemented)
      }
    }

    castChannel.setMethodCallHandler { (call, result) in
      switch call.method {
      case "discoverGoogleCastTargets":
        self.discoverGoogleCastTargets(result: result)
      case "startGoogleCastDiscovery":
        self.startGoogleCastDiscovery()
        result(nil)
      case "stopGoogleCastDiscovery":
        self.stopGoogleCastDiscovery()
        result(nil)
      case "startGoogleCastSession":
        guard let args = call.arguments as? [String: Any],
              let targetId = args["targetId"] as? String,
              let streamUrlRaw = args["streamUrl"] as? String,
              let streamUrl = URL(string: streamUrlRaw),
              let title = args["title"] as? String else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid cast session arguments.",
              details: nil
            )
          )
          return
        }

        let contentType = args["contentType"] as? String
        let subtitle = args["subtitle"] as? String
        let posterUrlRaw = args["posterUrl"] as? String
        let posterUrl = posterUrlRaw.flatMap(URL.init(string:))
        let queueItems = (args["queueItems"] as? [[String: Any]]) ?? []
        let startPositionTicks = (args["startPositionTicks"] as? NSNumber)?.int64Value
        // A stream replaced on a paused cast loads paused.
        let autoplay = (args["autoplay"] as? Bool) ?? true

        self.startGoogleCastSession(
          targetId: targetId,
          streamUrl: streamUrl,
          contentType: contentType,
          title: title,
          subtitle: subtitle,
          posterUrl: posterUrl,
          queueItems: queueItems,
          startPositionTicks: startPositionTicks,
          autoplay: autoplay,
          result: result
        )
      case "showAirPlayRoutePicker":
        guard self.flutterViewController != nil else {
          result(
            FlutterError(
              code: "NO_VIEW_CONTROLLER",
              message: "Missing root FlutterViewController.",
              details: nil
            )
          )
          return
        }

        guard !Self.isSimulator else {
          result(
            FlutterError(
              code: "AIRPLAY_UNAVAILABLE",
              message: "AirPlay route picking is unavailable in the iOS simulator.",
              details: nil
            )
          )
          return
        }

        // loadAirPlay presented the native player. Open the device sheet on
        // top of it so the user picks the TV without hunting for the AirPlay
        // glyph in the transport bar.
        self.airPlayController.presentRoutePicker()
        result(nil)
      case "isAirPlayRoutePickerAvailable":
        result(!Self.isSimulator)
      case "pauseGoogleCast":
        self.withGoogleCastRemoteClient(result: result) { remoteClient in
          remoteClient.pause()
          result(nil)
        }
      case "playGoogleCast":
        self.withGoogleCastRemoteClient(result: result) { remoteClient in
          remoteClient.play()
          result(nil)
        }
      case "seekGoogleCast":
        guard let args = call.arguments as? [String: Any],
              let positionTicks = (args["positionTicks"] as? NSNumber)?.int64Value,
              positionTicks >= 0 else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid positionTicks.",
              details: nil
            )
          )
          return
        }

        self.withGoogleCastRemoteClient(result: result) { remoteClient in
          let seekOptions = GCKMediaSeekOptions()
          seekOptions.interval = Double(positionTicks) / 10_000_000.0
          remoteClient.seek(with: seekOptions)
          result(nil)
        }
      case "stopGoogleCastSession":
        self.withGoogleCastRemoteClient(result: result) { remoteClient in
          remoteClient.stop()
          result(nil)
        }
      case "getGoogleCastVolume":
        guard let castSession = self.currentCastSession() else {
          result(
            FlutterError(
              code: "NO_CAST_SESSION",
              message: "No active Google Cast session.",
              details: nil
            )
          )
          return
        }
        result(Double(castSession.currentDeviceVolume))
      case "setGoogleCastVolume":
        guard let args = call.arguments as? [String: Any],
              let volume = (args["volume"] as? NSNumber)?.doubleValue else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid volume.",
              details: nil
            )
          )
          return
        }
        guard let castSession = self.currentCastSession() else {
          result(
            FlutterError(
              code: "NO_CAST_SESSION",
              message: "No active Google Cast session.",
              details: nil
            )
          )
          return
        }
        let clamped = max(0.0, min(1.0, volume))
        castSession.setDeviceVolume(Float(clamped))
        result(nil)
      case "pauseAirPlay":
        self.airPlayController.pause()
        result(nil)
      case "playAirPlay":
        self.airPlayController.play()
        result(nil)
      case "seekAirPlay":
        guard let args = call.arguments as? [String: Any],
              let positionTicks = (args["positionTicks"] as? NSNumber)?.int64Value,
              positionTicks >= 0 else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid positionTicks.",
              details: nil
            )
          )
          return
        }
        self.airPlayController.seek(positionTicks: positionTicks)
        result(nil)
      case "stopAirPlay":
        self.airPlayController.stop()
        result(nil)
      case "loadAirPlay":
        guard let args = call.arguments as? [String: Any],
              let url = args["url"] as? String else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing url for loadAirPlay.",
              details: nil
            )
          )
          return
        }
        guard let vc = self.topViewController(from: self.flutterViewController) else {
          result(
            FlutterError(
              code: "NO_VIEW_CONTROLLER",
              message: "Missing root FlutterViewController.",
              details: nil
            )
          )
          return
        }
        let title = args["title"] as? String ?? ""
        let positionTicks = (args["positionTicks"] as? NSNumber)?.int64Value ?? 0
        let positionSeconds = Double(positionTicks) / 10_000_000.0
        let timelineOffsetTicks = (args["timelineOffsetTicks"] as? NSNumber)?.int64Value ?? 0
        let timelineOffsetSeconds = Double(timelineOffsetTicks) / 10_000_000.0
        DispatchQueue.main.async {
          self.airPlayController.presentPlayerForAirPlay(
            urlString: url,
            title: title,
            positionSeconds: positionSeconds,
            timelineOffsetSeconds: timelineOffsetSeconds,
            from: vc
          )
        }
        result(nil)
      case "replaceAirPlayStream":
        guard let args = call.arguments as? [String: Any],
              let url = args["url"] as? String else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing url for replaceAirPlayStream.",
              details: nil
            )
          )
          return
        }
        let positionTicks = (args["positionTicks"] as? NSNumber)?.int64Value ?? 0
        let timelineOffsetTicks = (args["timelineOffsetTicks"] as? NSNumber)?.int64Value ?? 0
        self.airPlayController.replaceStream(
          urlString: url,
          positionSeconds: Double(positionTicks) / 10_000_000.0,
          timelineOffsetSeconds: Double(timelineOffsetTicks) / 10_000_000.0
        )
        result(nil)
      case "updateAirPlayPlaybackState":
        guard let args = call.arguments as? [String: Any],
              let isPlaying = args["isPlaying"] as? Bool,
              let isBuffering = args["isBuffering"] as? Bool,
              let positionTicks = (args["positionTicks"] as? NSNumber)?.int64Value else {
          result(
            FlutterError(
              code: "BAD_ARGS",
              message: "Missing or invalid AirPlay playback state arguments.",
              details: nil
            )
          )
          return
        }
        self.airPlayController.updatePlaybackState(
          isPlaying: isPlaying,
          isBuffering: isBuffering,
          positionTicks: positionTicks
        )
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    if #available(iOS 14.0, *) {
      CarPlayBridge.shared.attach(messenger: messenger)
    }
  }

  private func configureGoogleCast() {
    if hasConfiguredGoogleCast {
      return
    }

    let discoveryCriteria = GCKDiscoveryCriteria(applicationID: kGCKDefaultMediaReceiverApplicationID)
    let castOptions = GCKCastOptions(discoveryCriteria: discoveryCriteria)
    GCKCastContext.setSharedInstanceWith(castOptions)
    GCKCastContext.sharedInstance().sessionManager.add(self)
    hasConfiguredGoogleCast = true
  }

  private func discoverGoogleCastTargets(result: @escaping FlutterResult) {
    DispatchQueue.main.async {
      self.configureGoogleCast()
      let discoveryManager = GCKCastContext.sharedInstance().discoveryManager
      discoveryManager.startDiscovery()

      DispatchQueue.main.asyncAfter(deadline: .now() + self.castDiscoveryDelaySeconds) {
        let deviceCount = Int(discoveryManager.deviceCount)
        var targets: [[String: String]] = []

        for index in 0..<deviceCount {
          let device = discoveryManager.device(at: UInt(index))

          let friendlyName = device.friendlyName ?? ""
          let title = friendlyName.isEmpty ? "Google Cast" : friendlyName
          let subtitle = device.modelName ?? ""
          targets.append(
            [
              "id": device.deviceID,
              "title": title,
              "subtitle": subtitle,
            ]
          )
        }

        result(targets)
      }
    }
  }

  private func startGoogleCastDiscovery() {
    DispatchQueue.main.async {
      self.configureGoogleCast()
      let discoveryManager = GCKCastContext.sharedInstance().discoveryManager
      if !self.isCastDiscoveryActive {
        discoveryManager.add(self)
        self.isCastDiscoveryActive = true
      }
      discoveryManager.startDiscovery()
      self.emitDiscoveredGoogleCastDevices()
    }
  }

  private func stopGoogleCastDiscovery() {
    DispatchQueue.main.async {
      guard self.hasConfiguredGoogleCast else { return }
      let discoveryManager = GCKCastContext.sharedInstance().discoveryManager
      if self.isCastDiscoveryActive {
        discoveryManager.remove(self)
        self.isCastDiscoveryActive = false
      }
      // Only stop the scan when no session is active; an active session relies
      // on discovery staying alive.
      if self.currentCastSession() == nil {
        discoveryManager.stopDiscovery()
      }
    }
  }

  fileprivate func emitDiscoveredGoogleCastDevices() {
    let discoveryManager = GCKCastContext.sharedInstance().discoveryManager
    let deviceCount = Int(discoveryManager.deviceCount)
    for index in 0..<deviceCount {
      let device = discoveryManager.device(at: UInt(index))
      let friendlyName = device.friendlyName ?? ""
      let title = friendlyName.isEmpty ? "Google Cast" : friendlyName
      castEventSink?(
        [
          "kind": "googleCast",
          "state": "deviceFound",
          "id": device.deviceID,
          "title": title,
          "subtitle": device.modelName ?? "",
        ]
      )
    }
  }

  private func startGoogleCastSession(
    targetId: String,
    streamUrl: URL,
    contentType: String?,
    title: String,
    subtitle: String?,
    posterUrl: URL?,
    queueItems: [[String: Any]],
    startPositionTicks: Int64?,
    autoplay: Bool = true,
    result: @escaping FlutterResult
  ) {
    DispatchQueue.main.async {
      self.configureGoogleCast()
      let context = GCKCastContext.sharedInstance()
      let sessionManager = context.sessionManager

      if let activeSession = sessionManager.currentCastSession,
         activeSession.device.deviceID == targetId {
        self.loadOnCastSession(
          activeSession,
          streamUrl: streamUrl,
          contentType: contentType,
          title: title,
          subtitle: subtitle,
          posterUrl: posterUrl,
          queueItems: queueItems,
          startPositionTicks: startPositionTicks,
          autoplay: autoplay,
          result: result
        )
        return
      }

      let discoveryManager = context.discoveryManager
      discoveryManager.startDiscovery()

      let deviceCount = Int(discoveryManager.deviceCount)
      var targetDevice: GCKDevice?

      for index in 0..<deviceCount {
        let device = discoveryManager.device(at: UInt(index))

        if device.deviceID == targetId {
          targetDevice = device
          break
        }
      }

      guard let device = targetDevice else {
        result(
          FlutterError(
            code: "TARGET_NOT_FOUND",
            message: "Google Cast target is no longer available.",
            details: nil
          )
        )
        return
      }

      self.pendingCastTimeoutWorkItem?.cancel()
      self.pendingCastRequest = PendingCastRequest(
        targetId: targetId,
        streamUrl: streamUrl,
        contentType: contentType,
        title: title,
        subtitle: subtitle,
        posterUrl: posterUrl,
        queueItems: queueItems,
        startPositionTicks: startPositionTicks,
        autoplay: autoplay,
        result: result
      )

      let timeoutWorkItem = DispatchWorkItem { [weak self] in
        guard let self,
              let request = self.pendingCastRequest,
              request.targetId == targetId else {
          return
        }

        self.pendingCastRequest = nil
        self.pendingCastTimeoutWorkItem = nil
        request.result(
          FlutterError(
            code: "SESSION_TIMEOUT",
            message: "Timed out waiting for Google Cast session to start.",
            details: nil
          )
        )
      }

      self.pendingCastTimeoutWorkItem = timeoutWorkItem
      DispatchQueue.main.asyncAfter(
        deadline: .now() + self.castSessionStartTimeoutSeconds,
        execute: timeoutWorkItem
      )

      self.emitGoogleCastEvent(state: "connecting")
      sessionManager.startSession(with: device)
    }
  }

  private func loadOnCastSession(
    _ session: GCKCastSession,
    streamUrl: URL,
    contentType: String?,
    title: String,
    subtitle: String?,
    posterUrl: URL?,
    queueItems: [[String: Any]],
    startPositionTicks: Int64?,
    autoplay: Bool = true,
    result: @escaping FlutterResult
  ) {
    guard let remoteClient = session.remoteMediaClient else {
      result(
        FlutterError(
          code: "NO_REMOTE_CLIENT",
          message: "Google Cast remote media client is unavailable.",
          details: nil
        )
      )
      return
    }

    castErrorReported = false
    let startSeconds =
      (startPositionTicks != nil && startPositionTicks! > 0)
      ? Double(startPositionTicks!) / 10_000_000.0
      : 0
    let effectiveQueueItems = queueItems.isEmpty
      ? [[
        "streamUrl": streamUrl.absoluteString,
        "contentType": contentType ?? "",
        "title": title,
        "subtitle": subtitle ?? "",
        "posterUrl": posterUrl?.absoluteString ?? "",
      ]]
      : queueItems

    if effectiveQueueItems.count > 1 {
      let queue = effectiveQueueItems.compactMap { buildMediaQueueItem(from: $0) }
      guard !queue.isEmpty else {
        result(
          FlutterError(
            code: "BAD_ARGS",
            message: "Queue items are invalid.",
            details: nil
          )
        )
        return
      }

      remoteClient.queueLoad(
        queue,
        start: 0,
        playPosition: startSeconds,
        repeatMode: .off,
        customData: nil
      )
    } else {
      let entry = effectiveQueueItems[0]
      guard let mediaInfo = buildMediaInformation(from: entry) else {
        result(
          FlutterError(
            code: "BAD_ARGS",
            message: "Missing queue stream URL.",
            details: nil
          )
        )
        return
      }

      let requestBuilder = GCKMediaLoadRequestDataBuilder()
      requestBuilder.mediaInformation = mediaInfo
      requestBuilder.startTime = startSeconds
      requestBuilder.autoplay = NSNumber(value: autoplay)
      remoteClient.loadMedia(with: requestBuilder.build())
    }

    remoteClient.add(self)
    emitCurrentGoogleCastStatus(from: remoteClient)
    result(nil)
  }

  private func buildMediaInformation(from item: [String: Any]) -> GCKMediaInformation? {
    guard let streamUrlRaw = item["streamUrl"] as? String,
          let streamUrl = URL(string: streamUrlRaw) else {
      return nil
    }

    let title = (item["title"] as? String) ?? "Moonfin"
    let subtitle = item["subtitle"] as? String
    let posterUrlRaw = item["posterUrl"] as? String
    let posterUrl = posterUrlRaw.flatMap(URL.init(string:))

    let metadata = GCKMediaMetadata(metadataType: .movie)
    metadata.setString(title, forKey: kGCKMetadataKeyTitle)
    if let subtitle,
       !subtitle.isEmpty {
      metadata.setString(subtitle, forKey: kGCKMetadataKeySubtitle)
    }
    if let posterUrl {
      metadata.addImage(GCKImage(url: posterUrl, width: 0, height: 0))
    }

    let contentType =
      (item["contentType"] as? String).flatMap { $0.isEmpty ? nil : $0 } ?? "video/mp4"

    let mediaInfoBuilder = GCKMediaInformationBuilder(contentURL: streamUrl)
    mediaInfoBuilder.streamType = .buffered
    mediaInfoBuilder.contentType = contentType
    mediaInfoBuilder.metadata = metadata
    return mediaInfoBuilder.build()
  }

  private func buildMediaQueueItem(from item: [String: Any]) -> GCKMediaQueueItem? {
    guard let mediaInfo = buildMediaInformation(from: item) else {
      return nil
    }

    let queueItemBuilder = GCKMediaQueueItemBuilder()
    queueItemBuilder.mediaInformation = mediaInfo
    queueItemBuilder.autoplay = true
    return queueItemBuilder.build()
  }

  private func withGoogleCastRemoteClient(
    result: @escaping FlutterResult,
    action: @escaping (GCKRemoteMediaClient) -> Void
  ) {
    DispatchQueue.main.async {
      guard let session = self.currentCastSession() else {
        result(
          FlutterError(
            code: "NO_CAST_SESSION",
            message: "No active Google Cast session.",
            details: nil
          )
        )
        return
      }

      guard let remoteClient = session.remoteMediaClient else {
        result(
          FlutterError(
            code: "NO_REMOTE_CLIENT",
            message: "Google Cast remote media client is unavailable.",
            details: nil
          )
        )
        return
      }

      action(remoteClient)
    }
  }

  func sessionManager(_ sessionManager: GCKSessionManager, didStart session: GCKSession) {
    castWasActive = true
    if let castSession = session as? GCKCastSession {
      castSession.remoteMediaClient?.add(self)
      emitCurrentGoogleCastStatus(from: castSession.remoteMediaClient)
    }
    emitGoogleCastEvent(state: "connected")
    completePendingCastIfPossible(for: session)
  }

  func sessionManager(_ sessionManager: GCKSessionManager, didResumeSession session: GCKSession) {
    castWasActive = true
    if let castSession = session as? GCKCastSession {
      castSession.remoteMediaClient?.add(self)
      emitCurrentGoogleCastStatus(from: castSession.remoteMediaClient)
    }
    emitGoogleCastEvent(state: "connected")
    completePendingCastIfPossible(for: session)
  }

  func sessionManager(_ sessionManager: GCKSessionManager, didFailToStartSessionWithError error: Error) {
    emitGoogleCastEvent(state: "error", message: error.localizedDescription)
    completePendingCastWithError(
      code: "CAST_START_FAILED",
      message: "Failed to start Google Cast session: \(error.localizedDescription)"
    )
  }

  func sessionManager(_ sessionManager: GCKSessionManager, didFailToResumeSessionWithError error: Error) {
    castWasActive = false
    emitGoogleCastEvent(state: "error", message: error.localizedDescription)
    completePendingCastWithError(
      code: "CAST_RESUME_FAILED",
      message: "Failed to resume Google Cast session: \(error.localizedDescription)"
    )
  }

  func sessionManager(_ sessionManager: GCKSessionManager, didEnd session: GCKSession, withError error: Error?) {
    castWasActive = false
    if let castSession = session as? GCKCastSession {
      castSession.remoteMediaClient?.remove(self)
    }
    emitGoogleCastEvent(state: "disconnected")
  }

  func sessionManager(_ sessionManager: GCKSessionManager, didSuspend session: GCKSession, with reason: GCKConnectionSuspendReason) {
    if let castSession = session as? GCKCastSession {
      castSession.remoteMediaClient?.remove(self)
    }
    emitGoogleCastEvent(state: "disconnected")
  }

  private func completePendingCastIfPossible(for session: GCKSession) {
    guard let castSession = session as? GCKCastSession,
          let request = pendingCastRequest,
          castSession.device.deviceID == request.targetId else {
      return
    }

    pendingCastTimeoutWorkItem?.cancel()
    pendingCastTimeoutWorkItem = nil
    pendingCastRequest = nil

    loadOnCastSession(
      castSession,
      streamUrl: request.streamUrl,
      contentType: request.contentType,
      title: request.title,
      subtitle: request.subtitle,
      posterUrl: request.posterUrl,
      queueItems: request.queueItems,
      startPositionTicks: request.startPositionTicks,
      autoplay: request.autoplay,
      result: request.result
    )
  }

  private func completePendingCastWithError(code: String, message: String) {
    guard let request = pendingCastRequest else {
      return
    }

    pendingCastTimeoutWorkItem?.cancel()
    pendingCastTimeoutWorkItem = nil
    pendingCastRequest = nil

    request.result(
      FlutterError(
        code: code,
        message: message,
        details: nil
      )
    )
  }

  fileprivate func emitGoogleCastEvent(state: String, message: String? = nil, positionTicks: Int64? = nil) {
    var event: [String: Any] = [
      "kind": "googleCast",
      "state": state,
    ]
    if let message,
       !message.isEmpty {
      event["message"] = message
    }
    // Zero is sent too: a stream that starts at an offset maps it there.
    if let positionTicks {
      event["positionTicks"] = positionTicks
    }

    castEventSink?(event)
  }

  // A failed receiver keeps repeating the same status, so only the first
  // report is worth showing until the next load.
  fileprivate func emitCastPlaybackError(_ message: String) {
    if castErrorReported { return }
    castErrorReported = true
    emitGoogleCastEvent(state: "error", message: message)
  }

  fileprivate func emitCurrentGoogleCastStatus(from client: GCKRemoteMediaClient? = nil) {
    let remoteClient: GCKRemoteMediaClient?
    if let client {
      remoteClient = client
    } else {
      remoteClient = currentCastSession()?.remoteMediaClient
    }
    guard let remoteClient,
          let status = remoteClient.mediaStatus else {
      return
    }

    // Without the reason an errored idle looks like an ordinary one and the
    // failure never reaches the app.
    if status.playerState == .idle, status.idleReason == .error {
      emitCastPlaybackError("Receiver failed to play the media")
    }

    let state: String
    switch status.playerState {
    case .playing: state = "playing"
    case .paused: state = "paused"
    case .buffering: state = "buffering"
    case .idle: state = "idle"
    default: return
    }

    let positionTicks = Int64(remoteClient.approximateStreamPosition() * 10_000_000)
    emitGoogleCastEvent(state: state, positionTicks: positionTicks)
  }

  fileprivate func currentCastSession() -> GCKCastSession? {
    guard hasConfiguredGoogleCast else { return nil }
    return GCKCastContext.sharedInstance().sessionManager.currentCastSession
  }
}

extension AppDelegate: GCKRemoteMediaClientListener {
  func remoteMediaClient(_ client: GCKRemoteMediaClient, didUpdate mediaStatus: GCKMediaStatus?) {
    emitCurrentGoogleCastStatus(from: client)
  }
}

extension AppDelegate: GCKDiscoveryManagerListener {
  func didUpdateDeviceList() {
    emitDiscoveredGoogleCastDevices()
  }
}
