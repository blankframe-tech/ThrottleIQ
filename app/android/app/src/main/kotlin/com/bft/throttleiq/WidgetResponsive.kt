package com.bft.throttleiq

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Color
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.util.SizeF
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import kotlin.math.roundToInt

internal enum class WidgetSize(val sizeF: SizeF) {
    STRIP_2X1(SizeF(110f, 40f)),
    STRIP_4X1(SizeF(230f, 40f)),
    SMALL_2X2(SizeF(110f, 100f)),
    MEDIUM_4X2(SizeF(230f, 100f)),
    LARGE_4X4(SizeF(230f, 200f)),
}

internal fun updateResponsiveWidgets(
    context: Context,
    appWidgetManager: AppWidgetManager,
    appWidgetIds: IntArray,
    sizes: List<WidgetSize>,
    defaultSize: WidgetSize,
    builder: (WidgetSize) -> RemoteViews,
) {
    appWidgetIds.forEach { widgetId ->
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val map = sizes.associate { it.sizeF to builder(it) }
            appWidgetManager.updateAppWidget(widgetId, RemoteViews(map))
        } else {
            val options = appWidgetManager.getAppWidgetOptions(widgetId)
            val chosen = resolveLegacySize(options, sizes, defaultSize)
            appWidgetManager.updateAppWidget(widgetId, builder(chosen))
        }
    }
}

private fun resolveLegacySize(
    options: Bundle?,
    sizes: List<WidgetSize>,
    defaultSize: WidgetSize,
): WidgetSize {
    if (options == null) return defaultSize
    val minW = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0).toFloat()
    val minH = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT, 0).toFloat()
    if (minW <= 0f || minH <= 0f) return defaultSize
    val fitting = sizes.filter { it.sizeF.width <= minW && it.sizeF.height <= minH }
    if (fitting.isNotEmpty()) {
        return fitting.maxBy { it.sizeF.width * it.sizeF.height }
    }
    return sizes.minByOrNull { it.sizeF.width * it.sizeF.height } ?: defaultSize
}

private fun launchIntent(context: Context, uri: String) =
    HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java, Uri.parse(uri))

internal object WidgetBuilders {

    fun buildStartRide(
        context: Context,
        prefs: SharedPreferences,
        theme: WidgetTheme,
        size: WidgetSize,
    ): RemoteViews {
        val placeholder = context.getString(R.string.widget_placeholder_value)
        val noData = context.getString(R.string.widget_placeholder_no_data)
        val bike = prefs.getStringOrNull(WidgetKeys.ACTIVE_BIKE_NAME) ?: placeholder
        val odo = prefs.getStringOrNull(WidgetKeys.ACTIVE_BIKE_ODO) ?: placeholder
        val lastRide = prefs.getStringOrNull(WidgetKeys.LAST_RIDE_SUMMARY) ?: noData
        val weekly = prefs.getStringOrNull(WidgetKeys.WEEKLY_KM) ?: placeholder
        val streak = prefs.getStringOrNull(WidgetKeys.STREAK_DAYS) ?: placeholder
        val service = prefs.getStringOrNull(WidgetKeys.SERVICE_SUMMARY)
            ?: context.getString(R.string.widget_placeholder_no_service)

        return when (size) {
            WidgetSize.STRIP_2X1, WidgetSize.STRIP_4X1 ->
                RemoteViews(context.packageName, R.layout.widget_start_ride).apply {
                    applyPanelTheme(theme)
                    applyCtaTheme(theme)
                    setOnClickPendingIntent(
                        R.id.widget_start_ride_root,
                        launchIntent(context, START_RIDE_URI)
                    )
                }

            WidgetSize.SMALL_2X2 ->
                RemoteViews(context.packageName, R.layout.widget_start_ride_small).apply {
                    applyPanelTheme(theme)
                    applyCtaTheme(theme)
                    setTextColor(R.id.widget_bike_name, theme.textPrimary)
                    setTextColor(R.id.widget_last_ride, theme.textTertiary)
                    setTextViewText(R.id.widget_bike_name, bike)
                    setTextViewText(R.id.widget_last_ride, lastRide)
                    setOnClickPendingIntent(
                        R.id.widget_start_ride_root,
                        launchIntent(context, START_RIDE_URI)
                    )
                }

            WidgetSize.MEDIUM_4X2 ->
                RemoteViews(context.packageName, R.layout.widget_start_ride_medium).apply {
                    applyPanelTheme(theme)
                    applyCtaTheme(theme)
                    setInt(R.id.widget_accent_bar, "setBackgroundColor", theme.primary)
                    setTextColor(R.id.widget_bike_name, theme.textPrimary)
                    setTextColor(R.id.widget_bike_odo, theme.primary)
                    setTextColor(R.id.widget_last_ride, theme.textTertiary)
                    setTextViewText(R.id.widget_bike_name, bike)
                    setTextViewText(R.id.widget_bike_odo, odo)
                    setTextViewText(R.id.widget_last_ride, lastRide)
                    setOnClickPendingIntent(
                        R.id.widget_start_ride_root,
                        launchIntent(context, STATS_URI)
                    )
                    setOnClickPendingIntent(
                        R.id.widget_cta_block,
                        launchIntent(context, START_RIDE_URI)
                    )
                }

            WidgetSize.LARGE_4X4 ->
                RemoteViews(context.packageName, R.layout.widget_cockpit_large).apply {
                    applyPanelTheme(theme)
                    applyCtaTheme(theme)
                    setInt(R.id.widget_accent_bar, "setBackgroundColor", theme.primary)
                    setInt(R.id.widget_surface_card_1, "setColorFilter", theme.surface)
                    setInt(R.id.widget_surface_card_2, "setColorFilter", theme.surface)
                    setInt(R.id.widget_fuel_cta_bg, "setColorFilter", theme.border)
                    setTextColor(R.id.widget_bike_name, theme.textPrimary)
                    setTextColor(R.id.widget_bike_odo, theme.primary)
                    setTextColor(R.id.widget_last_ride, theme.textTertiary)
                    setTextColor(R.id.widget_label_1, theme.textTertiary)
                    setTextColor(R.id.widget_label_2, theme.textTertiary)
                    setTextColor(R.id.widget_weekly_value, theme.primary)
                    setTextColor(R.id.widget_streak_value, theme.textPrimary)
                    setTextColor(R.id.widget_service_line, theme.textMuted)
                    setTextColor(R.id.widget_fuel_cta_text, theme.textPrimary)
                    setTextViewText(R.id.widget_bike_name, bike)
                    setTextViewText(R.id.widget_bike_odo, odo)
                    setTextViewText(R.id.widget_last_ride, lastRide)
                    setTextViewText(R.id.widget_weekly_value, weekly)
                    setTextViewText(R.id.widget_streak_value, streak)
                    setTextViewText(R.id.widget_service_line, service)
                    setOnClickPendingIntent(
                        R.id.widget_start_ride_root,
                        launchIntent(context, STATS_URI)
                    )
                    setOnClickPendingIntent(
                        R.id.widget_cta_block,
                        launchIntent(context, START_RIDE_URI)
                    )
                    setOnClickPendingIntent(
                        R.id.widget_fuel_cta_block,
                        launchIntent(context, FUEL_LOG_URI)
                    )
                }
        }
    }

    fun buildFuelLog(
        context: Context,
        prefs: SharedPreferences,
        theme: WidgetTheme,
        size: WidgetSize,
    ): RemoteViews {
        val placeholder = context.getString(R.string.widget_placeholder_value)
        val noData = context.getString(R.string.widget_placeholder_no_data)
        val bike = prefs.getStringOrNull(WidgetKeys.ACTIVE_BIKE_NAME) ?: placeholder
        val avgKml = prefs.getStringOrNull(WidgetKeys.FUEL_AVG_KML) ?: placeholder
        val lastKml = prefs.getStringOrNull(WidgetKeys.FUEL_LAST_KML) ?: placeholder
        val monthSpend = prefs.getStringOrNull(WidgetKeys.FUEL_MONTH_SPEND) ?: placeholder
        val costKm = prefs.getStringOrNull(WidgetKeys.FUEL_COST_PER_KM) ?: placeholder
        val lastFill = prefs.getStringOrNull(WidgetKeys.FUEL_LAST_FILL) ?: noData
        val r1 = prefs.getStringOrNull(WidgetKeys.FUEL_RECENT_1) ?: noData
        val r2 = prefs.getStringOrNull(WidgetKeys.FUEL_RECENT_2) ?: ""
        val r3 = prefs.getStringOrNull(WidgetKeys.FUEL_RECENT_3) ?: ""

        return when (size) {
            WidgetSize.STRIP_2X1, WidgetSize.STRIP_4X1 ->
                RemoteViews(context.packageName, R.layout.widget_fuel_log).apply {
                    applyPanelTheme(theme)
                    applyCtaTheme(theme)
                    setOnClickPendingIntent(
                        R.id.widget_fuel_log_root,
                        launchIntent(context, FUEL_LOG_URI)
                    )
                }

            WidgetSize.SMALL_2X2 ->
                RemoteViews(context.packageName, R.layout.widget_fuel_log_small).apply {
                    applyPanelTheme(theme)
                    applyCtaTheme(theme)
                    setTextColor(R.id.widget_fuel_avg_value, theme.primary)
                    setTextColor(R.id.widget_fuel_month_spend, theme.textMuted)
                    setTextViewText(R.id.widget_fuel_avg_value, avgKml)
                    setTextViewText(R.id.widget_fuel_month_spend, monthSpend)
                    setOnClickPendingIntent(
                        R.id.widget_fuel_log_root,
                        launchIntent(context, FUEL_HISTORY_URI)
                    )
                    setOnClickPendingIntent(
                        R.id.widget_cta_block,
                        launchIntent(context, FUEL_LOG_URI)
                    )
                }

            WidgetSize.MEDIUM_4X2 ->
                RemoteViews(context.packageName, R.layout.widget_fuel_log_medium).apply {
                    applyPanelTheme(theme)
                    applyCtaTheme(theme)
                    setInt(R.id.widget_accent_bar, "setBackgroundColor", theme.primary)
                    setTextColor(R.id.widget_fuel_bike, theme.textTertiary)
                    setTextColor(R.id.widget_label_1, theme.textTertiary)
                    setTextColor(R.id.widget_label_2, theme.textTertiary)
                    setTextColor(R.id.widget_fuel_avg_value, theme.primary)
                    setTextColor(R.id.widget_fuel_month_spend, theme.textPrimary)
                    setTextColor(R.id.widget_fuel_last_fill, theme.textMuted)
                    setTextViewText(R.id.widget_fuel_bike, bike)
                    setTextViewText(R.id.widget_fuel_avg_value, avgKml)
                    setTextViewText(R.id.widget_fuel_month_spend, monthSpend)
                    setTextViewText(R.id.widget_fuel_last_fill, lastFill)
                    setOnClickPendingIntent(
                        R.id.widget_fuel_log_root,
                        launchIntent(context, FUEL_HISTORY_URI)
                    )
                    setOnClickPendingIntent(
                        R.id.widget_cta_block,
                        launchIntent(context, FUEL_LOG_URI)
                    )
                }

            WidgetSize.LARGE_4X4 ->
                RemoteViews(context.packageName, R.layout.widget_fuel_log_large).apply {
                    applyPanelTheme(theme)
                    applyCtaTheme(theme)
                    setInt(R.id.widget_accent_bar, "setBackgroundColor", theme.primary)
                    setTextColor(R.id.widget_fuel_bike, theme.textTertiary)
                    setTextColor(R.id.widget_label_1, theme.textTertiary)
                    setTextColor(R.id.widget_label_2, theme.textTertiary)
                    setTextColor(R.id.widget_label_3, theme.textTertiary)
                    setTextColor(R.id.widget_label_4, theme.textTertiary)
                    setTextColor(R.id.widget_fuel_recent_header, theme.textTertiary)
                    setTextColor(R.id.widget_fuel_avg_value, theme.primary)
                    setTextColor(R.id.widget_fuel_month_spend, theme.textPrimary)
                    setTextColor(R.id.widget_fuel_last_value, theme.textPrimary)
                    setTextColor(R.id.widget_fuel_cost_km, theme.textMuted)
                    setTextColor(R.id.widget_fuel_recent_1, theme.textPrimary)
                    setTextColor(R.id.widget_fuel_recent_2, theme.textMuted)
                    setTextColor(R.id.widget_fuel_recent_3, theme.textMuted)
                    setTextViewText(R.id.widget_fuel_bike, bike)
                    setTextViewText(R.id.widget_fuel_avg_value, avgKml)
                    setTextViewText(R.id.widget_fuel_month_spend, monthSpend)
                    setTextViewText(R.id.widget_fuel_last_value, lastKml)
                    setTextViewText(R.id.widget_fuel_cost_km, costKm)
                    setTextViewText(R.id.widget_fuel_recent_1, r1)
                    setTextViewText(R.id.widget_fuel_recent_2, r2)
                    setTextViewText(R.id.widget_fuel_recent_3, r3)
                    setViewVisibility(
                        R.id.widget_fuel_recent_2,
                        if (r2.isNotEmpty()) View.VISIBLE else View.GONE
                    )
                    setViewVisibility(
                        R.id.widget_fuel_recent_3,
                        if (r3.isNotEmpty()) View.VISIBLE else View.GONE
                    )
                    setOnClickPendingIntent(
                        R.id.widget_fuel_log_root,
                        launchIntent(context, FUEL_HISTORY_URI)
                    )
                    setOnClickPendingIntent(
                        R.id.widget_cta_block,
                        launchIntent(context, FUEL_LOG_URI)
                    )
                }
        }
    }

    fun buildRideStatsOrAnalytics(
        context: Context,
        prefs: SharedPreferences,
        theme: WidgetTheme,
        size: WidgetSize,
        analyticsDestination: Boolean = false,
    ): RemoteViews {
        val placeholder = context.getString(R.string.widget_placeholder_value)
        val noData = context.getString(R.string.widget_placeholder_no_data)
        val weekly = prefs.getStringOrNull(WidgetKeys.WEEKLY_KM) ?: placeholder
        val monthly = prefs.getStringOrNull(WidgetKeys.MONTHLY_KM) ?: placeholder
        val total = prefs.getStringOrNull(WidgetKeys.TOTAL_KM) ?: placeholder
        val rides = prefs.getStringOrNull(WidgetKeys.RIDE_COUNT) ?: noData
        val streak = prefs.getStringOrNull(WidgetKeys.STREAK_DAYS) ?: ""
        val avgSpeed = prefs.getStringOrNull(WidgetKeys.AVG_SPEED) ?: placeholder
        val topSpeed = prefs.getStringOrNull(WidgetKeys.TOP_SPEED) ?: placeholder
        val duration = prefs.getStringOrNull(WidgetKeys.TOTAL_DURATION) ?: placeholder
        val score = prefs.getStringOrNull(WidgetKeys.AVG_SCORE) ?: placeholder
        val fuelAvg = prefs.getStringOrNull(WidgetKeys.FUEL_AVG_KML) ?: placeholder
        val tapUri = if (analyticsDestination || size == WidgetSize.LARGE_4X4) {
            ANALYTICS_URI
        } else {
            STATS_URI
        }

        return when (size) {
            WidgetSize.STRIP_2X1, WidgetSize.SMALL_2X2 ->
                RemoteViews(context.packageName, R.layout.widget_ride_stats_small).apply {
                    applyPanelTheme(theme)
                    setInt(R.id.widget_accent_bar, "setBackgroundColor", theme.primary)
                    setTextColor(R.id.widget_label_1, theme.textTertiary)
                    setTextColor(R.id.widget_stats_weekly_value, theme.primary)
                    setTextColor(R.id.widget_stats_rides, theme.textMuted)
                    setTextColor(R.id.widget_stats_streak, theme.textTertiary)
                    setTextViewText(R.id.widget_stats_weekly_value, weekly)
                    setTextViewText(R.id.widget_stats_rides, rides)
                    setTextViewText(R.id.widget_stats_streak, streak)
                    setViewVisibility(
                        R.id.widget_stats_streak,
                        if (streak.isNotEmpty()) View.VISIBLE else View.GONE
                    )
                    setOnClickPendingIntent(
                        R.id.widget_ride_stats_root,
                        launchIntent(context, tapUri)
                    )
                }

            WidgetSize.STRIP_4X1 ->
                RemoteViews(context.packageName, R.layout.widget_ride_stats_strip).apply {
                    applyPanelTheme(theme)
                    setInt(R.id.widget_accent_bar, "setBackgroundColor", theme.primary)
                    setTextColor(R.id.widget_label_2, theme.textTertiary)
                    setTextColor(R.id.widget_stats_weekly_value, theme.primary)
                    setTextColor(R.id.widget_stats_total_value, theme.textPrimary)
                    setTextColor(R.id.widget_stats_rides, theme.textMuted)
                    setTextViewText(R.id.widget_stats_weekly_value, weekly)
                    setTextViewText(R.id.widget_stats_total_value, total)
                    setTextViewText(R.id.widget_stats_rides, rides)
                    setOnClickPendingIntent(
                        R.id.widget_ride_stats_root,
                        launchIntent(context, tapUri)
                    )
                }

            WidgetSize.MEDIUM_4X2 ->
                RemoteViews(context.packageName, R.layout.widget_ride_stats).apply {
                    applyPanelTheme(theme)
                    setInt(R.id.widget_accent_bar, "setBackgroundColor", theme.primary)
                    setTextColor(R.id.widget_label_1, theme.textTertiary)
                    setTextColor(R.id.widget_label_2, theme.textTertiary)
                    setTextColor(R.id.widget_stats_weekly_value, theme.primary)
                    setTextColor(R.id.widget_stats_total_value, theme.textPrimary)
                    setTextColor(R.id.widget_stats_rides, theme.textMuted)
                    setTextViewText(R.id.widget_stats_weekly_value, weekly)
                    setTextViewText(R.id.widget_stats_total_value, total)
                    setTextViewText(R.id.widget_stats_rides, rides)
                    setOnClickPendingIntent(
                        R.id.widget_ride_stats_root,
                        launchIntent(context, tapUri)
                    )
                }

            WidgetSize.LARGE_4X4 ->
                RemoteViews(context.packageName, R.layout.widget_analytics_large).apply {
                    applyPanelTheme(theme)
                    setInt(R.id.widget_accent_bar, "setBackgroundColor", theme.primary)
                    listOf(
                        R.id.widget_label_1, R.id.widget_label_2, R.id.widget_label_3,
                        R.id.widget_label_4, R.id.widget_label_5, R.id.widget_label_6,
                        R.id.widget_label_7, R.id.widget_label_8, R.id.widget_label_9,
                        R.id.widget_chart_label
                    ).forEach { setTextColor(it, theme.textTertiary) }
                    setTextColor(R.id.widget_stats_streak, theme.primary)
                    setTextColor(R.id.widget_stats_weekly_value, theme.primary)
                    setTextColor(R.id.widget_analytics_monthly, theme.textPrimary)
                    setTextColor(R.id.widget_stats_total_value, theme.textPrimary)
                    setTextColor(R.id.widget_analytics_avg_speed, theme.textPrimary)
                    setTextColor(R.id.widget_analytics_top_speed, theme.textPrimary)
                    setTextColor(R.id.widget_analytics_duration, theme.textPrimary)
                    setTextColor(R.id.widget_analytics_score, theme.primary)
                    setTextColor(R.id.widget_analytics_fuel, theme.textPrimary)
                    setTextColor(R.id.widget_stats_rides, theme.textMuted)

                    setTextViewText(R.id.widget_stats_streak, streak)
                    setTextViewText(R.id.widget_stats_weekly_value, weekly)
                    setTextViewText(R.id.widget_analytics_monthly, monthly)
                    setTextViewText(R.id.widget_stats_total_value, total)
                    setTextViewText(R.id.widget_analytics_avg_speed, avgSpeed)
                    setTextViewText(R.id.widget_analytics_top_speed, topSpeed)
                    setTextViewText(R.id.widget_analytics_duration, duration)
                    setTextViewText(R.id.widget_analytics_score, score)
                    setTextViewText(R.id.widget_analytics_fuel, fuelAvg)
                    setTextViewText(R.id.widget_stats_rides, rides)
                    applySevenDayBars(context, prefs, theme)
                    setOnClickPendingIntent(
                        R.id.widget_analytics_root,
                        launchIntent(context, ANALYTICS_URI)
                    )
                }
        }
    }

    private fun RemoteViews.applySevenDayBars(
        context: Context,
        prefs: SharedPreferences,
        theme: WidgetTheme,
    ) {
        val labels = (prefs.getStringOrNull(WidgetKeys.DAY_LABELS) ?: "M,T,W,T,F,S,S").split(",")
        val ratios = (prefs.getStringOrNull(WidgetKeys.DAY_RATIOS) ?: "0,0,0,0,0,0,0")
            .split(",")
            .map { it.toFloatOrNull()?.coerceIn(0f, 1f) ?: 0f }

        val wrapIds = intArrayOf(
            R.id.widget_bar_wrap_0, R.id.widget_bar_wrap_1, R.id.widget_bar_wrap_2,
            R.id.widget_bar_wrap_3, R.id.widget_bar_wrap_4, R.id.widget_bar_wrap_5,
            R.id.widget_bar_wrap_6
        )
        val fillIds = intArrayOf(
            R.id.widget_bar_fill_0, R.id.widget_bar_fill_1, R.id.widget_bar_fill_2,
            R.id.widget_bar_fill_3, R.id.widget_bar_fill_4, R.id.widget_bar_fill_5,
            R.id.widget_bar_fill_6
        )
        val dayIds = intArrayOf(
            R.id.widget_bar_day_0, R.id.widget_bar_day_1, R.id.widget_bar_day_2,
            R.id.widget_bar_day_3, R.id.widget_bar_day_4, R.id.widget_bar_day_5,
            R.id.widget_bar_day_6
        )

        val density = context.resources.displayMetrics.density
        val maxHeightPx = (44f * density).roundToInt().coerceAtLeast(16)
        val zeroTickPx = (3f * density).roundToInt().coerceAtLeast(2)
        val minBarPx = (5f * density).roundToInt().coerceAtLeast(3)

        for (i in 0 until 7) {
            val label = labels.getOrNull(i) ?: ""
            val ratio = ratios.getOrNull(i) ?: 0f
            setTextViewText(dayIds[i], label)
            setTextColor(
                dayIds[i],
                if (i == 6) theme.textPrimary else theme.textTertiary
            )
            val barPx = if (ratio <= 0f) {
                zeroTickPx
            } else {
                (ratio * maxHeightPx).roundToInt().coerceAtLeast(minBarPx)
            }
            val topPad = (maxHeightPx - barPx).coerceAtLeast(0)
            setViewPadding(wrapIds[i], 0, topPad, 0, 0)
            setInt(
                fillIds[i],
                "setColorFilter",
                if (ratio <= 0f) theme.border else theme.primary
            )
        }
    }

    fun buildMaintenance(
        context: Context,
        prefs: SharedPreferences,
        theme: WidgetTheme,
        size: WidgetSize,
    ): RemoteViews {
        val placeholder = context.getString(R.string.widget_placeholder_value)
        val noService = context.getString(R.string.widget_placeholder_no_service)
        val summary = prefs.getStringOrNull(WidgetKeys.SERVICE_SUMMARY) ?: noService
        val bike = prefs.getStringOrNull(WidgetKeys.BIKE_NAME) ?: placeholder
        val odo = prefs.getStringOrNull(WidgetKeys.MAINT_ODO) ?: placeholder
        val overdue = prefs.getBooleanOrFalse(WidgetKeys.OVERDUE)
        val hasData = prefs.getStringOrNull(WidgetKeys.SERVICE_SUMMARY) != null
        val flagText = when {
            !hasData -> ""
            overdue -> context.getString(R.string.widget_maintenance_overdue_flag)
            else -> context.getString(R.string.widget_maintenance_due_flag)
        }
        val accent = if (overdue && hasData) theme.danger else theme.primary

        fun RemoteViews.applyFlagChip() {
            setTextViewText(R.id.widget_maintenance_flag, flagText)
            when {
                overdue && hasData -> {
                    setViewVisibility(R.id.widget_maintenance_flag_bg, View.VISIBLE)
                    setInt(R.id.widget_maintenance_flag_bg, "setColorFilter", theme.danger)
                    setTextColor(R.id.widget_maintenance_flag, Color.WHITE)
                }
                hasData -> {
                    setViewVisibility(R.id.widget_maintenance_flag_bg, View.VISIBLE)
                    setInt(R.id.widget_maintenance_flag_bg, "setColorFilter", theme.primary)
                    setTextColor(R.id.widget_maintenance_flag, theme.onPrimary)
                }
                else -> setViewVisibility(R.id.widget_maintenance_flag_bg, View.GONE)
            }
        }

        return when (size) {
            WidgetSize.STRIP_2X1, WidgetSize.STRIP_4X1 ->
                RemoteViews(context.packageName, R.layout.widget_maintenance).apply {
                    applyPanelTheme(theme)
                    setTextColor(R.id.widget_maintenance_summary, theme.textPrimary)
                    setTextColor(R.id.widget_maintenance_bike, theme.textMuted)
                    setInt(R.id.widget_maintenance_accent, "setBackgroundColor", accent)
                    setTextViewText(R.id.widget_maintenance_summary, summary)
                    setTextViewText(R.id.widget_maintenance_bike, bike)
                    applyFlagChip()
                    setOnClickPendingIntent(
                        R.id.widget_maintenance_root,
                        launchIntent(context, MAINTENANCE_URI)
                    )
                }

            WidgetSize.SMALL_2X2 ->
                RemoteViews(context.packageName, R.layout.widget_maintenance_small).apply {
                    applyPanelTheme(theme)
                    setTextColor(R.id.widget_maintenance_summary, theme.textPrimary)
                    setTextColor(R.id.widget_maintenance_bike, theme.textMuted)
                    setTextColor(R.id.widget_maintenance_odo, theme.textTertiary)
                    setInt(R.id.widget_maintenance_accent, "setBackgroundColor", accent)
                    setTextViewText(R.id.widget_maintenance_summary, summary)
                    setTextViewText(R.id.widget_maintenance_bike, bike)
                    setTextViewText(R.id.widget_maintenance_odo, odo)
                    applyFlagChip()
                    setOnClickPendingIntent(
                        R.id.widget_maintenance_root,
                        launchIntent(context, MAINTENANCE_URI)
                    )
                }

            WidgetSize.MEDIUM_4X2, WidgetSize.LARGE_4X4 ->
                RemoteViews(context.packageName, R.layout.widget_maintenance_large).apply {
                    applyPanelTheme(theme)
                    setTextColor(R.id.widget_maintenance_bike, theme.textPrimary)
                    setTextColor(R.id.widget_maintenance_odo, theme.textTertiary)
                    setTextColor(R.id.widget_maintenance_summary, accent)
                    setInt(R.id.widget_maintenance_accent, "setBackgroundColor", accent)
                    setTextViewText(R.id.widget_maintenance_bike, bike)
                    setTextViewText(R.id.widget_maintenance_odo, odo)
                    setTextViewText(R.id.widget_maintenance_summary, summary)
                    applyFlagChip()

                    val rows = listOf(
                        Triple(WidgetKeys.MAINT_ITEM_1_LABEL, WidgetKeys.MAINT_ITEM_1_DUE, WidgetKeys.MAINT_ITEM_1_OVERDUE) to
                            Triple(R.id.widget_maint_row_1, R.id.widget_maint_label_1, Pair(R.id.widget_maint_due_1, R.id.widget_maint_dot_1)),
                        Triple(WidgetKeys.MAINT_ITEM_2_LABEL, WidgetKeys.MAINT_ITEM_2_DUE, WidgetKeys.MAINT_ITEM_2_OVERDUE) to
                            Triple(R.id.widget_maint_row_2, R.id.widget_maint_label_2, Pair(R.id.widget_maint_due_2, R.id.widget_maint_dot_2)),
                        Triple(WidgetKeys.MAINT_ITEM_3_LABEL, WidgetKeys.MAINT_ITEM_3_DUE, WidgetKeys.MAINT_ITEM_3_OVERDUE) to
                            Triple(R.id.widget_maint_row_3, R.id.widget_maint_label_3, Pair(R.id.widget_maint_due_3, R.id.widget_maint_dot_3)),
                        Triple(WidgetKeys.MAINT_ITEM_4_LABEL, WidgetKeys.MAINT_ITEM_4_DUE, WidgetKeys.MAINT_ITEM_4_OVERDUE) to
                            Triple(R.id.widget_maint_row_4, R.id.widget_maint_label_4, Pair(R.id.widget_maint_due_4, R.id.widget_maint_dot_4)),
                    )
                    val maxRows = if (size == WidgetSize.MEDIUM_4X2) 2 else 4
                    rows.forEachIndexed { index, (keys, ids) ->
                        val label = prefs.getStringOrNull(keys.first)
                        val due = prefs.getStringOrNull(keys.second) ?: ""
                        val itemOver = prefs.getBooleanOrFalse(keys.third)
                        val (rowId, labelId, dueAndDot) = ids
                        val (dueId, dotId) = dueAndDot
                        if (index < maxRows && !label.isNullOrEmpty()) {
                            setViewVisibility(rowId, View.VISIBLE)
                            setTextViewText(labelId, label)
                            setTextViewText(dueId, due)
                            setTextColor(labelId, theme.textPrimary)
                            setTextColor(dueId, if (itemOver) theme.danger else theme.textMuted)
                            setInt(dotId, "setColorFilter", if (itemOver) theme.danger else theme.primary)
                        } else {
                            setViewVisibility(rowId, View.GONE)
                        }
                    }
                    setOnClickPendingIntent(
                        R.id.widget_maintenance_root,
                        launchIntent(context, MAINTENANCE_URI)
                    )
                }
        }
    }

    fun buildApexHunter(
        context: Context,
        prefs: SharedPreferences,
        theme: WidgetTheme,
        size: WidgetSize,
    ): RemoteViews {
        val placeholder = context.getString(R.string.widget_placeholder_value)
        val noData = context.getString(R.string.widget_placeholder_no_data)
        val leanLeft = prefs.getStringOrNull(WidgetKeys.MAX_LEAN_LEFT) ?: placeholder
        val leanRight = prefs.getStringOrNull(WidgetKeys.MAX_LEAN_RIGHT) ?: placeholder
        val rating = prefs.getStringOrNull(WidgetKeys.LEAN_RATING) ?: noData
        val symmetry = prefs.getStringOrNull(WidgetKeys.LEAN_SYMMETRY) ?: placeholder
        val latG = prefs.getStringOrNull(WidgetKeys.PEAK_LATERAL_G) ?: placeholder
        val topSpeed = prefs.getStringOrNull(WidgetKeys.TOP_SPEED) ?: placeholder
        val score = prefs.getStringOrNull(WidgetKeys.AVG_SCORE) ?: placeholder

        return when (size) {
            WidgetSize.STRIP_2X1, WidgetSize.SMALL_2X2 ->
                RemoteViews(context.packageName, R.layout.widget_apex_hunter_small).apply {
                    applyPanelTheme(theme)
                    setInt(R.id.widget_accent_bar, "setBackgroundColor", theme.primary)
                    setTextColor(R.id.widget_label_1, theme.textTertiary)
                    setTextColor(R.id.widget_label_2, theme.textTertiary)
                    setTextColor(R.id.widget_apex_rating, theme.primary)
                    setTextColor(R.id.widget_apex_left_value, theme.primary)
                    setTextColor(R.id.widget_apex_right_value, theme.textPrimary)
                    setTextColor(R.id.widget_apex_symmetry, theme.textMuted)
                    setTextViewText(R.id.widget_apex_left_value, leanLeft)
                    setTextViewText(R.id.widget_apex_right_value, leanRight)
                    setTextViewText(R.id.widget_apex_rating, rating)
                    setTextViewText(R.id.widget_apex_symmetry, context.getString(R.string.widget_apex_symmetry_short, symmetry))
                    setOnClickPendingIntent(
                        R.id.widget_apex_hunter_root,
                        launchIntent(context, APEX_HUNTER_URI)
                    )
                }

            WidgetSize.STRIP_4X1, WidgetSize.MEDIUM_4X2 ->
                RemoteViews(context.packageName, R.layout.widget_apex_hunter).apply {
                    applyPanelTheme(theme)
                    setInt(R.id.widget_accent_bar, "setBackgroundColor", theme.primary)
                    setTextColor(R.id.widget_label_1, theme.textTertiary)
                    setTextColor(R.id.widget_label_2, theme.textTertiary)
                    setTextColor(R.id.widget_apex_rating, theme.primary)
                    setTextColor(R.id.widget_apex_left_value, theme.primary)
                    setTextColor(R.id.widget_apex_right_value, theme.textPrimary)
                    setTextColor(R.id.widget_apex_symmetry, theme.textMuted)
                    setTextViewText(R.id.widget_apex_left_value, leanLeft)
                    setTextViewText(R.id.widget_apex_right_value, leanRight)
                    setTextViewText(R.id.widget_apex_rating, rating)
                    setTextViewText(R.id.widget_apex_symmetry, symmetry)
                    setOnClickPendingIntent(
                        R.id.widget_apex_hunter_root,
                        launchIntent(context, APEX_HUNTER_URI)
                    )
                }

            WidgetSize.LARGE_4X4 ->
                RemoteViews(context.packageName, R.layout.widget_apex_hunter_large).apply {
                    applyPanelTheme(theme)
                    setInt(R.id.widget_accent_bar, "setBackgroundColor", theme.primary)
                    listOf(
                        R.id.widget_label_1, R.id.widget_label_2,
                        R.id.widget_label_3, R.id.widget_label_4, R.id.widget_label_5
                    ).forEach { setTextColor(it, theme.textTertiary) }
                    setTextColor(R.id.widget_apex_rating, theme.primary)
                    setTextColor(R.id.widget_apex_left_value, theme.primary)
                    setTextColor(R.id.widget_apex_right_value, theme.textPrimary)
                    setTextColor(R.id.widget_apex_symmetry, theme.textPrimary)
                    setTextColor(R.id.widget_apex_lat_g, theme.textPrimary)
                    setTextColor(R.id.widget_apex_top_speed, theme.textPrimary)
                    setTextColor(R.id.widget_apex_score, theme.textMuted)
                    setTextViewText(R.id.widget_apex_rating, rating)
                    setTextViewText(R.id.widget_apex_left_value, leanLeft)
                    setTextViewText(R.id.widget_apex_right_value, leanRight)
                    setTextViewText(R.id.widget_apex_symmetry, symmetry)
                    setTextViewText(R.id.widget_apex_lat_g, latG)
                    setTextViewText(R.id.widget_apex_top_speed, topSpeed)
                    setTextViewText(R.id.widget_apex_score, context.getString(R.string.widget_apex_riding_score, score))
                    setOnClickPendingIntent(
                        R.id.widget_apex_hunter_root,
                        launchIntent(context, APEX_HUNTER_URI)
                    )
                }
        }
    }

    fun buildAutoTracking(
        context: Context,
        prefs: SharedPreferences,
        theme: WidgetTheme,
        size: WidgetSize,
    ): RemoteViews {
        val placeholder = context.getString(R.string.widget_placeholder_value)
        val weekly = prefs.getStringOrNull(WidgetKeys.WEEKLY_KM) ?: placeholder
        return when (size) {
            WidgetSize.STRIP_2X1, WidgetSize.STRIP_4X1 ->
                RemoteViews(context.packageName, R.layout.widget_auto_tracking).apply {
                    applyPanelTheme(theme)
                    applyCtaTheme(theme)
                    setOnClickPendingIntent(
                        R.id.widget_auto_tracking_root,
                        launchIntent(context, AUTO_TRACKING_URI)
                    )
                }

            else ->
                RemoteViews(context.packageName, R.layout.widget_auto_tracking_small).apply {
                    applyPanelTheme(theme)
                    applyCtaTheme(theme)
                    setTextColor(R.id.widget_label_1, theme.textTertiary)
                    setTextColor(R.id.widget_auto_weekly_value, theme.primary)
                    setTextViewText(R.id.widget_auto_weekly_value, weekly)
                    setOnClickPendingIntent(
                        R.id.widget_auto_tracking_root,
                        launchIntent(context, AUTO_TRACKING_URI)
                    )
                }
        }
    }
}
