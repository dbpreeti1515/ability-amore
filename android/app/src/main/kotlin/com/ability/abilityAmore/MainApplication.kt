package com.ability.abilityAmore

import android.app.Application
import com.zegocloud.zpns.ZPNsConfig
import com.zegocloud.zpns.ZPNsManager

class MainApplication : Application() {

    override fun onCreate() {
        super.onCreate()

        val zpnsManager = ZPNsManager.getInstance()
        zpnsManager.init(this)

        val zpnsConfig = ZPNsConfig()
        zpnsConfig.enableFCMPush(true)
        zpnsManager.setPushConfig(zpnsConfig)
    }
}
