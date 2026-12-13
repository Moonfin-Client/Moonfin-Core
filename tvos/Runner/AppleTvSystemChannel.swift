import Flutter
import GameController
import UIKit

@MainActor
final class AppleTvSystemChannel: NSObject, UITextFieldDelegate {
    private let channel: FlutterMethodChannel
    private weak var gamepadHost: GCEventViewController?
    private let textField = UITextField(frame: .zero)
    private var textInputResult: FlutterResult?
    private var wantsMenuHandoff = false
    private weak var menuRecognizer: UIGestureRecognizer?
    private var menuEnabledObservation: NSKeyValueObservation?
    private var menuRetryScheduled = false

    init(messenger: FlutterBinaryMessenger, gamepadHost: GCEventViewController) {
        channel = FlutterMethodChannel(
            name: "moonfin/appletv_system", binaryMessenger: messenger)
        self.gamepadHost = gamepadHost
        super.init()
        textField.delegate = self
        textField.returnKeyType = .done
        textField.enablesReturnKeyAutomatically = false
        channel.setMethodCallHandler { [weak self] call, result in
            self?.handle(call, result: result)
        }
        NotificationCenter.default.addObserver(
            self, selector: #selector(applyMenuHandoff),
            name: UIApplication.didBecomeActiveNotification, object: nil)
    }

    private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "setGamepadNavigationEnabled":
            gamepadHost?.controllerUserInteractionEnabled = (call.arguments as? Bool) ?? false
            applyMenuHandoff()
            result(nil)
        case "setMenuHandoff":
            wantsMenuHandoff = (call.arguments as? Bool) ?? false
            applyMenuHandoff()
            result(nil)
        case "showTextInput":
            guard let arguments = call.arguments as? [String: Any] else {
                result(FlutterError(
                    code: "invalid_text_input",
                    message: "Missing tvOS text input arguments",
                    details: nil))
                return
            }
            // Without this the replaced request never completes, and the Dart
            // side waiting on it stops taking input for the session.
            finishTextInput(with: nil)

            textField.text = arguments["text"] as? String ?? ""
            textField.placeholder = arguments["hint"] as? String
            textField.isSecureTextEntry = arguments["obscureText"] as? Bool ?? false
            textField.keyboardType = keyboardType(for: arguments["purpose"] as? String)
            gamepadHost?.view.addSubview(textField)
            textInputResult = result
            if !textField.becomeFirstResponder() {
                textInputResult = nil
                textField.removeFromSuperview()
                result(FlutterError(
                    code: "text_input_unavailable",
                    message: "Unable to present tvOS text input",
                    details: nil))
            }
        case "hideTextInput":
            finishTextInput(with: nil)
            result(nil)
        case "exitApp":
            // Fallback when Menu reaches Flutter on a top-level screen.
            result(nil)
            UIControl().sendAction(
                #selector(URLSessionTask.suspend), to: UIApplication.shared, for: nil)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    /// Disables the engine's Menu recognizer while Flutter has no use for Back,
    /// so tvOS handles it. Kept on while controller input bypasses UIKit.
    @objc private func applyMenuHandoff() {
        guard let recognizer = findMenuRecognizer() else { return }
        let handOff = wantsMenuHandoff && (gamepadHost?.controllerUserInteractionEnabled ?? false)
        let enabled = !handOff
        guard recognizer.isEnabled != enabled else { return }
        if !enabled && recognizer.state != .possible {
            // Let a press in progress finish first.
            guard !menuRetryScheduled else { return }
            menuRetryScheduled = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) { [weak self] in
                self?.menuRetryScheduled = false
                self?.applyMenuHandoff()
            }
            return
        }
        recognizer.isEnabled = enabled
    }

    private func findMenuRecognizer() -> UIGestureRecognizer? {
        if let recognizer = menuRecognizer, recognizer.view != nil { return recognizer }
        guard let flutterView = gamepadHost?.children
            .first(where: { $0 is FlutterViewController })?.view else { return nil }
        let menu = NSNumber(value: UIPress.PressType.menu.rawValue)
        var views = [flutterView]
        while !views.isEmpty {
            let view = views.removeFirst()
            if let found = view.gestureRecognizers?.first(where: {
                $0 is UILongPressGestureRecognizer && $0.allowedPressTypes.contains(menu)
            }) {
                menuRecognizer = found
                menuEnabledObservation = found.observe(\.isEnabled) { [weak self] _, _ in
                    Task { @MainActor in self?.applyMenuHandoff() }
                }
                return found
            }
            views.append(contentsOf: view.subviews)
        }
        return nil
    }

    private func keyboardType(for purpose: String?) -> UIKeyboardType {
        switch purpose {
        case "url":
            return .URL
        case "email":
            return .emailAddress
        case "numeric":
            return .numberPad
        default:
            return .default
        }
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        let completion = textInputResult
        textInputResult = nil
        textField.removeFromSuperview()
        completion?(textField.text ?? "")
    }

    /// Ends a request and takes the field back out of the view, so none of it
    /// is left behind between two keyboards.
    private func finishTextInput(with value: String?) {
        let completion = textInputResult
        textInputResult = nil
        textField.resignFirstResponder()
        textField.removeFromSuperview()
        completion?(value)
    }
}
