package dev.zeekr.wifi_manager

import io.flutter.embedding.engine.plugins.FlutterPlugin

/** WifiManagerPlugin */
class WifiManagerPlugin : FlutterPlugin {
    lateinit var registrar: WifiManagerApiPigeonProxyApiRegistrar

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        val binaryMessenger = binding.binaryMessenger
        val context = binding.applicationContext
        this.registrar = WifiManagerRegistrarImpl(binaryMessenger, context)
        this.registrar.setUp()
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        this.registrar.tearDown()
        this.registrar.instanceManager.stopFinalizationListener()
    }
}
