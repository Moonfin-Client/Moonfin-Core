import Flutter
import UIKit

/// Shows in any extra window scene: the single shared FlutterEngine can only
/// render into one window at a time (multiple scenes are enabled for CarPlay,
/// which also enables iPad multi-window).
private final class SecondaryWindowViewController: UIViewController {
  override func viewDidLoad() {
    super.viewDidLoad()
    view.backgroundColor = .systemBackground
    let label = UILabel()
    label.text = "Moonfin is already open in another window"
    label.textColor = .secondaryLabel
    label.font = .preferredFont(forTextStyle: .body)
    label.numberOfLines = 0
    label.textAlignment = .center
    label.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(label)
    NSLayoutConstraint.activate([
      label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
      label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
      label.leadingAnchor.constraint(
        greaterThanOrEqualTo: view.leadingAnchor, constant: 24),
      label.trailingAnchor.constraint(
        lessThanOrEqualTo: view.trailingAnchor, constant: -24),
    ])
  }
}

/// The app's root Flutter view, able to give up the status bar column.
final class MoonfinViewController: FlutterViewController {
  /// UIVerticalBarBehavior's cases, by the names Dart sends.
  enum VerticalBarBehavior: String {
    case automatic, disabled
  }

  var verticalBarBehavior = VerticalBarBehavior.automatic {
    didSet {
      guard verticalBarBehavior != oldValue else { return }
      #if canImport(UIKit, _version: 9127.0.85)
        if #available(iOS 27.1, *) {
          setNeedsUpdateOfVerticalBarConfiguration()
        }
      #endif
    }
  }

  #if canImport(UIKit, _version: 9127.0.85)
    @available(iOS 27.1, *)
    override var preferredVerticalBarBehavior: UIVerticalBarBehavior {
      switch verticalBarBehavior {
      case .automatic: return super.preferredVerticalBarBehavior
      case .disabled: return .disabled
      }
    }
  #endif
}

/// Reports a folding iPhone's hinge and status bar column to Flutter, which
/// has no path for either.
///
/// The statuses go over by name and match Dart's HingeStatus in
/// lib/util/device_hinge.dart.
@MainActor
final class HingeBridge {
  private enum Method: String {
    case getStatus, getVerticalBar, setVerticalBarBehavior
  }

  private let channel: FlutterMethodChannel
  private var lastSentStatus = "unknown"
  private var interaction: UIInteraction?
  private weak var viewController: MoonfinViewController?
  private var barEdgeObservation: UITraitChangeRegistration?

  init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(name: "com.moonfin/hinge", binaryMessenger: messenger)
    // Dart asks once it is listening, since the first update can land before
    // its handler is set and again after a hot restart.
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self else { return result(nil) }
      switch Method(rawValue: call.method) {
      case .getStatus:
        result(self.lastSentStatus)
      case .getVerticalBar:
        result(self.verticalBar())
      case .setVerticalBarBehavior:
        let name = call.arguments as? String ?? ""
        self.viewController?.verticalBarBehavior =
          MoonfinViewController.VerticalBarBehavior(rawValue: name) ?? .automatic
        result(nil)
      case nil:
        result(FlutterMethodNotImplemented)
      }
    }
  }

  func attach(to viewController: MoonfinViewController) {
    self.viewController = viewController
    // UIHingeInteraction arrived in the iOS 27.1 SDK, whose UIKit is version
    // 9127.0.85. Xcode 27.0 has the same compiler without it, so the check is
    // on the SDK, and older Xcodes build without the hinge.
    #if canImport(UIKit, _version: 9127.0.85)
      if #available(iOS 27.1, *) {
        let interaction = UIHingeInteraction { [weak self] _, update in
          self?.send(Self.statusName(of: update.hinge))
        }
        viewController.view.addInteraction(interaction)
        self.interaction = interaction
        barEdgeObservation = viewController.registerForTraitChanges(
          UITraitCollection.systemTraitsAffectingVerticalBarEdge
        ) { [weak self] (_: UIViewController, _: UITraitCollection) in
          self?.sendVerticalBar()
        }
      }
    #endif
  }

  func detach() {
    if let interaction {
      interaction.view?.removeInteraction(interaction)
      self.interaction = nil
    }
    if let registration = barEdgeObservation {
      viewController?.unregisterForTraitChanges(registration)
    }
    barEdgeObservation = nil
    viewController = nil
  }

  #if canImport(UIKit, _version: 9127.0.85)
    @available(iOS 27.1, *)
    private static func statusName(of hinge: UIHinge?) -> String {
      // No hinge means the view left a hierarchy that reports one.
      guard let hinge else { return "unknown" }
      switch hinge.status {
      case .unknown: return "unknown"
      case .closed: return "closed"
      case .partiallyOpen: return "partiallyOpen"
      case .fullyOpen: return "fullyOpen"
      @unknown default: return "unknown"
      }
    }
  #endif

  /// The hinge reports every change of angle too, so only a new status goes
  /// to Dart.
  private func send(_ status: String) {
    guard status != lastSentStatus else { return }
    lastSentStatus = status
    channel.invokeMethod("statusChanged", arguments: status)
    sendVerticalBar()
  }

  private func sendVerticalBar() {
    channel.invokeMethod("verticalBarChanged", arguments: verticalBar())
  }

  /// Where the status bar column and top band put their items, in view points.
  private func verticalBar() -> [String: Any] {
    var result: [String: Any] = ["edge": "none"]
    #if canImport(UIKit, _version: 9127.0.85)
      if #available(iOS 27.1, *),
        let viewController,
        let view = viewController.viewIfLoaded,
        view.traitCollection.userInterfaceIdiom == .phone
      {
        let bounds = view.bounds
        let safe = view.safeAreaInsets
        if viewController.verticalBarBehavior == .automatic,
          let edge = Self.physicalEdge(of: view),
          let items = Self.barRect(on: edge, in: view),
          bounds.insetBy(dx: -0.5, dy: -0.5).contains(items),
          (edge == .left ? safe.left : safe.right) > 0
        {
          result["edge"] = edge == .left ? "left" : "right"
          result["items"] = Self.points(of: items)
        }
        if let top = Self.barRect(on: .top, in: view),
          top.minY >= bounds.minY,
          top.minY < bounds.minY + safe.top,
          top.maxY <= bounds.minY + safe.top + 0.5
        {
          result["topBar"] = Self.points(of: top)
        }
      }
    #endif
    return result
  }

  #if canImport(UIKit, _version: 9127.0.85)
    @available(iOS 27.1, *)
    private static func physicalEdge(of view: UIView) -> UIRectEdge? {
      let leftToRight = view.effectiveUserInterfaceLayoutDirection == .leftToRight
      switch view.traitCollection.verticalBarEdge {
      case .leading: return leftToRight ? .left : .right
      case .trailing: return leftToRight ? .right : .left
      default: return nil
      }
    }

    /// The bar region on an edge, or nil when it is empty.
    @available(iOS 27.1, *)
    private static func barRect(on edge: UIRectEdge, in view: UIView) -> CGRect? {
      let insets = view.edgeInsets(for: barRegion(on: edge))
      let bounds = view.bounds
      let width = bounds.width - insets.left - insets.right
      let height = bounds.height - insets.top - insets.bottom
      guard width > 0, height > 0 else { return nil }
      return CGRect(
        x: bounds.minX + insets.left, y: bounds.minY + insets.top,
        width: width, height: height)
    }

    /// The system's bar extent on iOS 27.2, else 48 points.
    @available(iOS 27.1, *)
    private static func barRegion(on edge: UIRectEdge) -> UIView.LayoutRegion {
      #if canImport(UIKit, _version: 9127.2.11)
        if #available(iOS 27.2, *) { return .bar(onEdge: edge) }
      #endif
      return .bar(onEdge: edge, extent: 48)
    }
  #endif

  private static func points(of rect: CGRect) -> [Double] {
    [rect.minX, rect.minY, rect.maxX, rect.maxY].map(Double.init)
  }
}

class SceneDelegate: FlutterSceneDelegate {
  private var registeredEngine: FlutterEngine?
  private var hingeBridge: HingeBridge?

  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    guard let windowScene = scene as? UIWindowScene,
      let appDelegate = UIApplication.shared.delegate as? AppDelegate
    else {
      super.scene(scene, willConnectTo: session, options: connectionOptions)
      return
    }

    appDelegate.startEngineIfNeeded()
    let engine = appDelegate.sharedEngine

    let newWindow = UIWindow(windowScene: windowScene)
    if let attached = engine.viewController,
      attached.viewIfLoaded?.window != nil,
      attached.viewIfLoaded?.window?.windowScene !== windowScene
    {
      newWindow.rootViewController = SecondaryWindowViewController()
    } else {
      // Detach any view controller left over from a disconnected scene before
      // attaching a fresh one.
      engine.viewController = nil
      let flutterViewController = MoonfinViewController(
        engine: engine, nibName: nil, bundle: nil)
      newWindow.rootViewController = flutterViewController
      let bridge = HingeBridge(messenger: engine.binaryMessenger)
      bridge.attach(to: flutterViewController)
      hingeBridge = bridge
      // With multiple scenes enabled, Flutter cannot associate the engine with
      // the scene during the connection phase on its own; without this, launch
      // connection options (deep links, shortcuts) never reach plugins.
      registerSceneLifeCycle(with: engine)
      registeredEngine = engine
    }
    window = newWindow
    newWindow.makeKeyAndVisible()

    super.scene(scene, willConnectTo: session, options: connectionOptions)
  }

  override func sceneDidEnterBackground(_ scene: UIScene) {
    // Each background is a chance to (re)submit the auto-download refresh
    // request; a pending one with the same identifier is simply replaced.
    (UIApplication.shared.delegate as? AppDelegate)?.backgroundRefresh?.scheduleNextIfEnabled()
    super.sceneDidEnterBackground(scene)
  }

  override func sceneDidDisconnect(_ scene: UIScene) {
    hingeBridge?.detach()
    hingeBridge = nil
    if let engine = registeredEngine {
      unregisterSceneLifeCycle(with: engine)
      registeredEngine = nil
      if engine.viewController === window?.rootViewController {
        engine.viewController = nil
      }
    }
    super.sceneDidDisconnect(scene)
  }
}
