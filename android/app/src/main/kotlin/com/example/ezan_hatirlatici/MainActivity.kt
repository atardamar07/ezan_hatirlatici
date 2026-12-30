package com.minicoreapps.ezan_hatirlatici

import android.content.ActivityNotFoundException
import android.content.Intent
import android.hardware.GeomagneticField
import android.media.RingtoneManager
import android.net.Uri
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val soundRequest = 4201
    private var soundResult: MethodChannel.Result? = null

    @Deprecated("FlutterActivity is not a ComponentActivity")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != soundRequest) return
        @Suppress("DEPRECATION")
        val uri = data?.getParcelableExtra<Uri>(RingtoneManager.EXTRA_RINGTONE_PICKED_URI)
        soundResult?.success(
            if (resultCode != RESULT_OK || uri == null) null
            else mapOf(
                "uri" to uri.toString(),
                "name" to (RingtoneManager.getRingtone(this, uri)?.getTitle(this) ?: uri.lastPathSegment.orEmpty()),
            )
        )
        soundResult = null
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "ezan_hatirlatici/platform")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    // Pusula: manyetik kuzey ile gerçek kuzey arasındaki sapma (Android'in yerleşik dünya manyetik modeli)
                    "declination" -> {
                        val lat = call.argument<Double>("lat")
                        val lon = call.argument<Double>("lon")
                        if (lat == null || lon == null) {
                            result.notImplemented()
                        } else {
                            val field = GeomagneticField(lat.toFloat(), lon.toFloat(), 0f, System.currentTimeMillis())
                            result.success(field.declination.toDouble())
                        }
                    }
                    // Telefonun bildirim sesleri listesi; sonuç onActivityResult'ta döner
                    "pickNotificationSound" -> {
                        soundResult?.success(null)
                        soundResult = null
                        val intent = Intent(RingtoneManager.ACTION_RINGTONE_PICKER)
                            .putExtra(RingtoneManager.EXTRA_RINGTONE_TYPE, RingtoneManager.TYPE_NOTIFICATION)
                            .putExtra(RingtoneManager.EXTRA_RINGTONE_SHOW_DEFAULT, false)
                            .putExtra(RingtoneManager.EXTRA_RINGTONE_SHOW_SILENT, false)
                            .putExtra(
                                RingtoneManager.EXTRA_RINGTONE_EXISTING_URI,
                                call.argument<String>("current")?.let(Uri::parse),
                            )
                        try {
                            @Suppress("DEPRECATION")
                            startActivityForResult(intent, soundRequest)
                            soundResult = result
                        } catch (e: ActivityNotFoundException) {
                            result.error("no_picker", e.message, null)
                        }
                    }
                    // Gizlilik politikası bağlantısını tarayıcıda açar (tek bağlantı için url_launcher eklenmedi)
                    "openUrl" -> {
                        val url = call.argument<String>("url")
                        try {
                            startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
                            result.success(true)
                        } catch (e: ActivityNotFoundException) {
                            result.success(false)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
