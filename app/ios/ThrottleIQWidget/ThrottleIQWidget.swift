//
//  ThrottleIQWidget.swift
//  ThrottleIQWidget
//
//  Home-screen widgets for ThrottleIQ across Small, Medium, Large, and Lock
//  Screen families: Start Ride, Ride Cockpit, Fuel Log, Ride Stats, Analytics
//  Dashboard, Maintenance, Apex Hunter, and Auto-Tracking.
//
//  Data contract
//  -------------
//  Nothing here computes or formats numbers. The Flutter side
//  (lib/core/services/home_widget_service.dart) writes pre-rendered strings
//  into the shared App Group UserDefaults, and this file reads them by key.
//  The key strings below MUST stay identical to `kWidgetKey*` in Dart and to
//  `WidgetKeys.kt` on Android.
//

import SwiftUI
import WidgetKit

// MARK: - Shared storage

enum ThrottleIQWidgetStore {
    static let appGroupId = "group.com.bft.throttleiq"

    static var defaults: UserDefaults? {
        UserDefaults(suiteName: appGroupId)
    }

    static func string(_ key: String) -> String? {
        guard let value = defaults?.string(forKey: key), !value.isEmpty else {
            return nil
        }
        return value
    }

    static func bool(_ key: String) -> Bool {
        defaults?.bool(forKey: key) ?? false
    }
}

enum WidgetKeys {
    // Ride stats
    static let weeklyKm = "ti_weekly_km"
    static let weeklyKmRaw = "ti_weekly_km_raw"
    static let totalKm = "ti_total_km"
    static let totalKmRaw = "ti_total_km_raw"
    static let rideCount = "ti_ride_count"
    static let rideCountRaw = "ti_ride_count_raw"

    // Extended analytics & launcher
    static let monthlyKm = "ti_monthly_km"
    static let avgSpeed = "ti_avg_speed"
    static let topSpeed = "ti_top_speed"
    static let totalDuration = "ti_total_duration"
    static let avgScore = "ti_avg_score"
    static let streakDays = "ti_streak_days"
    static let streakDaysRaw = "ti_streak_days_raw"
    static let peakLateralG = "ti_peak_lateral_g"
    static let dayLabels = "ti_day_labels"
    static let dayRatios = "ti_day_ratios"
    static let dayKms = "ti_day_kms"
    static let analyticsHasData = "ti_analytics_has_data"
    static let activeBikeName = "ti_active_bike_name"
    static let activeBikeOdo = "ti_active_bike_odo"
    static let lastRideSummary = "ti_last_ride_summary"
    static let lastRideDistance = "ti_last_ride_distance"

    // Fuel log
    static let fuelAvgKml = "ti_fuel_avg_kml"
    static let fuelLastKml = "ti_fuel_last_kml"
    static let fuelMonthSpend = "ti_fuel_month_spend"
    static let fuelMonthLiters = "ti_fuel_month_liters"
    static let fuelCostPerKm = "ti_fuel_cost_per_km"
    static let fuelLastFill = "ti_fuel_last_fill"
    static let fuelFillCount = "ti_fuel_fill_count"
    static let fuelRecent1 = "ti_fuel_recent_1"
    static let fuelRecent2 = "ti_fuel_recent_2"
    static let fuelRecent3 = "ti_fuel_recent_3"
    static let fuelHasData = "ti_fuel_has_data"

    // Maintenance
    static let bikeName = "ti_bike_name"
    static let serviceLabel = "ti_service_label"
    static let serviceSummary = "ti_service_summary"
    static let kmUntilDue = "ti_km_until_due"
    static let kmUntilDueRaw = "ti_km_until_due_raw"
    static let overdue = "ti_overdue"
    static let maintOdo = "ti_maint_odo"
    static let maintItem1Label = "ti_maint_item_1_label"
    static let maintItem1Due = "ti_maint_item_1_due"
    static let maintItem1Overdue = "ti_maint_item_1_overdue"
    static let maintItem2Label = "ti_maint_item_2_label"
    static let maintItem2Due = "ti_maint_item_2_due"
    static let maintItem2Overdue = "ti_maint_item_2_overdue"
    static let maintItem3Label = "ti_maint_item_3_label"
    static let maintItem3Due = "ti_maint_item_3_due"
    static let maintItem3Overdue = "ti_maint_item_3_overdue"
    static let maintItem4Label = "ti_maint_item_4_label"
    static let maintItem4Due = "ti_maint_item_4_due"
    static let maintItem4Overdue = "ti_maint_item_4_overdue"

    // Apex Hunter (Lean Angle)
    static let maxLeanLeft = "ti_max_lean_left"
    static let maxLeanLeftRaw = "ti_max_lean_left_raw"
    static let maxLeanRight = "ti_max_lean_right"
    static let maxLeanRightRaw = "ti_max_lean_right_raw"
    static let leanRating = "ti_lean_rating"
    static let leanSymmetry = "ti_lean_symmetry"
    static let apexUpdatedAt = "ti_apex_updated_at"

    // Theme
    static let themeBackground = "ti_theme_background"
    static let themeSurface = "ti_theme_surface"
    static let themeBorder = "ti_theme_border"
    static let themeInk = "ti_theme_ink"
    static let themePrimary = "ti_theme_primary"
    static let themeOnPrimary = "ti_theme_on_primary"
    static let themeAccent = "ti_theme_accent"
    static let themeTextPrimary = "ti_theme_text_primary"
    static let themeTextMuted = "ti_theme_text_muted"
    static let themeTextTertiary = "ti_theme_text_tertiary"
    static let themeDanger = "ti_theme_danger"
    static let themeIsDark = "ti_theme_is_dark"
}

// home_widget only reports a tap to Dart when the URL carries `homeWidget`.
enum WidgetLinks {
    static let startRide = URL(string: "throttleiq://startride?homeWidget")!
    static let autoTracking = URL(string: "throttleiq://autotracking?homeWidget")!
    static let fuelLog = URL(string: "throttleiq://fuellog?homeWidget")!
    static let fuelHistory = URL(string: "throttleiq://fuel?homeWidget")!
    static let stats = URL(string: "throttleiq://stats?homeWidget")!
    static let analytics = URL(string: "throttleiq://analytics?homeWidget")!
    static let maintenance = URL(string: "throttleiq://maintenance?homeWidget")!
    static let apexHunter = URL(string: "throttleiq://apexhunter?homeWidget")!
}

enum Placeholder {
    static let value = "—"
    static let noData = "No data yet"
    static let noService = "No service data yet"
    static let noFuel = "No fills yet"
}

// MARK: - Theme tokens

enum WidgetPalette {
    static var background: Color { themed(WidgetKeys.themeBackground, 0xFF0D0D0D) }
    static var surface: Color { themed(WidgetKeys.themeSurface, 0xFF161616) }
    static var border: Color { themed(WidgetKeys.themeBorder, 0xFF393939) }
    static var primary: Color { themed(WidgetKeys.themePrimary, 0xFFC8FF3D) }
    static var onPrimary: Color { themed(WidgetKeys.themeOnPrimary, 0xFF0D0D0D) }
    static var accent: Color { themed(WidgetKeys.themeAccent, 0xFFD633FF) }
    static var textPrimary: Color { themed(WidgetKeys.themeTextPrimary, 0xFFF4F4F4) }
    static var textSecondary: Color { themed(WidgetKeys.themeTextMuted, 0xFF8A8A8A) }
    static var textTertiary: Color { themed(WidgetKeys.themeTextTertiary, 0xFF6F6F6F) }
    static var danger: Color { themed(WidgetKeys.themeDanger, 0xFFFA4D56) }

    static var isDark: Bool {
        guard let defaults = ThrottleIQWidgetStore.defaults,
              defaults.object(forKey: WidgetKeys.themeIsDark) != nil else {
            return true
        }
        return defaults.bool(forKey: WidgetKeys.themeIsDark)
    }

    static let cornerRadius: CGFloat = 3

    private static func themed(_ key: String, _ fallback: UInt32) -> Color {
        color(argb: ThrottleIQWidgetStore.string(key).flatMap(parseHex) ?? fallback)
    }

    static func parseHex(_ hex: String) -> UInt32? {
        var digits = hex.trimmingCharacters(in: .whitespaces)
        if digits.hasPrefix("#") { digits.removeFirst() }
        guard let value = UInt32(digits, radix: 16) else { return nil }
        switch digits.count {
        case 8: return value
        case 6: return 0xFF000000 | value
        default: return nil
        }
    }

    private static func color(argb: UInt32) -> Color {
        Color(
            .sRGB,
            red: Double((argb >> 16) & 0xFF) / 255,
            green: Double((argb >> 8) & 0xFF) / 255,
            blue: Double(argb & 0xFF) / 255,
            opacity: Double((argb >> 24) & 0xFF) / 255
        )
    }
}

// MARK: - Shared UI primitives

private struct SectionLabel: View {
    let text: String
    var color: Color = WidgetPalette.textSecondary

    var body: some View {
        Text(text)
            .font(.system(size: 9, weight: .medium, design: .monospaced))
            .kerning(1.5)
            .foregroundColor(color)
            .lineLimit(1)
    }
}

private struct MetricCell: View {
    let label: String
    let value: String
    var valueColor: Color = WidgetPalette.textPrimary
    var valueSize: CGFloat = 17

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label)
                .font(.system(size: 8, weight: .medium, design: .monospaced))
                .kerning(1.0)
                .foregroundColor(WidgetPalette.textTertiary)
                .lineLimit(1)
            Text(value)
                .font(.system(size: valueSize, weight: .bold, design: .monospaced))
                .foregroundColor(valueColor)
                .minimumScaleFactor(0.65)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct StatColumn: View {
    let label: String
    let value: String
    let valueColor: Color

    var body: some View {
        MetricCell(label: label, value: value, valueColor: valueColor, valueSize: 20)
    }
}

private struct PrimaryCtaButton: View {
    let title: String
    var height: CGFloat = 34

    var body: some View {
        Text(title)
            .font(.system(size: 12, weight: .bold, design: .monospaced))
            .kerning(0.8)
            .foregroundColor(WidgetPalette.onPrimary)
            .lineLimit(1)
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .background(WidgetPalette.primary)
            .cornerRadius(WidgetPalette.cornerRadius)
    }
}

private struct ThemedPanel<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background(WidgetPalette.background)
            .overlay(
                RoundedRectangle(cornerRadius: WidgetPalette.cornerRadius)
                    .stroke(WidgetPalette.border, lineWidth: 1)
            )
    }
}

private extension View {
    @ViewBuilder
    func themedContainerBackground() -> some View {
        if #available(iOS 17.0, *) {
            self.containerBackground(WidgetPalette.background, for: .widget)
        } else {
            self.background(WidgetPalette.background)
        }
    }
}

private struct SevenDayChartView: View {
    let labels: [String]
    let ratios: [Double]
    var barMaxHeight: CGFloat = 44

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            SectionLabel(text: "LAST 7 DAYS", color: WidgetPalette.textTertiary)
            HStack(alignment: .bottom, spacing: 6) {
                ForEach(0..<7, id: \.self) { index in
                    let ratio = index < ratios.count ? min(max(ratios[index], 0), 1) : 0
                    let label = index < labels.count ? labels[index] : ""
                    VStack(spacing: 3) {
                        Spacer(minLength: 0)
                        RoundedRectangle(cornerRadius: 2)
                            .fill(ratio > 0 ? WidgetPalette.primary : WidgetPalette.border)
                            .frame(
                                height: ratio > 0
                                    ? max(5, CGFloat(ratio) * barMaxHeight)
                                    : 3
                            )
                        Text(label)
                            .font(.system(size: 8, weight: index == 6 ? .bold : .medium, design: .monospaced))
                            .foregroundColor(index == 6 ? WidgetPalette.textPrimary : WidgetPalette.textTertiary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: barMaxHeight + 16)
                }
            }
        }
    }
}

// MARK: - Cockpit Snapshot (shared by Start Ride, Cockpit, Ride Stats & Analytics)

struct DashboardEntry: TimelineEntry {
    let date: Date
    let bikeName: String
    let bikeOdo: String
    let lastRide: String
    let weeklyKm: String
    let monthlyKm: String
    let totalKm: String
    let rideCount: String
    let avgSpeed: String
    let topSpeed: String
    let totalDuration: String
    let avgScore: String
    let streakDays: String
    let fuelAvgKml: String
    let serviceSummary: String
    let dayLabels: [String]
    let dayRatios: [Double]

    static let placeholder = DashboardEntry(
        date: Date(),
        bikeName: Placeholder.value,
        bikeOdo: Placeholder.value,
        lastRide: Placeholder.noData,
        weeklyKm: Placeholder.value,
        monthlyKm: Placeholder.value,
        totalKm: Placeholder.value,
        rideCount: Placeholder.noData,
        avgSpeed: Placeholder.value,
        topSpeed: Placeholder.value,
        totalDuration: Placeholder.value,
        avgScore: Placeholder.value,
        streakDays: "",
        fuelAvgKml: Placeholder.value,
        serviceSummary: Placeholder.noService,
        dayLabels: ["M", "T", "W", "T", "F", "S", "S"],
        dayRatios: Array(repeating: 0, count: 7)
    )

    static func current() -> DashboardEntry {
        let labels = (ThrottleIQWidgetStore.string(WidgetKeys.dayLabels) ?? "M,T,W,T,F,S,S")
            .split(separator: ",")
            .map(String.init)
        let ratios = (ThrottleIQWidgetStore.string(WidgetKeys.dayRatios) ?? "0,0,0,0,0,0,0")
            .split(separator: ",")
            .map { Double($0) ?? 0 }
        return DashboardEntry(
            date: Date(),
            bikeName: ThrottleIQWidgetStore.string(WidgetKeys.activeBikeName) ?? Placeholder.value,
            bikeOdo: ThrottleIQWidgetStore.string(WidgetKeys.activeBikeOdo) ?? Placeholder.value,
            lastRide: ThrottleIQWidgetStore.string(WidgetKeys.lastRideSummary) ?? Placeholder.noData,
            weeklyKm: ThrottleIQWidgetStore.string(WidgetKeys.weeklyKm) ?? Placeholder.value,
            monthlyKm: ThrottleIQWidgetStore.string(WidgetKeys.monthlyKm) ?? Placeholder.value,
            totalKm: ThrottleIQWidgetStore.string(WidgetKeys.totalKm) ?? Placeholder.value,
            rideCount: ThrottleIQWidgetStore.string(WidgetKeys.rideCount) ?? Placeholder.noData,
            avgSpeed: ThrottleIQWidgetStore.string(WidgetKeys.avgSpeed) ?? Placeholder.value,
            topSpeed: ThrottleIQWidgetStore.string(WidgetKeys.topSpeed) ?? Placeholder.value,
            totalDuration: ThrottleIQWidgetStore.string(WidgetKeys.totalDuration) ?? Placeholder.value,
            avgScore: ThrottleIQWidgetStore.string(WidgetKeys.avgScore) ?? Placeholder.value,
            streakDays: ThrottleIQWidgetStore.string(WidgetKeys.streakDays) ?? "",
            fuelAvgKml: ThrottleIQWidgetStore.string(WidgetKeys.fuelAvgKml) ?? Placeholder.value,
            serviceSummary: ThrottleIQWidgetStore.string(WidgetKeys.serviceSummary) ?? Placeholder.noService,
            dayLabels: labels,
            dayRatios: ratios
        )
    }
}

struct DashboardProvider: TimelineProvider {
    func placeholder(in context: Context) -> DashboardEntry { .placeholder }

    func getSnapshot(in context: Context, completion: @escaping (DashboardEntry) -> Void) {
        completion(context.isPreview ? .placeholder : .current())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<DashboardEntry>) -> Void) {
        let next = Calendar.current.date(byAdding: .minute, value: 30, to: Date()) ?? Date()
        completion(Timeline(entries: [.current()], policy: .after(next)))
    }
}

// MARK: - Start Ride & Ride Cockpit

struct StartRideWidgetView: View {
    @Environment(\.widgetFamily) var family
    var entry: DashboardEntry

    var body: some View {
        if #available(iOS 16.0, *), family == .accessoryRectangular {
            VStack(alignment: .leading, spacing: 2) {
                Text("THROTTLEIQ")
                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                Text("START RIDE")
                    .font(.system(size: 13, weight: .bold, design: .monospaced))
                Text(entry.bikeName)
                    .font(.system(size: 9, design: .monospaced))
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
            .widgetURL(WidgetLinks.startRide)
        } else {
            switch family {
            case .systemMedium:
                mediumView
            case .systemLarge:
                CockpitLargeView(entry: entry)
            default:
                smallView
            }
        }
    }

    private var smallView: some View {
        ThemedPanel {
            VStack(alignment: .leading, spacing: 6) {
                SectionLabel(text: "THROTTLEIQ")
                Text(entry.bikeName)
                    .font(.system(size: 13, weight: .bold, design: .monospaced))
                    .foregroundColor(WidgetPalette.textPrimary)
                    .lineLimit(1)
                Text(entry.lastRide)
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundColor(WidgetPalette.textTertiary)
                    .lineLimit(2)
                Spacer(minLength: 0)
                PrimaryCtaButton(title: "START RIDE", height: 34)
            }
            .padding(10)
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.startRide)
    }

    private var mediumView: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                WidgetPalette.primary.frame(width: 3)
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 3) {
                        SectionLabel(text: "RIDE COCKPIT")
                        Text(entry.bikeName)
                            .font(.system(size: 15, weight: .bold, design: .monospaced))
                            .foregroundColor(WidgetPalette.textPrimary)
                            .lineLimit(1)
                        Text(entry.bikeOdo)
                            .font(.system(size: 12, weight: .bold, design: .monospaced))
                            .foregroundColor(WidgetPalette.primary)
                            .lineLimit(1)
                        Spacer(minLength: 0)
                        Text(entry.lastRide)
                            .font(.system(size: 10, design: .monospaced))
                            .foregroundColor(WidgetPalette.textTertiary)
                            .lineLimit(1)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    Link(destination: WidgetLinks.startRide) {
                        Text("START RIDE")
                            .font(.system(size: 13, weight: .bold, design: .monospaced))
                            .kerning(0.8)
                            .foregroundColor(WidgetPalette.onPrimary)
                            .frame(width: 112)
                            .frame(maxHeight: .infinity)
                            .background(WidgetPalette.primary)
                            .cornerRadius(WidgetPalette.cornerRadius)
                    }
                }
                .padding(12)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.stats)
    }
}

private struct CockpitLargeView: View {
    var entry: DashboardEntry

    var body: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                WidgetPalette.primary.frame(width: 3)
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        SectionLabel(text: "RIDE COCKPIT")
                        Spacer()
                        Text(entry.bikeOdo)
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .foregroundColor(WidgetPalette.primary)
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        Text(entry.bikeName)
                            .font(.system(size: 17, weight: .bold, design: .monospaced))
                            .foregroundColor(WidgetPalette.textPrimary)
                            .lineLimit(1)
                        Text(entry.lastRide)
                            .font(.system(size: 11, design: .monospaced))
                            .foregroundColor(WidgetPalette.textTertiary)
                            .lineLimit(1)
                    }

                    HStack(spacing: 8) {
                        VStack(alignment: .leading, spacing: 2) {
                            MetricCell(label: "THIS WEEK", value: entry.weeklyKm, valueColor: WidgetPalette.primary)
                        }
                        .padding(8)
                        .background(WidgetPalette.surface)
                        .cornerRadius(WidgetPalette.cornerRadius)

                        VStack(alignment: .leading, spacing: 2) {
                            MetricCell(
                                label: "STREAK",
                                value: entry.streakDays.isEmpty ? Placeholder.value : entry.streakDays
                            )
                        }
                        .padding(8)
                        .background(WidgetPalette.surface)
                        .cornerRadius(WidgetPalette.cornerRadius)
                    }

                    HStack(spacing: 8) {
                        MetricCell(label: "AVG ECONOMY", value: entry.fuelAvgKml, valueSize: 14)
                        MetricCell(label: "SCORE", value: entry.avgScore, valueColor: WidgetPalette.primary, valueSize: 14)
                    }

                    Text(entry.serviceSummary)
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundColor(WidgetPalette.textSecondary)
                        .lineLimit(1)

                    Spacer(minLength: 0)

                    HStack(spacing: 8) {
                        Link(destination: WidgetLinks.startRide) {
                            PrimaryCtaButton(title: "START RIDE", height: 38)
                        }
                        Link(destination: WidgetLinks.fuelLog) {
                            Text("LOG FUEL")
                                .font(.system(size: 11, weight: .bold, design: .monospaced))
                                .kerning(0.8)
                                .foregroundColor(WidgetPalette.textPrimary)
                                .frame(maxWidth: .infinity)
                                .frame(height: 38)
                                .overlay(
                                    RoundedRectangle(cornerRadius: WidgetPalette.cornerRadius)
                                        .stroke(WidgetPalette.border, lineWidth: 1)
                                )
                        }
                    }
                }
                .padding(12)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.stats)
    }
}

struct ThrottleIQStartRideWidget: Widget {
    let kind = "ThrottleIQStartRideWidget"

    private var families: [WidgetFamily] {
        if #available(iOS 16.0, *) {
            return [.systemSmall, .systemMedium, .systemLarge, .accessoryRectangular]
        }
        return [.systemSmall, .systemMedium, .systemLarge]
    }

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: DashboardProvider()) { entry in
            StartRideWidgetView(entry: entry)
        }
        .configurationDisplayName("Start Ride")
        .description("Launch a ride, or resize for bike info, last ride, and quick telemetry.")
        .supportedFamilies(families)
    }
}

struct ThrottleIQCockpitWidget: Widget {
    let kind = "ThrottleIQCockpitWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: DashboardProvider()) { entry in
            CockpitWidgetSwitchView(entry: entry)
        }
        .configurationDisplayName("Ride Cockpit")
        .description("All-in-one bike, telemetry, Start Ride, and Log Fuel hub.")
        .supportedFamilies([.systemMedium, .systemLarge])
    }
}

private struct CockpitWidgetSwitchView: View {
    @Environment(\.widgetFamily) var family
    var entry: DashboardEntry

    var body: some View {
        switch family {
        case .systemLarge:
            CockpitLargeView(entry: entry)
        default:
            CockpitMediumView(entry: entry)
        }
    }
}

private struct CockpitMediumView: View {
    var entry: DashboardEntry

    var body: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                WidgetPalette.primary.frame(width: 3)
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        SectionLabel(text: "RIDE COCKPIT")
                        Spacer()
                        Text(entry.bikeOdo)
                            .font(.system(size: 10, weight: .bold, design: .monospaced))
                            .foregroundColor(WidgetPalette.primary)
                    }

                    HStack(alignment: .center, spacing: 10) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(entry.bikeName)
                                .font(.system(size: 14, weight: .bold, design: .monospaced))
                                .foregroundColor(WidgetPalette.textPrimary)
                                .lineLimit(1)
                            Text("Week: \(entry.weeklyKm)")
                                .font(.system(size: 11, weight: .bold, design: .monospaced))
                                .foregroundColor(WidgetPalette.primary)
                                .lineLimit(1)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)

                        Link(destination: WidgetLinks.startRide) {
                            Text("START")
                                .font(.system(size: 11, weight: .bold, design: .monospaced))
                                .kerning(0.6)
                                .foregroundColor(WidgetPalette.onPrimary)
                                .frame(width: 68, height: 34)
                                .background(WidgetPalette.primary)
                                .cornerRadius(WidgetPalette.cornerRadius)
                        }
                        Link(destination: WidgetLinks.fuelLog) {
                            Text("FUEL")
                                .font(.system(size: 11, weight: .bold, design: .monospaced))
                                .kerning(0.6)
                                .foregroundColor(WidgetPalette.textPrimary)
                                .frame(width: 58, height: 34)
                                .overlay(
                                    RoundedRectangle(cornerRadius: WidgetPalette.cornerRadius)
                                        .stroke(WidgetPalette.border, lineWidth: 1)
                                )
                        }
                    }

                    Spacer(minLength: 0)

                    Text(entry.serviceSummary)
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundColor(WidgetPalette.textSecondary)
                        .lineLimit(1)
                }
                .padding(12)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.stats)
    }
}

// MARK: - Start Auto-Tracking

struct AutoTrackingWidgetView: View {
    @Environment(\.widgetFamily) var family
    var entry: DashboardEntry

    var body: some View {
        switch family {
        case .systemMedium:
            mediumView
        default:
            smallView
        }
    }

    private var smallView: some View {
        ThemedPanel {
            VStack(alignment: .leading, spacing: 8) {
                SectionLabel(text: "THROTTLEIQ")
                Text("AUTO-TRACK")
                    .font(.system(size: 13, weight: .bold, design: .monospaced))
                    .kerning(0.8)
                    .foregroundColor(WidgetPalette.onPrimary)
                    .lineLimit(1)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(WidgetPalette.primary)
                    .cornerRadius(WidgetPalette.cornerRadius)
            }
            .padding(10)
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.autoTracking)
    }

    private var mediumView: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                WidgetPalette.primary.frame(width: 3)
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 4) {
                        SectionLabel(text: "AUTO-TRACKING")
                        MetricCell(label: "THIS WEEK", value: entry.weeklyKm, valueColor: WidgetPalette.primary)
                        Spacer(minLength: 0)
                        Text(entry.rideCount)
                            .font(.system(size: 10, design: .monospaced))
                            .foregroundColor(WidgetPalette.textSecondary)
                            .lineLimit(1)
                    }
                    Link(destination: WidgetLinks.autoTracking) {
                        Text("AUTO-TRACK")
                            .font(.system(size: 12, weight: .bold, design: .monospaced))
                            .kerning(0.8)
                            .foregroundColor(WidgetPalette.onPrimary)
                            .frame(width: 112)
                            .frame(maxHeight: .infinity)
                            .background(WidgetPalette.primary)
                            .cornerRadius(WidgetPalette.cornerRadius)
                    }
                }
                .padding(12)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.autoTracking)
    }
}

struct ThrottleIQAutoTrackingWidget: Widget {
    let kind = "ThrottleIQAutoTrackingWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: DashboardProvider()) { entry in
            AutoTrackingWidgetView(entry: entry)
        }
        .configurationDisplayName("Start Auto-Tracking")
        .description("One tap to open ThrottleIQ's automatic ride detection setting.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

// MARK: - Log Fuel

struct FuelLogEntry: TimelineEntry {
    let date: Date
    let bikeName: String
    let avgKml: String
    let lastKml: String
    let monthSpend: String
    let monthLiters: String
    let costPerKm: String
    let lastFill: String
    let fillCount: String
    let recent: [String]
    let hasData: Bool

    static let placeholder = FuelLogEntry(
        date: Date(),
        bikeName: Placeholder.value,
        avgKml: Placeholder.value,
        lastKml: Placeholder.value,
        monthSpend: Placeholder.value,
        monthLiters: Placeholder.value,
        costPerKm: Placeholder.value,
        lastFill: Placeholder.noFuel,
        fillCount: "0 fill-ups",
        recent: [],
        hasData: false
    )

    static func current() -> FuelLogEntry {
        let recent = [
            ThrottleIQWidgetStore.string(WidgetKeys.fuelRecent1),
            ThrottleIQWidgetStore.string(WidgetKeys.fuelRecent2),
            ThrottleIQWidgetStore.string(WidgetKeys.fuelRecent3),
        ].compactMap { $0 }

        return FuelLogEntry(
            date: Date(),
            bikeName: ThrottleIQWidgetStore.string(WidgetKeys.activeBikeName) ?? Placeholder.value,
            avgKml: ThrottleIQWidgetStore.string(WidgetKeys.fuelAvgKml) ?? Placeholder.value,
            lastKml: ThrottleIQWidgetStore.string(WidgetKeys.fuelLastKml) ?? Placeholder.value,
            monthSpend: ThrottleIQWidgetStore.string(WidgetKeys.fuelMonthSpend) ?? Placeholder.value,
            monthLiters: ThrottleIQWidgetStore.string(WidgetKeys.fuelMonthLiters) ?? Placeholder.value,
            costPerKm: ThrottleIQWidgetStore.string(WidgetKeys.fuelCostPerKm) ?? Placeholder.value,
            lastFill: ThrottleIQWidgetStore.string(WidgetKeys.fuelLastFill) ?? Placeholder.noFuel,
            fillCount: ThrottleIQWidgetStore.string(WidgetKeys.fuelFillCount) ?? "0 fill-ups",
            recent: recent,
            hasData: ThrottleIQWidgetStore.bool(WidgetKeys.fuelHasData)
        )
    }
}

struct FuelLogProvider: TimelineProvider {
    func placeholder(in context: Context) -> FuelLogEntry { .placeholder }

    func getSnapshot(in context: Context, completion: @escaping (FuelLogEntry) -> Void) {
        completion(context.isPreview ? .placeholder : .current())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<FuelLogEntry>) -> Void) {
        let next = Calendar.current.date(byAdding: .minute, value: 30, to: Date()) ?? Date()
        completion(Timeline(entries: [.current()], policy: .after(next)))
    }
}

struct FuelLogWidgetView: View {
    @Environment(\.widgetFamily) var family
    var entry: FuelLogEntry

    var body: some View {
        if #available(iOS 16.0, *), family == .accessoryRectangular {
            VStack(alignment: .leading, spacing: 2) {
                Text("FUEL LOG")
                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                Text("AVG: \(entry.avgKml)")
                    .font(.system(size: 12, weight: .bold, design: .monospaced))
                Text("MONTH: \(entry.monthSpend)")
                    .font(.system(size: 9, design: .monospaced))
                    .foregroundColor(.secondary)
            }
            .widgetURL(WidgetLinks.fuelLog)
        } else {
            switch family {
            case .systemMedium:
                mediumView
            case .systemLarge:
                largeView
            default:
                smallView
            }
        }
    }

    private var smallView: some View {
        ThemedPanel {
            VStack(alignment: .leading, spacing: 4) {
                SectionLabel(text: "FUEL LOG")
                Text(entry.avgKml)
                    .font(.system(size: 20, weight: .bold, design: .monospaced))
                    .foregroundColor(WidgetPalette.primary)
                    .minimumScaleFactor(0.7)
                    .lineLimit(1)
                Text("Month: \(entry.monthSpend)")
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundColor(WidgetPalette.textSecondary)
                    .lineLimit(1)
                Spacer(minLength: 0)
                PrimaryCtaButton(title: "LOG FUEL", height: 32)
            }
            .padding(10)
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.fuelLog)
    }

    private var mediumView: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                WidgetPalette.primary.frame(width: 3)
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        SectionLabel(text: "FUEL LOG")
                        Spacer()
                        Text(entry.bikeName)
                            .font(.system(size: 10, design: .monospaced))
                            .foregroundColor(WidgetPalette.textTertiary)
                            .lineLimit(1)
                    }

                    HStack(alignment: .center, spacing: 10) {
                        MetricCell(
                            label: "AVG ECONOMY",
                            value: entry.avgKml,
                            valueColor: WidgetPalette.primary,
                            valueSize: 19
                        )
                        MetricCell(
                            label: "THIS MONTH",
                            value: entry.monthSpend,
                            valueColor: WidgetPalette.textPrimary,
                            valueSize: 19
                        )
                        Link(destination: WidgetLinks.fuelLog) {
                            Text("LOG FUEL")
                                .font(.system(size: 11, weight: .bold, design: .monospaced))
                                .kerning(0.6)
                                .foregroundColor(WidgetPalette.onPrimary)
                                .frame(width: 86, height: 38)
                                .background(WidgetPalette.primary)
                                .cornerRadius(WidgetPalette.cornerRadius)
                        }
                    }

                    Spacer(minLength: 0)

                    Text(entry.lastFill)
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundColor(WidgetPalette.textSecondary)
                        .lineLimit(1)
                }
                .padding(12)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.fuelHistory)
    }

    private var largeView: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                WidgetPalette.primary.frame(width: 3)
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        SectionLabel(text: "FUEL LOG")
                        Spacer()
                        Text(entry.bikeName)
                            .font(.system(size: 10, design: .monospaced))
                            .foregroundColor(WidgetPalette.textTertiary)
                            .lineLimit(1)
                    }

                    HStack(spacing: 10) {
                        MetricCell(label: "AVG ECONOMY", value: entry.avgKml, valueColor: WidgetPalette.primary, valueSize: 20)
                        MetricCell(label: "THIS MONTH", value: entry.monthSpend, valueSize: 20)
                    }

                    HStack(spacing: 10) {
                        MetricCell(label: "LAST FILL", value: entry.lastKml, valueSize: 15)
                        MetricCell(label: "COST / DIST", value: entry.costPerKm, valueColor: WidgetPalette.textSecondary, valueSize: 15)
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            SectionLabel(text: "RECENT FILLS", color: WidgetPalette.textTertiary)
                            Spacer()
                            Text(entry.fillCount)
                                .font(.system(size: 9, design: .monospaced))
                                .foregroundColor(WidgetPalette.textTertiary)
                        }
                        if entry.recent.isEmpty {
                            Text(Placeholder.noFuel)
                                .font(.system(size: 11, design: .monospaced))
                                .foregroundColor(WidgetPalette.textSecondary)
                        } else {
                            ForEach(Array(entry.recent.enumerated()), id: \.offset) { idx, line in
                                Text(line)
                                    .font(.system(size: 11, design: .monospaced))
                                    .foregroundColor(idx == 0 ? WidgetPalette.textPrimary : WidgetPalette.textSecondary)
                                    .lineLimit(1)
                            }
                        }
                    }

                    Spacer(minLength: 0)

                    Link(destination: WidgetLinks.fuelLog) {
                        PrimaryCtaButton(title: "LOG FUEL", height: 38)
                    }
                }
                .padding(12)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.fuelHistory)
    }
}

struct ThrottleIQFuelLogWidget: Widget {
    let kind = "ThrottleIQFuelLogWidget"

    private var families: [WidgetFamily] {
        if #available(iOS 16.0, *) {
            return [.systemSmall, .systemMedium, .systemLarge, .accessoryRectangular]
        }
        return [.systemSmall, .systemMedium, .systemLarge]
    }

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: FuelLogProvider()) { entry in
            FuelLogWidgetView(entry: entry)
        }
        .configurationDisplayName("Fuel Log")
        .description("Track km/L, monthly spend, recent fills, and log fuel in one tap.")
        .supportedFamilies(families)
    }
}

// MARK: - Ride Stats & Analytics Dashboard

struct RideStatsWidgetView: View {
    @Environment(\.widgetFamily) var family
    var entry: DashboardEntry

    var body: some View {
        if #available(iOS 16.0, *) {
            switch family {
            case .accessoryRectangular:
                VStack(alignment: .leading, spacing: 2) {
                    Text("WEEK: \(entry.weeklyKm)")
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                    Text("TOTAL: \(entry.totalKm)")
                        .font(.system(size: 10, design: .monospaced))
                    Text(entry.rideCount)
                        .font(.system(size: 9, design: .monospaced))
                        .foregroundColor(.secondary)
                }
                .widgetURL(WidgetLinks.stats)
            case .accessoryInline:
                Text("This week: \(entry.weeklyKm)")
                    .widgetURL(WidgetLinks.stats)
            case .systemSmall:
                smallView
            case .systemLarge:
                AnalyticsLargeView(entry: entry)
            default:
                mediumView
            }
        } else {
            switch family {
            case .systemSmall:
                smallView
            case .systemLarge:
                AnalyticsLargeView(entry: entry)
            default:
                mediumView
            }
        }
    }

    private var smallView: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                WidgetPalette.primary.frame(width: 3)
                VStack(alignment: .leading, spacing: 6) {
                    SectionLabel(text: "RIDE STATS")
                    MetricCell(label: "THIS WEEK", value: entry.weeklyKm, valueColor: WidgetPalette.primary, valueSize: 22)
                    Spacer(minLength: 0)
                    Text(entry.rideCount)
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundColor(WidgetPalette.textSecondary)
                        .lineLimit(1)
                    if !entry.streakDays.isEmpty {
                        Text(entry.streakDays)
                            .font(.system(size: 10, design: .monospaced))
                            .foregroundColor(WidgetPalette.textTertiary)
                            .lineLimit(1)
                    }
                }
                .padding(10)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.stats)
    }

    private var mediumView: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                WidgetPalette.primary.frame(width: 3)
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        SectionLabel(text: "RIDE STATS")
                        Spacer()
                        if !entry.streakDays.isEmpty {
                            Text(entry.streakDays)
                                .font(.system(size: 9, weight: .bold, design: .monospaced))
                                .foregroundColor(WidgetPalette.primary)
                        }
                    }

                    HStack(alignment: .top, spacing: 10) {
                        StatColumn(label: "THIS WEEK", value: entry.weeklyKm, valueColor: WidgetPalette.primary)
                        StatColumn(label: "ALL TIME", value: entry.totalKm, valueColor: WidgetPalette.textPrimary)
                    }

                    Spacer(minLength: 0)

                    Text(entry.rideCount)
                        .font(.system(size: 11, design: .monospaced))
                        .foregroundColor(WidgetPalette.textSecondary)
                        .lineLimit(1)
                }
                .padding(12)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.stats)
    }
}

private struct AnalyticsMediumView: View {
    var entry: DashboardEntry

    var body: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                WidgetPalette.primary.frame(width: 3)
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        SectionLabel(text: "ANALYTICS")
                        Spacer()
                        if !entry.streakDays.isEmpty {
                            Text(entry.streakDays)
                                .font(.system(size: 9, weight: .bold, design: .monospaced))
                                .foregroundColor(WidgetPalette.primary)
                        }
                    }

                    HStack(spacing: 10) {
                        MetricCell(label: "THIS WEEK", value: entry.weeklyKm, valueColor: WidgetPalette.primary, valueSize: 18)
                        MetricCell(label: "THIS MONTH", value: entry.monthlyKm, valueSize: 18)
                        MetricCell(label: "SCORE", value: entry.avgScore, valueColor: WidgetPalette.primary, valueSize: 18)
                    }

                    Spacer(minLength: 0)

                    HStack(spacing: 10) {
                        MetricCell(label: "AVG SPEED", value: entry.avgSpeed, valueSize: 13)
                        MetricCell(label: "TOP SPEED", value: entry.topSpeed, valueSize: 13)
                        MetricCell(label: "RIDE TIME", value: entry.totalDuration, valueSize: 13)
                    }
                }
                .padding(12)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.analytics)
    }
}

private struct AnalyticsLargeView: View {
    var entry: DashboardEntry

    var body: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                WidgetPalette.primary.frame(width: 3)
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        SectionLabel(text: "ANALYTICS")
                        Spacer()
                        if !entry.streakDays.isEmpty {
                            Text(entry.streakDays)
                                .font(.system(size: 9, weight: .bold, design: .monospaced))
                                .foregroundColor(WidgetPalette.primary)
                        }
                    }

                    HStack(spacing: 8) {
                        MetricCell(label: "THIS WEEK", value: entry.weeklyKm, valueColor: WidgetPalette.primary, valueSize: 17)
                        MetricCell(label: "THIS MONTH", value: entry.monthlyKm, valueSize: 17)
                        MetricCell(label: "ALL TIME", value: entry.totalKm, valueSize: 17)
                    }

                    HStack(spacing: 8) {
                        MetricCell(label: "AVG SPEED", value: entry.avgSpeed, valueSize: 13)
                        MetricCell(label: "TOP SPEED", value: entry.topSpeed, valueSize: 13)
                        MetricCell(label: "RIDE TIME", value: entry.totalDuration, valueSize: 13)
                    }

                    HStack(spacing: 8) {
                        MetricCell(label: "SCORE", value: entry.avgScore, valueColor: WidgetPalette.primary, valueSize: 13)
                        MetricCell(label: "ECONOMY", value: entry.fuelAvgKml, valueSize: 13)
                        MetricCell(label: "RIDES", value: entry.rideCount, valueColor: WidgetPalette.textSecondary, valueSize: 12)
                    }

                    Spacer(minLength: 0)

                    SevenDayChartView(labels: entry.dayLabels, ratios: entry.dayRatios)
                }
                .padding(12)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.analytics)
    }
}

struct ThrottleIQRideStatsWidget: Widget {
    let kind = "ThrottleIQRideStatsWidget"

    private var supportedFamilies: [WidgetFamily] {
        if #available(iOS 16.0, *) {
            return [.systemSmall, .systemMedium, .systemLarge, .accessoryRectangular, .accessoryInline]
        }
        return [.systemSmall, .systemMedium, .systemLarge]
    }

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: DashboardProvider()) { entry in
            RideStatsWidgetView(entry: entry)
        }
        .configurationDisplayName("Ride Stats")
        .description("Distance ridden this week, all time, and 7-day breakdown.")
        .supportedFamilies(supportedFamilies)
    }
}

struct ThrottleIQAnalyticsWidget: Widget {
    let kind = "ThrottleIQAnalyticsWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: DashboardProvider()) { entry in
            AnalyticsWidgetView(entry: entry)
        }
        .configurationDisplayName("Analytics Dashboard")
        .description("7-day distance chart, speeds, ride hours, score, streak, and economy.")
        .supportedFamilies([.systemMedium, .systemLarge])
    }
}

private struct AnalyticsWidgetView: View {
    @Environment(\.widgetFamily) var family
    var entry: DashboardEntry

    var body: some View {
        switch family {
        case .systemLarge:
            AnalyticsLargeView(entry: entry)
        default:
            AnalyticsMediumView(entry: entry)
        }
    }
}

// MARK: - Maintenance

struct MaintenanceCheckItem: Identifiable {
    let id: Int
    let label: String
    let dueText: String
    let overdue: Bool
}

struct MaintenanceEntry: TimelineEntry {
    let date: Date
    let bikeName: String
    let odo: String
    let summary: String
    let overdue: Bool
    let hasData: Bool
    let items: [MaintenanceCheckItem]

    static let placeholder = MaintenanceEntry(
        date: Date(),
        bikeName: Placeholder.value,
        odo: Placeholder.value,
        summary: Placeholder.noService,
        overdue: false,
        hasData: false,
        items: []
    )

    static func current() -> MaintenanceEntry {
        let summary = ThrottleIQWidgetStore.string(WidgetKeys.serviceSummary)
        let rawItems: [(String, String, String)] = [
            (WidgetKeys.maintItem1Label, WidgetKeys.maintItem1Due, WidgetKeys.maintItem1Overdue),
            (WidgetKeys.maintItem2Label, WidgetKeys.maintItem2Due, WidgetKeys.maintItem2Overdue),
            (WidgetKeys.maintItem3Label, WidgetKeys.maintItem3Due, WidgetKeys.maintItem3Overdue),
            (WidgetKeys.maintItem4Label, WidgetKeys.maintItem4Due, WidgetKeys.maintItem4Overdue),
        ]
        var items: [MaintenanceCheckItem] = []
        for (idx, keys) in rawItems.enumerated() {
            if let label = ThrottleIQWidgetStore.string(keys.0) {
                items.append(MaintenanceCheckItem(
                    id: idx,
                    label: label,
                    dueText: ThrottleIQWidgetStore.string(keys.1) ?? "",
                    overdue: ThrottleIQWidgetStore.bool(keys.2)
                ))
            }
        }
        return MaintenanceEntry(
            date: Date(),
            bikeName: ThrottleIQWidgetStore.string(WidgetKeys.bikeName) ?? Placeholder.value,
            odo: ThrottleIQWidgetStore.string(WidgetKeys.maintOdo) ?? Placeholder.value,
            summary: summary ?? Placeholder.noService,
            overdue: ThrottleIQWidgetStore.bool(WidgetKeys.overdue),
            hasData: summary != nil,
            items: items
        )
    }
}

struct MaintenanceProvider: TimelineProvider {
    func placeholder(in context: Context) -> MaintenanceEntry { .placeholder }

    func getSnapshot(in context: Context, completion: @escaping (MaintenanceEntry) -> Void) {
        completion(context.isPreview ? .placeholder : .current())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<MaintenanceEntry>) -> Void) {
        let next = Calendar.current.date(byAdding: .minute, value: 30, to: Date()) ?? Date()
        completion(Timeline(entries: [.current()], policy: .after(next)))
    }
}

struct MaintenanceWidgetView: View {
    @Environment(\.widgetFamily) var family
    var entry: MaintenanceEntry

    private var accentColor: Color {
        entry.hasData && entry.overdue ? WidgetPalette.danger : WidgetPalette.primary
    }

    var body: some View {
        if #available(iOS 16.0, *) {
            switch family {
            case .accessoryRectangular:
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text("SERVICE")
                            .font(.system(size: 9, weight: .bold, design: .monospaced))
                        if entry.hasData {
                            Text(entry.overdue ? "OVERDUE" : "DUE")
                                .font(.system(size: 8, weight: .bold, design: .monospaced))
                        }
                    }
                    Text(entry.summary)
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                        .lineLimit(1)
                    Text(entry.bikeName)
                        .font(.system(size: 9, design: .monospaced))
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
                .widgetURL(WidgetLinks.maintenance)
            case .accessoryInline:
                Text("Next: \(entry.summary)")
                    .widgetURL(WidgetLinks.maintenance)
            case .systemSmall:
                smallView
            case .systemLarge:
                largeView
            default:
                mediumView
            }
        } else {
            switch family {
            case .systemSmall:
                smallView
            case .systemLarge:
                largeView
            default:
                mediumView
            }
        }
    }

    @ViewBuilder
    private var statusBadge: some View {
        if entry.hasData {
            Text(entry.overdue ? "OVERDUE" : "DUE")
                .font(.system(size: 8, weight: .bold, design: .monospaced))
                .kerning(0.8)
                .foregroundColor(entry.overdue ? Color.white : WidgetPalette.onPrimary)
                .padding(.horizontal, 5)
                .padding(.vertical, 1)
                .background(accentColor)
                .cornerRadius(2)
        }
    }

    private var smallView: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                accentColor.frame(width: 3)
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        SectionLabel(text: "SERVICE")
                        Spacer(minLength: 4)
                        statusBadge
                    }
                    Text(entry.summary)
                        .font(.system(size: 13, weight: .bold, design: .monospaced))
                        .foregroundColor(WidgetPalette.textPrimary)
                        .lineLimit(3)
                    Spacer(minLength: 0)
                    Text(entry.bikeName)
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundColor(WidgetPalette.textSecondary)
                        .lineLimit(1)
                    Text(entry.odo)
                        .font(.system(size: 10, design: .monospaced))
                        .foregroundColor(WidgetPalette.textTertiary)
                        .lineLimit(1)
                }
                .padding(10)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.maintenance)
    }

    private var mediumView: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                accentColor.frame(width: 3)
                VStack(alignment: .leading, spacing: 4) {
                    HStack(alignment: .center) {
                        SectionLabel(text: "NEXT SERVICE")
                        Spacer(minLength: 4)
                        statusBadge
                    }
                    Text(entry.summary)
                        .font(.system(size: 14, weight: .bold, design: .monospaced))
                        .foregroundColor(WidgetPalette.textPrimary)
                        .minimumScaleFactor(0.7)
                        .lineLimit(1)
                    if entry.items.count > 1 {
                        checkRow(entry.items[1])
                    }
                    Spacer(minLength: 0)
                    HStack {
                        Text(entry.bikeName)
                            .font(.system(size: 10, design: .monospaced))
                            .foregroundColor(WidgetPalette.textSecondary)
                            .lineLimit(1)
                        Spacer()
                        Text(entry.odo)
                            .font(.system(size: 10, design: .monospaced))
                            .foregroundColor(WidgetPalette.textTertiary)
                    }
                }
                .padding(10)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.maintenance)
    }

    private var largeView: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                accentColor.frame(width: 3)
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        SectionLabel(text: "SERVICE CHECKLIST")
                        Spacer(minLength: 4)
                        statusBadge
                    }

                    HStack {
                        Text(entry.bikeName)
                            .font(.system(size: 14, weight: .bold, design: .monospaced))
                            .foregroundColor(WidgetPalette.textPrimary)
                            .lineLimit(1)
                        Spacer()
                        Text(entry.odo)
                            .font(.system(size: 10, design: .monospaced))
                            .foregroundColor(WidgetPalette.textTertiary)
                    }

                    Text(entry.summary)
                        .font(.system(size: 13, weight: .bold, design: .monospaced))
                        .foregroundColor(accentColor)
                        .lineLimit(2)

                    if entry.items.isEmpty {
                        Text(Placeholder.noService)
                            .font(.system(size: 11, design: .monospaced))
                            .foregroundColor(WidgetPalette.textSecondary)
                    } else {
                        VStack(alignment: .leading, spacing: 6) {
                            ForEach(entry.items.prefix(4)) { item in
                                checkRow(item)
                            }
                        }
                    }

                    Spacer(minLength: 0)
                }
                .padding(12)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.maintenance)
    }

    private func checkRow(_ item: MaintenanceCheckItem) -> some View {
        HStack(spacing: 6) {
            Circle()
                .fill(item.overdue ? WidgetPalette.danger : WidgetPalette.primary)
                .frame(width: 6, height: 6)
            Text(item.label)
                .font(.system(size: 11, design: .monospaced))
                .foregroundColor(WidgetPalette.textPrimary)
                .lineLimit(1)
            Spacer(minLength: 4)
            Text(item.dueText)
                .font(.system(size: 10, design: .monospaced))
                .foregroundColor(item.overdue ? WidgetPalette.danger : WidgetPalette.textSecondary)
                .lineLimit(1)
        }
    }
}

struct ThrottleIQMaintenanceWidget: Widget {
    let kind = "ThrottleIQMaintenanceWidget"

    private var supportedFamilies: [WidgetFamily] {
        if #available(iOS 16.0, *) {
            return [.systemSmall, .systemMedium, .systemLarge, .accessoryRectangular, .accessoryInline]
        }
        return [.systemSmall, .systemMedium, .systemLarge]
    }

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: MaintenanceProvider()) { entry in
            MaintenanceWidgetView(entry: entry)
        }
        .configurationDisplayName("Maintenance")
        .description("Next due service and upcoming bike checklist.")
        .supportedFamilies(supportedFamilies)
    }
}

// MARK: - Apex Hunter

struct ApexHunterEntry: TimelineEntry {
    let date: Date
    let left: String
    let right: String
    let rating: String
    let symmetry: String
    let peakLateralG: String
    let topSpeed: String
    let avgScore: String
    let hasData: Bool

    static let placeholder = ApexHunterEntry(
        date: Date(),
        left: Placeholder.value,
        right: Placeholder.value,
        rating: Placeholder.noData,
        symmetry: Placeholder.value,
        peakLateralG: Placeholder.value,
        topSpeed: Placeholder.value,
        avgScore: Placeholder.value,
        hasData: false
    )

    static func current() -> ApexHunterEntry {
        let left = ThrottleIQWidgetStore.string(WidgetKeys.maxLeanLeft)
        let right = ThrottleIQWidgetStore.string(WidgetKeys.maxLeanRight)
        return ApexHunterEntry(
            date: Date(),
            left: left ?? Placeholder.value,
            right: right ?? Placeholder.value,
            rating: ThrottleIQWidgetStore.string(WidgetKeys.leanRating) ?? Placeholder.noData,
            symmetry: ThrottleIQWidgetStore.string(WidgetKeys.leanSymmetry) ?? Placeholder.value,
            peakLateralG: ThrottleIQWidgetStore.string(WidgetKeys.peakLateralG) ?? Placeholder.value,
            topSpeed: ThrottleIQWidgetStore.string(WidgetKeys.topSpeed) ?? Placeholder.value,
            avgScore: ThrottleIQWidgetStore.string(WidgetKeys.avgScore) ?? Placeholder.value,
            hasData: left != nil || right != nil
        )
    }
}

struct ApexHunterProvider: TimelineProvider {
    func placeholder(in context: Context) -> ApexHunterEntry { .placeholder }

    func getSnapshot(in context: Context, completion: @escaping (ApexHunterEntry) -> Void) {
        completion(context.isPreview ? .placeholder : .current())
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ApexHunterEntry>) -> Void) {
        let next = Calendar.current.date(byAdding: .minute, value: 30, to: Date()) ?? Date()
        completion(Timeline(entries: [.current()], policy: .after(next)))
    }
}

struct ApexHunterWidgetView: View {
    @Environment(\.widgetFamily) var family
    var entry: ApexHunterEntry

    var body: some View {
        if #available(iOS 16.0, *) {
            switch family {
            case .accessoryCircular:
                VStack(spacing: 1) {
                    Text("L \(entry.left)")
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                    Text("R \(entry.right)")
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                    Text(entry.rating)
                        .font(.system(size: 7, weight: .medium, design: .monospaced))
                }
                .widgetURL(WidgetLinks.apexHunter)
            case .accessoryRectangular:
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text("APEX HUNTER")
                            .font(.system(size: 9, weight: .bold, design: .monospaced))
                        Spacer()
                        Text(entry.rating)
                            .font(.system(size: 8, weight: .bold, design: .monospaced))
                    }
                    HStack {
                        Text("L \(entry.left)")
                            .font(.system(size: 13, weight: .bold, design: .monospaced))
                        Text("•")
                        Text("R \(entry.right)")
                            .font(.system(size: 13, weight: .bold, design: .monospaced))
                    }
                    Text("SYM: \(entry.symmetry)")
                        .font(.system(size: 9, design: .monospaced))
                        .foregroundColor(.secondary)
                }
                .widgetURL(WidgetLinks.apexHunter)
            case .accessoryInline:
                Text("Apex: L \(entry.left) / R \(entry.right) (\(entry.rating))")
                    .widgetURL(WidgetLinks.apexHunter)
            case .systemSmall:
                smallView
            case .systemLarge:
                largeView
            default:
                mediumView
            }
        } else {
            switch family {
            case .systemSmall:
                smallView
            case .systemLarge:
                largeView
            default:
                mediumView
            }
        }
    }

    @ViewBuilder
    private var ratingChip: some View {
        if entry.hasData {
            Text(entry.rating)
                .font(.system(size: 8, weight: .bold, design: .monospaced))
                .foregroundColor(WidgetPalette.onPrimary)
                .padding(.horizontal, 5)
                .padding(.vertical, 1)
                .background(WidgetPalette.primary)
                .cornerRadius(2)
        }
    }

    private var smallView: some View {
        ThemedPanel {
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    SectionLabel(text: "APEX HUNTER")
                    Spacer()
                    ratingChip
                }
                HStack(spacing: 8) {
                    MetricCell(label: "LEFT", value: entry.left, valueColor: WidgetPalette.primary, valueSize: 20)
                    MetricCell(label: "RIGHT", value: entry.right, valueSize: 20)
                }
                Spacer(minLength: 0)
                Text("SYM: \(entry.symmetry)")
                    .font(.system(size: 10, design: .monospaced))
                    .foregroundColor(WidgetPalette.textSecondary)
                    .lineLimit(1)
            }
            .padding(10)
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.apexHunter)
    }

    private var mediumView: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                WidgetPalette.primary.frame(width: 3)
                VStack(alignment: .leading, spacing: 8) {
                    HStack(alignment: .center) {
                        SectionLabel(text: "APEX HUNTER · LEAN ANGLE")
                        Spacer()
                        ratingChip
                    }
                    HStack(alignment: .top, spacing: 16) {
                        StatColumn(label: "MAX LEFT", value: entry.left, valueColor: WidgetPalette.primary)
                        StatColumn(label: "MAX RIGHT", value: entry.right, valueColor: WidgetPalette.textPrimary)
                        StatColumn(label: "SYMMETRY", value: entry.symmetry, valueColor: WidgetPalette.textSecondary)
                    }
                    Spacer(minLength: 0)
                    Text("Calculated from gyroscope and lateral gravity telemetry")
                        .font(.system(size: 9, design: .monospaced))
                        .foregroundColor(WidgetPalette.textTertiary)
                        .lineLimit(1)
                }
                .padding(12)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.apexHunter)
    }

    private var largeView: some View {
        ThemedPanel {
            HStack(spacing: 0) {
                WidgetPalette.primary.frame(width: 3)
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        SectionLabel(text: "APEX HUNTER · TELEMETRY")
                        Spacer()
                        ratingChip
                    }

                    HStack(spacing: 12) {
                        MetricCell(label: "MAX LEFT", value: entry.left, valueColor: WidgetPalette.primary, valueSize: 28)
                        MetricCell(label: "MAX RIGHT", value: entry.right, valueSize: 28)
                    }

                    HStack(spacing: 10) {
                        MetricCell(label: "SYMMETRY", value: entry.symmetry, valueSize: 16)
                        MetricCell(label: "PEAK G", value: entry.peakLateralG, valueSize: 16)
                        MetricCell(label: "TOP SPEED", value: entry.topSpeed, valueSize: 16)
                    }

                    Spacer(minLength: 0)

                    HStack {
                        Text("RIDING SCORE: \(entry.avgScore)")
                            .font(.system(size: 11, weight: .bold, design: .monospaced))
                            .foregroundColor(WidgetPalette.textSecondary)
                        Spacer()
                    }
                }
                .padding(12)
            }
        }
        .themedContainerBackground()
        .widgetURL(WidgetLinks.apexHunter)
    }
}

struct ThrottleIQApexHunterWidget: Widget {
    let kind = "ThrottleIQApexHunterWidget"

    private var supportedFamilies: [WidgetFamily] {
        if #available(iOS 16.0, *) {
            return [
                .systemSmall,
                .systemMedium,
                .systemLarge,
                .accessoryRectangular,
                .accessoryCircular,
                .accessoryInline,
            ]
        }
        return [.systemSmall, .systemMedium, .systemLarge]
    }

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: ApexHunterProvider()) { entry in
            ApexHunterWidgetView(entry: entry)
        }
        .configurationDisplayName("Apex Hunter")
        .description("Maximum lean angles, peak lateral G, symmetry, and cornering grade.")
        .supportedFamilies(supportedFamilies)
    }
}

// MARK: - Bundle

@main
struct ThrottleIQWidgetBundle: WidgetBundle {
    var body: some Widget {
        ThrottleIQStartRideWidget()
        ThrottleIQCockpitWidget()
        ThrottleIQFuelLogWidget()
        ThrottleIQRideStatsWidget()
        ThrottleIQAnalyticsWidget()
        ThrottleIQMaintenanceWidget()
        ThrottleIQApexHunterWidget()
        ThrottleIQAutoTrackingWidget()
    }
}
