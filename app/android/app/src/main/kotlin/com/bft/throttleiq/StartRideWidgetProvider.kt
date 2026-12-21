package com.bft.throttleiq

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.os.Bundle
import es.antonborri.home_widget.HomeWidgetProvider

class StartRideWidgetProvider : HomeWidgetProvider() {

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
                WidgetSize.STRIP_2X1,
                WidgetSize.SMALL_2X2,
                WidgetSize.MEDIUM_4X2,
                WidgetSize.LARGE_4X4,
            ),
            defaultSize = WidgetSize.STRIP_2X1,
        ) { size -> WidgetBuilders.buildStartRide(context, widgetData, theme, size) }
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
