package com.akiro.stillpoint

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger

        // Face-down changes from FlipService (true = face down).
        EventChannel(messenger, "stillpoint/flip_events").setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
                    FlipService.listener = { faceDown -> events.success(faceDown) }
                    FlipService.lastFaceDown?.let { events.success(it) }
                }

                override fun onCancel(arguments: Any?) {
                    FlipService.listener = null
                }
            },
        )

        MethodChannel(messenger, "stillpoint/flip_service").setMethodCallHandler { call, result ->
            val title = call.argument<String>("title")
            val body = call.argument<String>("body")
            when (call.method) {
                "start" -> FlipService.start(applicationContext, title ?: "", body ?: "")
                "status" -> FlipService.send(applicationContext, FlipService.ACTION_STATUS, title, body)
                "alert" -> FlipService.send(applicationContext, FlipService.ACTION_ALERT, title, body)
                "stop" -> FlipService.stop(applicationContext)
                else -> return@setMethodCallHandler result.notImplemented()
            }
            result.success(null)
        }
    }
}
