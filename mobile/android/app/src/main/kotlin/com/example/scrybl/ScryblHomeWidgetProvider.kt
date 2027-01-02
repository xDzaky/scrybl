package com.example.scrybl

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Color
import android.net.Uri
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider

class ScryblHomeWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val dotIds = intArrayOf(
            R.id.day_dot_0, R.id.day_dot_1, R.id.day_dot_2, R.id.day_dot_3,
            R.id.day_dot_4, R.id.day_dot_5, R.id.day_dot_6
        )
        val lblIds = intArrayOf(
            R.id.day_lbl_0, R.id.day_lbl_1, R.id.day_lbl_2, R.id.day_lbl_3,
            R.id.day_lbl_4, R.id.day_lbl_5, R.id.day_lbl_6
        )
        val defaultLabels = listOf("Sen", "Sel", "Rab", "Kam", "Jum", "Sab", "Min")

        appWidgetIds.forEach { widgetId ->
            val views = RemoteViews(context.packageName, R.layout.scrybl_home_widget).apply {
                val enabled = widgetData.getBoolean("home_widget_enabled", true)
                val theme = widgetData.getString("accent_theme", "Cobalt") ?: "Cobalt"
                val streakDays = widgetData.getInt("streak_days", 0)
                val dailyCompleted = widgetData.getInt("daily_completed", 0)
                val dailyTarget = widgetData.getInt("daily_target", 5)
                val totalXp = widgetData.getInt("total_xp", 0)

                val bgRes = when (theme) {
                    "Emerald" -> R.drawable.scrybl_widget_bg_emerald
                    "Violet" -> R.drawable.scrybl_widget_bg_violet
                    "Amber" -> R.drawable.scrybl_widget_bg_amber
                    else -> R.drawable.scrybl_widget_bg_cobalt
                }
                val todayRingRes = when (theme) {
                    "Emerald" -> R.drawable.scrybl_day_today_emerald
                    "Violet" -> R.drawable.scrybl_day_today_violet
                    "Amber" -> R.drawable.scrybl_day_today_amber
                    else -> R.drawable.scrybl_day_today_cobalt
                }
                val accentTextColor = when (theme) {
                    "Emerald" -> Color.parseColor("#34D399")
                    "Violet" -> Color.parseColor("#C4B5FD")
                    "Amber" -> Color.parseColor("#FBBF24")
                    else -> Color.parseColor("#60A5FA")
                }

                setInt(R.id.widget_root, "setBackgroundResource", bgRes)

                val pendingIntent = HomeWidgetLaunchIntent.getActivity(
                    context,
                    MainActivity::class.java,
                    Uri.parse("scrybl://widget/warmup")
                )
                setOnClickPendingIntent(R.id.widget_root, pendingIntent)

                if (enabled) {
                    setTextViewText(R.id.widget_title, "Target Harian")
                    setTextViewText(R.id.widget_subtitle, "🔥 $streakDays Hari Streak • $totalXp XP")
                    setTextViewText(R.id.widget_badge, "$dailyCompleted/$dailyTarget")
                    setTextColor(R.id.widget_badge, accentTextColor)
                } else {
                    setTextViewText(R.id.widget_title, "Widget Nonaktif")
                    setTextViewText(R.id.widget_subtitle, "Aktifkan di Pengaturan Scrybl")
                    setTextViewText(R.id.widget_badge, "OFF")
                    setTextColor(R.id.widget_badge, Color.parseColor("#94A3B8"))
                }

                val rawLabels = widgetData.getString("day_labels", null)
                val labels = if (!rawLabels.isNullOrBlank()) rawLabels.split(",") else defaultLabels
                val rawDone = widgetData.getString("day_done_flags", null)
                val doneFlags = if (!rawDone.isNullOrBlank()) rawDone.split(",") else List(7) { "0" }

                for (i in 0 until 7) {
                    val isToday = i == 6
                    val isDone = doneFlags.getOrNull(i) == "1"
                    val label = labels.getOrNull(i) ?: defaultLabels[i]

                    setTextViewText(lblIds[i], label)
                    setTextColor(
                        lblIds[i],
                        if (isToday) accentTextColor else Color.parseColor("#94A3B8")
                    )

                    when {
                        isDone -> {
                            setInt(dotIds[i], "setBackgroundResource", R.drawable.scrybl_day_done)
                            setTextViewText(dotIds[i], "✓")
                            setTextColor(dotIds[i], Color.WHITE)
                        }
                        isToday -> {
                            setInt(dotIds[i], "setBackgroundResource", todayRingRes)
                            setTextViewText(dotIds[i], "•")
                            setTextColor(dotIds[i], accentTextColor)
                        }
                        else -> {
                            setInt(dotIds[i], "setBackgroundResource", R.drawable.scrybl_day_idle)
                            setTextViewText(dotIds[i], "")
                        }
                    }
                }
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
