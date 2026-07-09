import Cocoa
import FlutterMacOS

public class DynamicNotchPlugin: NSObject, FlutterPlugin {
  private let registrar: FlutterPluginRegistrar
  private let notch = NotchController()

  init(registrar: FlutterPluginRegistrar) {
    self.registrar = registrar
    super.init()
  }

  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "dynamic_notch", binaryMessenger: registrar.messenger)
    let instance = DynamicNotchPlugin(registrar: registrar)
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  /// The window hosting the Flutter view. Resolved lazily: at registration time
  /// the view may not be attached to a window yet.
  private var hostWindow: NSWindow? { registrar.view?.window }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "enable":
      if let window = hostWindow { notch.enable(window) }
      result(nil)
    case "disable":
      if let window = hostWindow { notch.disable(window) }
      result(nil)
    case "metrics":
      result(notch.metrics(for: hostWindow))
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}
