package com.example.scrybl

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.media.AudioManager
import android.media.ToneGenerator
import android.os.Build
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.speech.tts.TextToSpeech
import android.util.Base64
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.security.KeyStore
import java.util.Calendar
import java.util.Locale
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

class MainActivity : FlutterActivity() {
    companion object {
        private const val CHANNEL = "com.scrybl/native"
        private const val KEYSTORE_ALIAS = "scrybl_token_aes_key"
        private const val SECURE_PREFS = "scrybl_secure_vault"
        private const val REMINDER_REQUEST_CODE = 4201
    }

    private var tts: TextToSpeech? = null
    private var ttsReady = false
    private var pendingTtsText: String? = null
    private var pendingTtsLocale: String? = null
    private var toneGenerator: ToneGenerator? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "saveSecureToken" -> {
                        val key = call.argument<String>("key") ?: "token"
                        val value = call.argument<String>("value")
                        if (value.isNullOrEmpty()) {
                            deleteSecureValue(key)
                            result.success(true)
                        } else {
                            result.success(saveSecureValue(key, value))
                        }
                    }
                    "loadSecureToken" -> {
                        val key = call.argument<String>("key") ?: "token"
                        result.success(loadSecureValue(key))
                    }
                    "deleteSecureToken" -> {
                        val key = call.argument<String>("key") ?: "token"
                        deleteSecureValue(key)
                        result.success(true)
                    }
                    "speakTts" -> {
                        val text = call.argument<String>("text") ?: ""
                        val localeTag = call.argument<String>("locale") ?: "id-ID"
                        speakText(text, localeTag)
                        result.success(true)
                    }
                    "stopTts" -> {
                        tts?.stop()
                        result.success(true)
                    }
                    "playSound" -> {
                        val type = call.argument<String>("type") ?: "correct"
                        playTone(type)
                        result.success(true)
                    }
                    "scheduleDailyReminder" -> {
                        val hour = call.argument<Int>("hour") ?: 19
                        val minute = call.argument<Int>("minute") ?: 30
                        val title = call.argument<String>("title") ?: "Waktunya Jaga Streak Scrybl!"
                        val body = call.argument<String>("body")
                            ?: "Selesaikan 3 soal Daily Warmup sekarang agar streak belajarmu tidak putus."
                        scheduleDailyReminder(hour, minute, title, body)
                        result.success(true)
                    }
                    "cancelDailyReminder" -> {
                        cancelDailyReminder()
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun getOrCreateAesKey(): SecretKey {
        val keyStore = KeyStore.getInstance("AndroidKeyStore").apply { load(null) }
        val existing = keyStore.getKey(KEYSTORE_ALIAS, null) as? SecretKey
        if (existing != null) return existing

        val keyGenerator = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore")
        val spec = KeyGenParameterSpec.Builder(
            KEYSTORE_ALIAS,
            KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT
        )
            .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
            .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
            .setKeySize(256)
            .build()
        keyGenerator.init(spec)
        return keyGenerator.generateKey()
    }

    private fun saveSecureValue(key: String, plainText: String): Boolean {
        return try {
            val cipher = Cipher.getInstance("AES/GCM/NoPadding")
            cipher.init(Cipher.ENCRYPT_MODE, getOrCreateAesKey())
            val iv = cipher.iv
            val encrypted = cipher.doFinal(plainText.toByteArray(Charsets.UTF_8))
            val encoded = Base64.encodeToString(iv, Base64.NO_WRAP) + ":" +
                Base64.encodeToString(encrypted, Base64.NO_WRAP)
            getSharedPreferences(SECURE_PREFS, Context.MODE_PRIVATE)
                .edit()
                .putString(key, encoded)
                .apply()
            true
        } catch (_: Exception) {
            false
        }
    }

    private fun loadSecureValue(key: String): String? {
        return try {
            val stored = getSharedPreferences(SECURE_PREFS, Context.MODE_PRIVATE)
                .getString(key, null) ?: return null
            val parts = stored.split(":")
            if (parts.size != 2) return null
            val iv = Base64.decode(parts[0], Base64.NO_WRAP)
            val cipherBytes = Base64.decode(parts[1], Base64.NO_WRAP)
            val cipher = Cipher.getInstance("AES/GCM/NoPadding")
            cipher.init(Cipher.DECRYPT_MODE, getOrCreateAesKey(), GCMParameterSpec(128, iv))
            String(cipher.doFinal(cipherBytes), Charsets.UTF_8)
        } catch (_: Exception) {
            null
        }
    }

    private fun deleteSecureValue(key: String) {
        getSharedPreferences(SECURE_PREFS, Context.MODE_PRIVATE)
            .edit()
            .remove(key)
            .apply()
    }

    private fun speakText(text: String, localeTag: String) {
        if (text.isBlank()) return
        if (tts == null) {
            pendingTtsText = text
            pendingTtsLocale = localeTag
            tts = TextToSpeech(applicationContext) { status ->
                if (status == TextToSpeech.SUCCESS) {
                    ttsReady = true
                    val pText = pendingTtsText
                    val pLoc = pendingTtsLocale ?: "id-ID"
                    pendingTtsText = null
                    if (!pText.isNullOrBlank()) {
                        dispatchSpeak(pText, pLoc)
                    }
                }
            }
        } else if (ttsReady) {
            dispatchSpeak(text, localeTag)
        } else {
            pendingTtsText = text
            pendingTtsLocale = localeTag
        }
    }

    private fun dispatchSpeak(text: String, localeTag: String) {
        val engine = tts ?: return
        val locale = Locale.forLanguageTag(localeTag)
        val langResult = engine.setLanguage(locale)
        if (langResult == TextToSpeech.LANG_MISSING_DATA || langResult == TextToSpeech.LANG_NOT_SUPPORTED) {
            engine.setLanguage(Locale.US)
        }
        engine.setSpeechRate(0.95f)
        engine.speak(text, TextToSpeech.QUEUE_FLUSH, null, "scrybl_tts_${System.currentTimeMillis()}")
    }

    private fun playTone(type: String) {
        try {
            if (toneGenerator == null) {
                toneGenerator = ToneGenerator(AudioManager.STREAM_MUSIC, 65)
            }
            val (tone, durationMs) = when (type) {
                "wrong" -> Pair(ToneGenerator.TONE_PROP_NACK, 180)
                "levelUp" -> Pair(ToneGenerator.TONE_PROP_BEEP2, 260)
                "timerDone" -> Pair(ToneGenerator.TONE_CDMA_ALERT_CALL_GUARD, 420)
                else -> Pair(ToneGenerator.TONE_PROP_ACK, 140)
            }
            toneGenerator?.startTone(tone, durationMs)
        } catch (_: Exception) {
            // Aman di perangkat tanpa hardware audio stream.
        }
    }

    private fun scheduleDailyReminder(hour: Int, minute: Int, title: String, body: String) {
        val alarmManager = getSystemService(Context.ALARM_SERVICE) as? AlarmManager ?: return
        val intent = Intent(this, DailyReminderReceiver::class.java).apply {
            putExtra("title", title)
            putExtra("body", body)
        }
        val pendingIntent = PendingIntent.getBroadcast(
            this,
            REMINDER_REQUEST_CODE,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val cal = Calendar.getInstance().apply {
            set(Calendar.HOUR_OF_DAY, hour)
            set(Calendar.MINUTE, minute)
            set(Calendar.SECOND, 0)
            set(Calendar.MILLISECOND, 0)
            if (timeInMillis <= System.currentTimeMillis()) {
                add(Calendar.DAY_OF_YEAR, 1)
            }
        }

        alarmManager.setInexactRepeating(
            AlarmManager.RTC_WAKEUP,
            cal.timeInMillis,
            AlarmManager.INTERVAL_DAY,
            pendingIntent
        )
    }

    private fun cancelDailyReminder() {
        val alarmManager = getSystemService(Context.ALARM_SERVICE) as? AlarmManager ?: return
        val intent = Intent(this, DailyReminderReceiver::class.java)
        val pendingIntent = PendingIntent.getBroadcast(
            this,
            REMINDER_REQUEST_CODE,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        alarmManager.cancel(pendingIntent)
    }

    override fun onDestroy() {
        tts?.stop()
        tts?.shutdown()
        tts = null
        toneGenerator?.release()
        toneGenerator = null
        super.onDestroy()
    }
}
