import Cocoa
import FlutterMacOS

// EXAM TIP:
// If the Dart channel name or method name does not match exactly,
// Flutter throws MissingPluginException on the Dart side.

/// macOS native side of Flutter Channels.
/// WHY is this needed?
/// Because Dart (Flutter) cannot directly access platform APIs.
/// MethodChannel lets Dart call native Swift code and get a result.
/// The channel name MUST match the Dart side exactly.
class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    // IMPORTANT: Channel name must match Dart: MethodChannel('exam.platform/info')
    let channel = FlutterMethodChannel(
      name: "exam.platform/info",
      binaryMessenger: flutterViewController.engine.binaryMessenger
    )

    // Handle calls coming from Dart
    channel.setMethodCallHandler { (call, result) in
      // IMPORTANT: method name must match Dart: invokeMethod('getOsInfo')
      if call.method == "getOsInfo" {
        // Return macOS version info as a string
        let osVersion = ProcessInfo.processInfo.operatingSystemVersion
        let info = "macOS \(osVersion.majorVersion).\(osVersion.minorVersion).\(osVersion.patchVersion)"
        result(info)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}