import 'package:flutter/services.dart';

/// FLUTTER CHANNEL (MethodChannel)
/// WHY? Some features are only available in native Android/iOS.
/// Flutter Channels are the "bridge" between Dart and native code.
/// Slides: MethodChannel is the most common (call method + get result). :contentReference[oaicite:8]{index=8}
///
/// In this app:
/// - Channel name: exam.platform/info
/// - Method name: getOsInfo
///
/// EXAM TIP:
/// - If channel/method names mismatch OR native side is missing,
///   you get MissingPluginException.
class PlatformInfo {
  // Channel name MUST match the native side exactly (Android + macOS).
  static const MethodChannel _channel = MethodChannel('exam.platform/info');

  /// Calls a native method named "getOsInfo" and returns the result string.
  static Future<String> getOsInfo() async {
    try {
      final result = await _channel.invokeMethod<String>('getOsInfo');
      return result ?? 'Unknown OS';
    } on PlatformException catch (e) {
      // In exam you can explain PlatformException as error coming from native side.
      return 'Platform error: ${e.message}';
    }
  }
}