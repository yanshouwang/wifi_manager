package dev.zeekr.wifi_manager

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.net.wifi.WifiManager

abstract class WifiManagerNetworkIdsChangedListener : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != WifiManager.NETWORK_IDS_CHANGED_ACTION) return
        onChanged()
    }

    abstract fun onChanged()
}