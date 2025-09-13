package com.tripmate.customer

import io.flutter.embedding.android.FlutterActivity
import android.content.Intent
import android.net.Uri
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.example.mapservice/channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "openGoogleMaps" -> {
                    val lat = call.argument<Double>("lat")
                    val long = call.argument<Double>("long")
                    if (lat != null && long != null) {
                        openGoogleMaps(lat, long)
                        result.success(null)
                    } else {
                        result.error("INVALID_ARGUMENTS", "Invalid coordinates", null)
                    }
                }

                "openGoogleMapsByAddress" -> {
                    val address = call.argument<String>("address")
                    if (!address.isNullOrEmpty()) {
                        openGoogleMapsByAddress(address)
                        result.success(null)
                    } else {
                        result.error("INVALID_ARGUMENTS", "Address cannot be empty", null)
                    }
                }

                else -> result.notImplemented()
            }
        }
    }

    private fun openGoogleMaps(lat: Double, long: Double) {
        val uri = Uri.parse("geo:$lat,$long?q=$lat,$long")
        val intent = Intent(Intent.ACTION_VIEW, uri).apply {
            setPackage("com.google.android.apps.maps")
        }
        if (intent.resolveActivity(packageManager) != null) {
            startActivity(intent)
        } else {
            val webUri = Uri.parse("https://www.google.com/maps/search/?api=1&query=$lat,$long")
            startActivity(Intent(Intent.ACTION_VIEW, webUri))
        }
    }

    private fun openGoogleMapsByAddress(address: String) {
        val uri = Uri.parse("geo:0,0?q=${Uri.encode(address)}")
        val intent = Intent(Intent.ACTION_VIEW, uri).apply {
            setPackage("com.google.android.apps.maps")
        }
        if (intent.resolveActivity(packageManager) != null) {
            startActivity(intent)
        } else {
            val webUri = Uri.parse("https://www.google.com/maps/search/?api=1&query=${Uri.encode(address)}")
            startActivity(Intent(Intent.ACTION_VIEW, webUri))
        }
    }
}