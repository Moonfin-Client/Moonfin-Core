import Flutter
import GameController
import TVServices
import UIKit

/// Hosts the Flutter view so a game controller can be kept away from the UI.
///
/// The one switch tvOS offers is this view controller's
/// `controllerUserInteractionEnabled`, honored for whatever sits in its
/// responder chain, so it has to be an ancestor of the Flutter view rather
/// than a sibling. Off routes controller input to the GameController profiles
/// instead of the responder chain, and that covers more devices than a
/// gamepad: the Siri Remote is a microGamepad, a paired keyboard is a
/// GCKeyboard, and a third party remote reaches tvOS as one or the other. It
/// therefore starts on, matching the Apple TV preference default, until Dart
/// sends the stored value. Where Back would leave the app it is on regardless,
/// since tvOS only takes Menu to the Home screen while it is on.
final class GamepadNavigationHostViewController: GCEventViewController {
    let flutterViewController: FlutterViewController

    init(flutterViewController: FlutterViewController) {
        self.flutterViewController = flutterViewController
        super.init(nibName: nil, bundle: nil)
        controllerUserInteractionEnabled = true
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        addChild(flutterViewController)
        flutterViewController.view.frame = view.bounds
        flutterViewController.view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(flutterViewController.view)
        flutterViewController.didMove(toParent: self)
    }
}

@main
class AppDelegate: FlutterAppDelegate {
    private var nativeApplePlayerChannel: NativeApplePlayerChannel?
    private var aetherVideoChannel: AetherVideoChannel?
    fileprivate var topShelfChannel: TopShelfChannel?
    private var previewChannel: AppleTvPreviewChannel?
    private var systemChannel: AppleTvSystemChannel?
    private var audioChannel: AppleTvAudioChannel?
    private var themeMusicChannel: AppleTvThemeMusicChannel?
    private var arcadeSoundChannel: AppleArcadeSoundChannel?
    private var sfSymbolChannel: AppleTvSfSymbolChannel?
    private var gameChannel: AppleTvGameChannel?

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        let flutterViewController = FlutterViewController(project: nil, nibName: nil, bundle: nil)
        let gamepadHost = GamepadNavigationHostViewController(
            flutterViewController: flutterViewController)
        let window = UIWindow(frame: UIScreen.main.bounds)
        window.rootViewController = gamepadHost
        window.makeKeyAndVisible()
        self.window = window

        // FlutterAppDelegate only hands out registrars when the window's root
        // is a FlutterViewController, and the host sits there now, so plugins
        // register against the controller directly.
        GeneratedPluginRegistrant.register(with: flutterViewController)

        nativeApplePlayerChannel = NativeApplePlayerChannel(
            messenger: flutterViewController.binaryMessenger,
            textures: flutterViewController,
            rootProvider: { [weak flutterViewController] in flutterViewController })
        // The Flutter player option draws its own controls over this video view.
        let aetherChannel = AetherVideoChannel(messenger: flutterViewController.binaryMessenger)
        aetherVideoChannel = aetherChannel
        flutterViewController.registrar(forPlugin: "moonfin_aether_video")?.register(
            AetherVideoViewFactory(
                messenger: flutterViewController.binaryMessenger,
                wrapperProvider: { [weak aetherChannel] in
                    aetherChannel?.player ?? AetherPlayerWrapper()
                }),
            withId: AetherVideoViewFactory.viewType)
        topShelfChannel = TopShelfChannel(
            messenger: flutterViewController.binaryMessenger)
        previewChannel = AppleTvPreviewChannel(
            messenger: flutterViewController.binaryMessenger,
            textures: flutterViewController)
        systemChannel = AppleTvSystemChannel(
            messenger: flutterViewController.binaryMessenger,
            gamepadHost: gamepadHost)
        audioChannel = AppleTvAudioChannel(
            messenger: flutterViewController.binaryMessenger)
        themeMusicChannel = AppleTvThemeMusicChannel(
            messenger: flutterViewController.binaryMessenger)
        arcadeSoundChannel = AppleArcadeSoundChannel(
            messenger: flutterViewController.binaryMessenger)
        sfSymbolChannel = AppleTvSfSymbolChannel(
            messenger: flutterViewController.binaryMessenger)
        setUpAppIconChannel(messenger: flutterViewController.binaryMessenger)
        gameChannel = AppleTvGameChannel(
            messenger: flutterViewController.binaryMessenger,
            textures: flutterViewController,
            rootViewController: flutterViewController)

        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    override func application(
        _ app: UIApplication,
        open url: URL,
        options: [UIApplication.OpenURLOptionsKey: Any] = [:]
    ) -> Bool {
        topShelfChannel?.deliverDeepLink(url, isLaunch: false)
        return true
    }

    /// A remote's Guide button, which only the Live TV player acts on.
    override func application(
        _ application: UIApplication,
        continue userActivity: NSUserActivity,
        restorationHandler: @escaping ([any UIUserActivityRestoring]?) -> Void
    ) -> Bool {
        guard userActivity.activityType == TVUserActivityTypeBrowsingChannelGuide else {
            return super.application(
                application, continue: userActivity, restorationHandler: restorationHandler)
        }
        nativeApplePlayerChannel?.handleGuideButton()
        return true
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
                            FlutterError(
                                code: "set_failed", message: $0.localizedDescription, details: nil)
                        })
                    }
                }
            default:
                result(FlutterMethodNotImplemented)
            }
        }
    }
}

/// tvOS 27 won't launch an app built with its SDK unless it adopts the scene
/// life cycle. FlutterSceneDelegate moves the app delegate's root view
/// controller into a window on the scene. URLs and user activities now arrive
/// here instead of at the app delegate, so they're passed on to its handlers.
class SceneDelegate: FlutterSceneDelegate {
    private var appDelegate: AppDelegate? { UIApplication.shared.delegate as? AppDelegate }
    private var backgroundStopTaskId: UIBackgroundTaskIdentifier = .invalid
    private var backgroundStopTaskTimer: DispatchWorkItem?
    private static let backgroundStopGraceSeconds: TimeInterval = 5

    override func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        super.scene(scene, willConnectTo: session, options: connectionOptions)
        if let url = connectionOptions.urlContexts.first?.url {
            appDelegate?.topShelfChannel?.deliverDeepLink(url, isLaunch: true)
        }
    }

    override func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        if let url = URLContexts.first?.url {
            _ = appDelegate?.application(UIApplication.shared, open: url)
        }
    }

    override func scene(_ scene: UIScene, continue userActivity: NSUserActivity) {
        _ = appDelegate?.application(
            UIApplication.shared, continue: userActivity, restorationHandler: { _ in })
    }

    override func sceneDidEnterBackground(_ scene: UIScene) {
        beginBackgroundStopGrace()
        super.sceneDidEnterBackground(scene)
    }

    override func sceneWillEnterForeground(_ scene: UIScene) {
        endBackgroundStopGrace()
        super.sceneWillEnterForeground(scene)
    }

    /// Holds a brief background task when the scene enters the background so
    /// Flutter's playback stop report can finish before tvOS suspends the app.
    private func beginBackgroundStopGrace() {
        endBackgroundStopGrace()
        let app = UIApplication.shared
        var taskId: UIBackgroundTaskIdentifier = .invalid
        taskId = app.beginBackgroundTask(withName: "moonfin.background.stop") { [weak self] in
            if taskId != .invalid {
                app.endBackgroundTask(taskId)
            }
            DispatchQueue.main.async {
                self?.clearBackgroundStopGrace(matching: taskId)
            }
        }
        guard taskId != .invalid else { return }
        backgroundStopTaskId = taskId
        let work = DispatchWorkItem { [weak self] in
            self?.endBackgroundStopGrace(matching: taskId)
        }
        backgroundStopTaskTimer = work
        DispatchQueue.main.asyncAfter(
            deadline: .now() + Self.backgroundStopGraceSeconds,
            execute: work
        )
    }

    private func clearBackgroundStopGrace(matching taskId: UIBackgroundTaskIdentifier) {
        guard backgroundStopTaskId == taskId else { return }
        backgroundStopTaskTimer?.cancel()
        backgroundStopTaskTimer = nil
        backgroundStopTaskId = .invalid
    }

    private func endBackgroundStopGrace(matching taskId: UIBackgroundTaskIdentifier? = nil) {
        if let taskId, backgroundStopTaskId != taskId { return }
        backgroundStopTaskTimer?.cancel()
        backgroundStopTaskTimer = nil
        guard backgroundStopTaskId != .invalid else { return }
        let currentId = backgroundStopTaskId
        backgroundStopTaskId = .invalid
        UIApplication.shared.endBackgroundTask(currentId)
    }
}

@MainActor
final class AppleTvSfSymbolChannel: NSObject {
    private let channel: FlutterMethodChannel

    init(messenger: FlutterBinaryMessenger) {
        channel = FlutterMethodChannel(
            name: "moonfin/sf_symbols", binaryMessenger: messenger)
        super.init()
        channel.setMethodCallHandler { [weak self] call, result in
            self?.handle(call, result: result)
        }
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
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
            alpha: CGFloat(args["a"] as? Double ?? 1))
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
}
