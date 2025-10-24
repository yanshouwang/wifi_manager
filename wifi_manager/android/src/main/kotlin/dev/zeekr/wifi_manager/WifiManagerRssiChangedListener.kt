package dev.zeekr.wifi_manager

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.net.wifi.WifiManager

abstract class WifiManagerRssiChangedListener : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != WifiManager.RSSI_CHANGED_ACTION) return
        val rssi = intent.getIntExtra(WifiManager.EXTRA_NEW_RSSI, 0)
        onChanged(rssi)
    }

    abstract fun onChanged(rssi: Int)
}