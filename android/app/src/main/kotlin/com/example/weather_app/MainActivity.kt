package com.example.weather_app  // <-- keep YOUR package name exactly

import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {

    // MUST match Dart side: MethodChannel('exam.platform/info')
    private val CHANNEL = "exam.platform/info"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // MethodChannel handles single method calls with a result (most common channel type).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->

                // MUST match Dart side: invokeMethod('getOsInfo')
                if (call.method == "getOsInfo") {
                    val info = "Android ${Build.VERSION.RELEASE} (SDK ${Build.VERSION.SDK_INT})"
                    result.success(info)
                } else {
                    result.notImplemented()
                }
            }
    }
}