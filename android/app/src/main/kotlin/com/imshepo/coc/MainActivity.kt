package com.imshepo.coc

import com.android.installreferrer.api.InstallReferrerClient
import com.android.installreferrer.api.InstallReferrerStateListener
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.imshepo.coc/install_referrer")
            .setMethodCallHandler { call, result ->
                if (call.method == "getInstallReferrer") {
                    readInstallReferrer(result)
                } else {
                    result.notImplemented()
                }
            }
    }

    private fun readInstallReferrer(result: MethodChannel.Result) {
        val client = InstallReferrerClient.newBuilder(this).build()
        var replied = false
        fun reply(value: String?) {
            if (replied) return
            replied = true
            runOnUiThread { result.success(value) }
            try {
                client.endConnection()
            } catch (_: Exception) {
            }
        }
        try {
            client.startConnection(object : InstallReferrerStateListener {
                override fun onInstallReferrerSetupFinished(responseCode: Int) {
                    if (responseCode == InstallReferrerClient.InstallReferrerResponse.OK) {
                        val referrer = try {
                            client.installReferrer.installReferrer
                        } catch (_: Exception) {
                            null
                        }
                        reply(referrer)
                    } else {
                        reply(null)
                    }
                }

                override fun onInstallReferrerServiceDisconnected() {
                    reply(null)
                }
            })
        } catch (_: Exception) {
            reply(null)
        }
    }
}
