package dev.zeekr.wifi_manager

import android.net.wifi.WifiConfiguration

class WifiConfigurationImpl(registrar: WifiManagerApiPigeonProxyApiRegistrar) :
    PigeonApiWifiConfigurationProxyApi(registrar) {
    override fun pigeon_defaultConstructor(): WifiConfiguration {
        return WifiConfiguration()
    }

    override fun getBSSID(pigeon_instance: WifiConfiguration): String {
        return pigeon_instance.BSSID
    }

    override fun getFQDN(pigeon_instance: WifiConfiguration): String {
        return pigeon_instance.FQDN
    }

    override fun getSSID(pigeon_instance: WifiConfiguration): String {
        return pigeon_instance.SSID
    }

    override fun setSSID(pigeon_instance: WifiConfiguration, value: String) {
        pigeon_instance.SSID = value
    }

    override fun getHiddenSSID(pigeon_instance: WifiConfiguration): Boolean {
        return pigeon_instance.hiddenSSID
    }

    override fun getNetworkId(pigeon_instance: WifiConfiguration): Long {
        return pigeon_instance.networkId.toLong()
    }

    override fun getStatus(pigeon_instance: WifiConfiguration): WifiConfigurationStatusApi {
        return pigeon_instance.status.wifiConfigurationStatusApi
    }
}

val Int.wifiConfigurationStatusApi
    get() = when (this) {
        WifiConfiguration.Status.CURRENT -> WifiConfigurationStatusApi.CURRENT
        WifiConfiguration.Status.DISABLED -> WifiConfigurationStatusApi.DISABLED
        WifiConfiguration.Status.ENABLED -> WifiConfigurationStatusApi.ENABLED
        else -> throw IllegalArgumentException("illegal status: $this")
    }