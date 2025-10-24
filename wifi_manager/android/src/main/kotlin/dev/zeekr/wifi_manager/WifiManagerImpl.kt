package dev.zeekr.wifi_manager

import android.content.Context
import android.content.IntentFilter
import android.net.DhcpInfo
import android.net.NetworkInfo
import android.net.wifi.WifiConfiguration
import android.net.wifi.WifiInfo
import android.net.wifi.WifiManager
import androidx.core.content.ContextCompat

class WifiManagerImpl(registrar: WifiManagerApiPigeonProxyApiRegistrar, val context: Context) :
    PigeonApiWifiManagerProxyApi(registrar) {
    class StateChangedListenerImpl(registrar: WifiManagerApiPigeonProxyApiRegistrar) :
        PigeonApiWifiManagerStateChangedListenerProxyApi(registrar) {
        override fun pigeon_defaultConstructor(): WifiManagerStateChangedListener {
            return object : WifiManagerStateChangedListener() {
                override fun onChanged(state: Int) {
                    this@StateChangedListenerImpl.onChanged(this, state.wifiStateApi) {}
                }
            }
        }
    }

    class NetworkStateChangedListenerImpl(registrar: WifiManagerApiPigeonProxyApiRegistrar) :
        PigeonApiWifiManagerNetworkStateChangedListenerProxyApi(registrar) {
        override fun pigeon_defaultConstructor(): WifiManagerNetworkStateChangedListener {
            return object : WifiManagerNetworkStateChangedListener() {
                override fun onChanged(networkInfo: NetworkInfo) {
                    this@NetworkStateChangedListenerImpl.onChanged(this) {}
                }
            }
        }
    }

    class NetworkIdsChangedListenerImpl(registrar: WifiManagerApiPigeonProxyApiRegistrar) :
        PigeonApiWifiManagerNetworkIdsChangedListenerProxyApi(registrar) {
        override fun pigeon_defaultConstructor(): WifiManagerNetworkIdsChangedListener {
            return object : WifiManagerNetworkIdsChangedListener() {
                override fun onChanged() {
                    this@NetworkIdsChangedListenerImpl.onChanged(this) {}
                }

            }
        }
    }

    class RssiChangedListenerImpl(registrar: WifiManagerApiPigeonProxyApiRegistrar) :
        PigeonApiWifiManagerRssiChangedListenerProxyApi(registrar) {
        override fun pigeon_defaultConstructor(): WifiManagerRssiChangedListener {
            return object : WifiManagerRssiChangedListener() {
                override fun onChanged(rssi: Int) {
                    this@RssiChangedListenerImpl.onChanged(this, rssi.toLong()) {}
                }
            }
        }
    }

    override fun instance(): WifiManager {
        return ContextCompat.getSystemService(context, WifiManager::class.java)
            ?: throw NullPointerException("instance is null")
    }

    override fun addStateChangedListener(pigeon_instance: WifiManager, listener: WifiManagerStateChangedListener) {
        val filter = IntentFilter(WifiManager.WIFI_STATE_CHANGED_ACTION)
        ContextCompat.registerReceiver(context, listener, filter, ContextCompat.RECEIVER_NOT_EXPORTED)
    }

    override fun removeStateChangedListener(pigeon_instance: WifiManager, listener: WifiManagerStateChangedListener) {
        context.unregisterReceiver(listener)
    }

    override fun addNetworkStateChangedListener(
        pigeon_instance: WifiManager, listener: WifiManagerNetworkStateChangedListener
    ) {
        val filter = IntentFilter(WifiManager.NETWORK_STATE_CHANGED_ACTION)
        ContextCompat.registerReceiver(context, listener, filter, ContextCompat.RECEIVER_NOT_EXPORTED)
    }

    override fun removeNetworkStateChangedListener(
        pigeon_instance: WifiManager, listener: WifiManagerNetworkStateChangedListener
    ) {
        context.unregisterReceiver(listener)
    }

    override fun addNetworkIdsChangedListener(
        pigeon_instance: WifiManager, listener: WifiManagerNetworkIdsChangedListener
    ) {
        val filter = IntentFilter(WifiManager.NETWORK_IDS_CHANGED_ACTION)
        ContextCompat.registerReceiver(context, listener, filter, ContextCompat.RECEIVER_NOT_EXPORTED)
    }

    override fun removeNetworkIdsChangedListener(
        pigeon_instance: WifiManager, listener: WifiManagerNetworkIdsChangedListener
    ) {
        context.unregisterReceiver(listener)
    }

    override fun addRssiChangedListener(pigeon_instance: WifiManager, listener: WifiManagerRssiChangedListener) {
        val filter = IntentFilter(WifiManager.RSSI_CHANGED_ACTION)
        ContextCompat.registerReceiver(context, listener, filter, ContextCompat.RECEIVER_NOT_EXPORTED)
    }

    override fun removeRssiChangedListener(pigeon_instance: WifiManager, listener: WifiManagerRssiChangedListener) {
        context.unregisterReceiver(listener)
    }

    override fun addNetwork(pigeon_instance: WifiManager, config: WifiConfiguration): Long {
        return pigeon_instance.addNetwork(config).toLong()
    }

    override fun disableNetwork(pigeon_instance: WifiManager, netId: Long): Boolean {
        return pigeon_instance.disableNetwork(netId.toInt())
    }

    override fun disconnect(pigeon_instance: WifiManager): Boolean {
        return pigeon_instance.disconnect()
    }

    override fun enableNetwork(pigeon_instance: WifiManager, netId: Long, attemptConnect: Boolean): Boolean {
        return pigeon_instance.enableNetwork(netId.toInt(), attemptConnect)
    }

    override fun getConfiguredNetworks(pigeon_instance: WifiManager): List<WifiConfiguration> {
        return pigeon_instance.configuredNetworks
    }

    override fun getConnectionInfo(pigeon_instance: WifiManager): WifiInfo {
        return pigeon_instance.connectionInfo
    }

    override fun getDhcpInfo(pigeon_instance: WifiManager): DhcpInfo {
        return pigeon_instance.dhcpInfo
    }

    override fun isWifiEnabled(pigeon_instance: WifiManager): Boolean {
        return pigeon_instance.isWifiEnabled
    }

    override fun setWifiEnabled(pigeon_instance: WifiManager, enabled: Boolean): Boolean {
        return pigeon_instance.setWifiEnabled(enabled)
    }
}

val Int.wifiStateApi
    get() = when (this) {
        WifiManager.WIFI_STATE_UNKNOWN -> WifiStateApi.UNKNOWN
        WifiManager.WIFI_STATE_DISABLED -> WifiStateApi.DISABLED
        WifiManager.WIFI_STATE_DISABLING -> WifiStateApi.DISABLING
        WifiManager.WIFI_STATE_ENABLED -> WifiStateApi.ENABLED
        WifiManager.WIFI_STATE_ENABLING -> WifiStateApi.ENABLING
        else -> throw IllegalArgumentException("illegal state: $this")
    }