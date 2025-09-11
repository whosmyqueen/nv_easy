package com.nveasy.nv_easy

import android.app.Application
import android.content.Context
import android.view.View
import com.nveasy.ble.NvEasyBleManager
import com.nveasy.ble.callback.NvEasyBleScanCallback
import com.nveasy.ble.data.NvEasyBleDevice
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

/** NvEasyPlugin */
class NvEasyPlugin :
    FlutterPlugin,
    MethodCallHandler, EventChannel.StreamHandler {
    // The MethodChannel that will the communication between Flutter and native Android
    //
    // This local reference serves to register the plugin with the Flutter Engine and unregister it
    // when the Flutter Engine is detached from the Activity
    private lateinit var channel: MethodChannel
    private lateinit var eventChannel: EventChannel
    private var eventSink: EventChannel.EventSink? = null
    private lateinit var applicationContext: Context

    private val scanCallback: NvEasyBleScanCallback = object : NvEasyBleScanCallback {
        override fun onScanStarted(success: Boolean) {

        }

        override fun onScanFinished(scanResultList: MutableList<NvEasyBleDevice>) {

        }

        override fun onScanning(bleDevice: NvEasyBleDevice) {

        }

    }

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        applicationContext = flutterPluginBinding.applicationContext
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "nv_easy")
        channel.setMethodCallHandler(this)
        eventChannel = EventChannel(flutterPluginBinding.binaryMessenger, "nv_easy")
        eventChannel.setStreamHandler(this)
    }

    override fun onMethodCall(
        call: MethodCall,
        result: Result
    ) {
        when (call.method) {
            "getPlatformVersion" -> {
                result.success("Android ${android.os.Build.VERSION.RELEASE}")
            }

            "init" -> {
                NvEasyBleManager.getInstance().init(applicationContext as Application?)
            }

            "scan" -> {
                NvEasyBleManager.getInstance().scan(scanCallback)
            }

            else -> {
                result.notImplemented()
            }
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        eventSink = events
    }

    override fun onCancel(arguments: Any?) {
        eventSink = null
    }
}
