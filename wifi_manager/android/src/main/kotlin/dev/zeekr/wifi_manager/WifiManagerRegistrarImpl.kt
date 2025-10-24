package dev.zeekr.wifi_manager

import android.content.Context
import io.flutter.plugin.common.BinaryMessenger

class WifiManagerRegistrarImpl(binaryMessenger: BinaryMessenger, val context: Context) :
    WifiManagerApiPigeonProxyApiRegistrar(binaryMessenger) {
    override fun getPigeonApiWifiManagerProxyApi(): PigeonApiWifiManagerProxyApi {
        return WifiManagerImpl(this, context)
    }

    override fun getPigeonApiWifiConfigurationProxyApi(): PigeonApiWifiConfigurationProxyApi {
        return WifiConfigurationImpl(this)
    }

    override fun getPigeonApiWifiInfoProxyApi(): PigeonApiWifiInfoProxyApi {
        return WifiInfoImpl(this)
    }

    override fun getPigeonApiDhcpInfoProxyApi(): PigeonApiDhcpInfoProxyApi {
        return DhcpInfoImpl(this)
    }

    override fun getPigeonApiWifiManagerStateChangedListenerProxyApi(): PigeonApiWifiManagerStateChangedListenerProxyApi {
        return WifiManagerImpl.StateChangedListenerImpl(this)
    }

    override fun getPigeonApiWifiManagerNetworkStateChangedListenerProxyApi(): PigeonApiWifiManagerNetworkStateChangedListenerProxyApi {
        return WifiManagerImpl.NetworkStateChangedListenerImpl(this)
    }

    override fun getPigeonApiWifiManagerNetworkIdsChangedListenerProxyApi(): PigeonApiWifiManagerNetworkIdsChangedListenerProxyApi {
        return WifiManagerImpl.NetworkIdsChangedListenerImpl(this)
    }

    override fun getPigeonApiWifiManagerRssiChangedListenerProxyApi(): PigeonApiWifiManagerRssiChangedListenerProxyApi {
        return WifiManagerImpl.RssiChangedListenerImpl(this)
    }
}