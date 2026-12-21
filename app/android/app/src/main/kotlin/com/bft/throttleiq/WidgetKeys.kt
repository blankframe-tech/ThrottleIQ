package com.bft.throttleiq

/**
 * The Dart <-> native contract for home-screen widget data.
 *
 * These strings must stay identical to the `kWidgetKey*` constants in
 * `lib/core/services/home_widget_service.dart` and to the keys read by the iOS
 * WidgetKit bundle in `ios/ThrottleIQWidget/ThrottleIQWidget.swift`. A typo
 * here does not fail the build — it silently renders the placeholder forever,
 * so change all three sides together.
 */
object WidgetKeys {
    // Ride stats
    const val WEEKLY_KM = "ti_weekly_km"
    const val WEEKLY_KM_RAW = "ti_weekly_km_raw"
    const val TOTAL_KM = "ti_total_km"
    const val TOTAL_KM_RAW = "ti_total_km_raw"
    const val RIDE_COUNT = "ti_ride_count"
    const val RIDE_COUNT_RAW = "ti_ride_count_raw"

    // Extended analytics & launcher
    const val MONTHLY_KM = "ti_monthly_km"
    const val AVG_SPEED = "ti_avg_speed"
    const val TOP_SPEED = "ti_top_speed"
    const val TOTAL_DURATION = "ti_total_duration"
    const val AVG_SCORE = "ti_avg_score"
    const val STREAK_DAYS = "ti_streak_days"
    const val STREAK_DAYS_RAW = "ti_streak_days_raw"
    const val PEAK_LATERAL_G = "ti_peak_lateral_g"
    const val DAY_LABELS = "ti_day_labels"
    const val DAY_RATIOS = "ti_day_ratios"
    const val DAY_KMS = "ti_day_kms"
    const val ANALYTICS_HAS_DATA = "ti_analytics_has_data"
    const val ACTIVE_BIKE_NAME = "ti_active_bike_name"
    const val ACTIVE_BIKE_ODO = "ti_active_bike_odo"
    const val LAST_RIDE_SUMMARY = "ti_last_ride_summary"
    const val LAST_RIDE_DISTANCE = "ti_last_ride_distance"

    // Fuel log
    const val FUEL_AVG_KML = "ti_fuel_avg_kml"
    const val FUEL_LAST_KML = "ti_fuel_last_kml"
    const val FUEL_MONTH_SPEND = "ti_fuel_month_spend"
    const val FUEL_MONTH_LITERS = "ti_fuel_month_liters"
    const val FUEL_COST_PER_KM = "ti_fuel_cost_per_km"
    const val FUEL_LAST_FILL = "ti_fuel_last_fill"
    const val FUEL_FILL_COUNT = "ti_fuel_fill_count"
    const val FUEL_RECENT_1 = "ti_fuel_recent_1"
    const val FUEL_RECENT_2 = "ti_fuel_recent_2"
    const val FUEL_RECENT_3 = "ti_fuel_recent_3"
    const val FUEL_HAS_DATA = "ti_fuel_has_data"

    // Maintenance
    const val BIKE_NAME = "ti_bike_name"
    const val SERVICE_LABEL = "ti_service_label"
    const val SERVICE_SUMMARY = "ti_service_summary"
    const val KM_UNTIL_DUE = "ti_km_until_due"
    const val KM_UNTIL_DUE_RAW = "ti_km_until_due_raw"
    const val OVERDUE = "ti_overdue"
    const val MAINT_ODO = "ti_maint_odo"
    const val MAINT_ITEM_1_LABEL = "ti_maint_item_1_label"
    const val MAINT_ITEM_1_DUE = "ti_maint_item_1_due"
    const val MAINT_ITEM_1_OVERDUE = "ti_maint_item_1_overdue"
    const val MAINT_ITEM_2_LABEL = "ti_maint_item_2_label"
    const val MAINT_ITEM_2_DUE = "ti_maint_item_2_due"
    const val MAINT_ITEM_2_OVERDUE = "ti_maint_item_2_overdue"
    const val MAINT_ITEM_3_LABEL = "ti_maint_item_3_label"
    const val MAINT_ITEM_3_DUE = "ti_maint_item_3_due"
    const val MAINT_ITEM_3_OVERDUE = "ti_maint_item_3_overdue"
    const val MAINT_ITEM_4_LABEL = "ti_maint_item_4_label"
    const val MAINT_ITEM_4_DUE = "ti_maint_item_4_due"
    const val MAINT_ITEM_4_OVERDUE = "ti_maint_item_4_overdue"

    // Apex Hunter (Lean Angle)
    const val MAX_LEAN_LEFT = "ti_max_lean_left"
    const val MAX_LEAN_LEFT_RAW = "ti_max_lean_left_raw"
    const val MAX_LEAN_RIGHT = "ti_max_lean_right"
    const val MAX_LEAN_RIGHT_RAW = "ti_max_lean_right_raw"
    const val LEAN_RATING = "ti_lean_rating"
    const val LEAN_SYMMETRY = "ti_lean_symmetry"
    const val APEX_UPDATED_AT = "ti_apex_updated_at"

    // Theme — `#AARRGGBB` strings from `widgetThemeData` in Dart.
    const val THEME_BACKGROUND = "ti_theme_background"
    const val THEME_SURFACE = "ti_theme_surface"
    const val THEME_BORDER = "ti_theme_border"
    const val THEME_INK = "ti_theme_ink"
    const val THEME_PRIMARY = "ti_theme_primary"
    const val THEME_ON_PRIMARY = "ti_theme_on_primary"
    const val THEME_ACCENT = "ti_theme_accent"
    const val THEME_TEXT_PRIMARY = "ti_theme_text_primary"
    const val THEME_TEXT_MUTED = "ti_theme_text_muted"
    const val THEME_TEXT_TERTIARY = "ti_theme_text_tertiary"
    const val THEME_DANGER = "ti_theme_danger"
    const val THEME_IS_DARK = "ti_theme_is_dark"
}

const val START_RIDE_URI = "throttleiq://startride"
const val AUTO_TRACKING_URI = "throttleiq://autotracking"
const val APEX_HUNTER_URI = "throttleiq://apexhunter"
const val FUEL_LOG_URI = "throttleiq://fuellog"
const val FUEL_HISTORY_URI = "throttleiq://fuel"
const val STATS_URI = "throttleiq://stats"
const val ANALYTICS_URI = "throttleiq://analytics"
const val MAINTENANCE_URI = "throttleiq://maintenance"
