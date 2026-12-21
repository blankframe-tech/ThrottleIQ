package com.bft.throttleiq

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.os.Bundle
import es.antonborri.home_widget.HomeWidgetProvider

class RideStatsWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val theme = WidgetTheme.from(context, widgetData)
        updateResponsiveWidgets(
            context = context,
            appWidgetManager = appWidgetManager,
            appWidgetIds = appWidgetIds,
            sizes = listOf(
                WidgetSize.SMALL_2X2,
                WidgetSize.STRIP_4X1,
                WidgetSize.MEDIUM_4X2,
                WidgetSize.LARGE_4X4,
            ),
            defaultSize = WidgetSize.MEDIUM_4X2,
        ) { size ->
            WidgetBuilders.buildRideStatsOrAnalytics(
                context,
                widgetData,
                theme,
                size,
                analyticsDestination = false
            )
        }
    }

    override fun onAppWidgetOptionsChanged(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
        newOptions: Bundle
    ) {
        super.onAppWidgetOptionsChanged(context, appWidgetManager, appWidgetId, newOptions)
        onUpdate(context, appWidgetManager, intArrayOf(appWidgetId))
    }
}

/**
 * `getString` with a null default, kept separate because a value written as
 * something other than a String (an older build, a partially-migrated key)
 * would otherwise throw ClassCastException inside onUpdate and leave the
 * widget stuck showing "Problem loading widget".
 */
internal fun SharedPreferences.getStringOrNull(key: String): String? = try {
    getString(key, null)?.takeIf { it.isNotBlank() }
} catch (e: ClassCastException) {
    null
}
