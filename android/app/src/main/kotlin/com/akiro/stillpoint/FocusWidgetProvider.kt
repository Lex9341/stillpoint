package com.akiro.stillpoint

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Home-screen widget: today's progress toward the daily goal, the streak, and
 * a one-tap start for the last-used timer length. All texts arrive already
 * localized from the app (see HomeWidgetService in Dart); the widget only
 * decides between "today" and "new day" texts, because the app may not have
 * run since midnight.
 */
class FocusWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        val today = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Date())
        val isToday = widgetData.getString("ff_day", null) == today
        val progress = if (isToday) number(widgetData, "ff_progress_percent") else 0
        val progressText = widgetData.getString(
            if (isToday) "ff_text_progress" else "ff_text_progress_new_day",
            null,
        ) ?: ""
        val streakText = widgetData.getString("ff_text_streak", null) ?: ""
        val minutes = number(widgetData, "ff_start_minutes").takeIf { it > 0 } ?: 25

        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.focus_widget).apply {
                setTextViewText(R.id.widget_title, widgetData.getString("ff_title", null) ?: "Stillpoint")
                setTextViewText(R.id.widget_progress_text, progressText)
                setProgressBar(R.id.widget_progress, 100, progress, false)
                setTextViewText(R.id.widget_streak, streakText)
                setViewVisibility(
                    R.id.widget_streak,
                    if (streakText.isEmpty()) View.GONE else View.VISIBLE,
                )
                setTextViewText(R.id.widget_start, widgetData.getString("ff_text_start", null) ?: "▶")
                setOnClickPendingIntent(
                    R.id.widget_root,
                    HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
                )
                setOnClickPendingIntent(
                    R.id.widget_start,
                    HomeWidgetLaunchIntent.getActivity(
                        context,
                        MainActivity::class.java,
                        Uri.parse("stillpoint://start?minutes=$minutes"),
                    ),
                )
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }

    // Dart ints arrive as Int or Long depending on size.
    private fun number(prefs: SharedPreferences, key: String): Int =
        (prefs.all[key] as? Number)?.toInt() ?: 0
}
