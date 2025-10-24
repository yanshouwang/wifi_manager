package dev.zeekr.wifi_manager

import android.net.DhcpInfo
import java.net.NetworkInterface

class DhcpInfoImpl(registrar: WifiManagerApiPigeonProxyApiRegistrar) : PigeonApiDhcpInfoProxyApi(registrar) {
    override fun getDNS1(pigeon_instance: DhcpInfo): Long {
        return pigeon_instance.dns1.toLong()
    }

    override fun getDNS2(pigeon_instance: DhcpInfo): Long {
        return pigeon_instance.dns2.toLong()
    }

    override fun getGateway(pigeon_instance: DhcpInfo): Long {
        return pigeon_instance.gateway.toLong()
    }

    override fun getIpAddress(pigeon_instance: DhcpInfo): Long {
        return pigeon_instance.ipAddress.toLong()
    }

    override fun getLeaseDuration(pigeon_instance: DhcpInfo): Long {
        return pigeon_instance.leaseDuration.toLong()
    }

    override fun getNetmask(pigeon_instance: DhcpInfo): Long {
        val address = NetworkUtil.intToInetAddress(pigeon_instance.ipAddress)
        val networkInterface = NetworkInterface.getByInetAddress(address)
        val interfaceAddress = networkInterface?.interfaceAddresses?.firstOrNull { it.address == address }
        if (interfaceAddress == null) {
            // See https://issuetracker.google.com/issues/37015180
            return pigeon_instance.netmask.toLong()
        } else {
            val networkPrefixLength = interfaceAddress.networkPrefixLength.toInt()
            return NetworkUtil.prefixLengthToNetmaskInt(networkPrefixLength).toLong()
        }
    }

    override fun getServerAddress(pigeon_instance: DhcpInfo): Long {
        return pigeon_instance.serverAddress.toLong()
    }
}