import 'package:flutter/material.dart' show Brightness, Color, Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/fuel_units.dart';
import 'package:throttleiq/core/services/home_widget_service.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/app_theme_style.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/features/garage/domain/entities/bike_entity.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/maintenance_forecast.dart';
import 'package:throttleiq/features/maintenance/domain/entities/fuel_log.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_entity.dart';
import 'package:throttleiq/features/ride/domain/entities/ride_entity.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

final _en = lookupAppLocalizations(const Locale('en'));
final _bn = lookupAppLocalizations(const Locale('bn'));

MaintenanceEntity _log(ServiceType type, double odometerKm) =>
    MaintenanceEntity(
      id: '$type-$odometerKm',
      bikeId: 'bike-1',
      serviceType: type,
      date: DateTime(2026, 1, 1),
      odometerKm: odometerKm,
      createdAt: DateTime(2026, 1, 1),
    );

RideEntity _ride({
  required DateTime startTime,
  required double distanceM,
  int? durationSeconds,
  double? avgSpeedMs,
  double? maxSpeedMs,
  double? peakLateralG,
  int hardBrakeCount = 0,
}) =>
    RideEntity(
      id: 'r-${startTime.microsecondsSinceEpoch}',
      userId: 'u1',
      bikeId: 'bike-1',
      startTime: startTime,
      distanceM: distanceM,
      durationSeconds: durationSeconds,
      avgSpeedMs: avgSpeedMs,
      maxSpeedMs: maxSpeedMs,
      peakLateralG: peakLateralG,
      hardBrakeCount: hardBrakeCount,
      status: RideStatus.completed,
    );

FuelLogEntity _fill({
  required String id,
  required DateTime at,
  required double odo,
  required double liters,
  required double totalCost,
  bool fullTank = true,
}) =>
    FuelLogEntity(
      id: id,
      bikeId: 'bike-1',
      filledAt: at,
      odometerKm: odo,
      liters: liters,
      totalCost: totalCost,
      pricePerLiter: liters > 0 ? totalCost / liters : 0,
      fullTank: fullTank,
      createdAt: at,
      updatedAt: at,
    );

void main() {
  group('formatKm', () {
    test('zero and near-zero collapse to a clean "0 km"', () {
      expect(formatKm(0), '0 km');
      expect(formatKm(0.0), '0 km');
      // Below the one-decimal resolution — "0.0 km" would look broken.
      expect(formatKm(0.04), '0 km');
    });

    test('one decimal below 1000 km', () {
      expect(formatKm(0.05), '0.1 km');
      expect(formatKm(1), '1.0 km');
      expect(formatKm(128.4), '128.4 km');
      expect(formatKm(999.9), '999.9 km');
    });

    test('rounds to one decimal rather than truncating', () {
      expect(formatKm(128.44), '128.4 km');
      expect(formatKm(128.46), '128.5 km');
      expect(formatKm(12.349), '12.3 km');
    });

    test('whole kilometres with thousands separators at and above 1000', () {
      expect(formatKm(1000), '1,000 km');
      expect(formatKm(1000.6), '1,001 km');
      expect(formatKm(12480.3), '12,480 km');
    });

    test('very large values stay readable', () {
      expect(formatKm(999999.4), '999,999 km');
      expect(formatKm(1234567.89), '1,234,568 km');
      expect(formatKm(1000000000), '1,000,000,000 km');
    });

    test('negative and non-finite inputs never render NaN on a home screen',
        () {
      expect(formatKm(-1), '0 km');
      expect(formatKm(-9999), '0 km');
      expect(formatKm(double.nan), '0 km');
      expect(formatKm(double.infinity), '0 km');
      expect(formatKm(double.negativeInfinity), '0 km');
    });
  });

  group('formatRideCount', () {
    test('pluralises and clamps', () {
      expect(formatRideCount(0, _en), '0 rides');
      expect(formatRideCount(1, _en), '1 ride');
      expect(formatRideCount(2, _en), '2 rides');
      expect(formatRideCount(351, _en), '351 rides');
      expect(formatRideCount(-4, _en), '0 rides');
    });
  });

  group('formatNextServiceSummary', () {
    test('due-soon wording counts down to the limit', () {
      expect(
        formatNextServiceSummary(
          l10n: _en,
          serviceLabel: 'Oil Change',
          kmUntilDue: 240,
          overdue: false,
        ),
        'Oil Change in 240.0 km',
      );
      expect(
        formatNextServiceSummary(
          l10n: _en,
          serviceLabel: 'Chain Lube',
          kmUntilDue: 1200.4,
          overdue: false,
        ),
        'Chain Lube in 1,200 km',
      );
    });

    test('overdue wording counts up past the limit', () {
      expect(
        formatNextServiceSummary(
          l10n: _en,
          serviceLabel: 'Oil Change',
          kmUntilDue: -240,
          overdue: true,
        ),
        'Oil Change overdue by 240.0 km',
      );
    });

    test('overdue uses the flag, not the sign, so magnitude also works', () {
      expect(
        formatNextServiceSummary(
          l10n: _en,
          serviceLabel: 'Tire Check',
          kmUntilDue: 80,
          overdue: true,
        ),
        'Tire Check overdue by 80.0 km',
      );
    });

    test('exactly at the limit but not flagged overdue reads as due now', () {
      expect(
        formatNextServiceSummary(
          l10n: _en,
          serviceLabel: 'Air Filter',
          kmUntilDue: 0,
          overdue: false,
        ),
        'Air Filter due now',
      );
      expect(
        formatNextServiceSummary(
          l10n: _en,
          serviceLabel: 'Air Filter',
          kmUntilDue: -5,
          overdue: false,
        ),
        'Air Filter due now',
      );
    });

    test('blank label falls back rather than rendering a leading space', () {
      expect(
        formatNextServiceSummary(
          l10n: _en,
          serviceLabel: '   ',
          kmUntilDue: 100,
          overdue: false,
        ),
        'Service in 100.0 km',
      );
      expect(
        formatNextServiceSummary(
          l10n: _en,
          serviceLabel: '  Brake Fluid  ',
          kmUntilDue: 100,
          overdue: false,
        ),
        'Brake Fluid in 100.0 km',
      );
    });

    test('NaN distance degrades to "due now" instead of "in NaN km"', () {
      expect(
        formatNextServiceSummary(
          l10n: _en,
          serviceLabel: 'Oil Change',
          kmUntilDue: double.nan,
          overdue: false,
        ),
        'Oil Change due now',
      );
    });
  });

  group('rider language and km/mi (#43)', () {
    test('miles when the rider chose them', () {
      expect(formatKm(100, imperial: true), '62.1 mi');
      expect(formatKm(2000, imperial: true), '1,243 mi');
      expect(formatKm(0, imperial: true), '0 mi');
      expect(
        formatNextServiceSummary(
          l10n: _en,
          serviceLabel: 'Oil Change',
          kmUntilDue: 100,
          overdue: false,
          imperial: true,
        ),
        'Oil Change in 62.1 mi',
      );
    });

    test('Bangla text from the ARBs', () {
      expect(formatRideCount(3, _bn), _bn.rideCountLabel(3));
      expect(
        formatNextServiceSummary(
          l10n: _bn,
          serviceLabel: '',
          kmUntilDue: 0,
          overdue: false,
        ),
        _bn.widgetServiceDueNow(_bn.widgetServiceFallback),
      );
      expect(
        formatNextServiceSummary(
          l10n: _bn,
          serviceLabel: 'X',
          kmUntilDue: 0,
          overdue: true,
          daysUntilDue: -2,
        ),
        _bn.widgetServiceOverdueBy('X', _bn.widgetDays(2)),
      );
    });
  });

  group('weeklyDistanceKm', () {
    final now = DateTime(2026, 8, 1, 12);

    test('is zero with no rides', () {
      expect(weeklyDistanceKm(const [], now: now), 0);
    });

    test('sums only the rolling last 7 days', () {
      final rides = [
        _ride(
            startTime: now.subtract(const Duration(days: 1)), distanceM: 40000),
        _ride(
            startTime: now.subtract(const Duration(days: 6)), distanceM: 15500),
        // Older than the window — excluded.
        _ride(
            startTime: now.subtract(const Duration(days: 8)), distanceM: 90000),
      ];
      expect(weeklyDistanceKm(rides, now: now), closeTo(55.5, 1e-9));
    });
  });

  group('nextServiceDue (shared forecast engine, §94.1)', () {
    final now = DateTime(2026, 10, 6);
    MaintenanceConfigEntity cfg(ServiceType t, double km, [int? days]) =>
        MaintenanceConfigEntity(
            bikeId: 'bike-1',
            serviceType: t,
            intervalKm: km,
            intervalDays: days);
    List<CheckForecast> forecast(double odo, List<MaintenanceEntity> logs,
            List<MaintenanceConfigEntity> configs) =>
        forecastChecks(
          configs: configs,
          logs: logs,
          input: ForecastInput(
            currentOdometerKm: odo,
            now: now,
            fallbackBaseline: (km: 0, date: now),
          ),
        );

    test('follows the rider\'s own intervals, not a separate table', () {
      // A 3,000 km tyre interval used to read 8,000 on the widget.
      final next = nextServiceDue(
          forecast(2900, const [], [
            cfg(ServiceType.tire, 3000),
            cfg(ServiceType.oilChange, 5000),
          ]),
          _en);
      expect(next!.serviceType, ServiceType.tire);
      expect(next.kmUntilDue, closeTo(100, 1e-9));
      expect(next.overdue, isFalse);
    });

    test('overdue reported as negative remaining and worded as overdue', () {
      final next = nextServiceDue(
          forecast(
            2000,
            [_log(ServiceType.chain, 1900)],
            [cfg(ServiceType.oilChange, 1500), cfg(ServiceType.chain, 700)],
          ),
          _en);
      expect(next!.serviceType, ServiceType.oilChange);
      expect(next.overdue, isTrue);
      expect(next.kmUntilDue, -500);
      expect(
        formatNextServiceSummary(
          l10n: _en,
          serviceLabel: next.label,
          kmUntilDue: next.kmUntilDue!,
          overdue: next.overdue,
        ),
        'Oil Change overdue by 500.0 km',
      );
    });

    test('disabled checks and fuel never headline', () {
      final next = nextServiceDue(
          forecast(10000, const [], [
            cfg(ServiceType.fuel, 300),
            const MaintenanceConfigEntity(
                bikeId: 'bike-1',
                serviceType: ServiceType.valveClearance,
                intervalKm: 100,
                isEnabled: false),
            cfg(ServiceType.airFilter, 20000),
          ]),
          _en);
      expect(next!.serviceType, ServiceType.airFilter);
    });

    test('a time-driven item is worded in days', () {
      final next = nextServiceDue(
          forecastChecks(
            configs: [cfg(ServiceType.brakeFluid, 0, 730)],
            logs: [
              MaintenanceEntity(
                id: 'bf',
                bikeId: 'bike-1',
                serviceType: ServiceType.brakeFluid,
                date: DateTime(2024, 10, 16),
                odometerKm: 0,
                createdAt: DateTime(2024, 10, 16),
              ),
            ],
            input: ForecastInput(currentOdometerKm: 100, now: now),
          ),
          _en);
      expect(next!.byTime, isTrue);
      expect(next.daysUntilDue, 10);
      expect(
        formatNextServiceSummary(
          l10n: _en,
          serviceLabel: next.label,
          kmUntilDue: 0,
          overdue: next.overdue,
          daysUntilDue: next.daysUntilDue,
        ),
        'Brake Fluid in 10 days',
      );
    });

    test('nothing tracked means nothing to say', () {
      expect(nextServiceDue(const [], _en), isNull);
    });
  });

  group('HomeWidgetService.isStartRideUri', () {
    test('matches the start-ride URI', () {
      expect(
        HomeWidgetService.isStartRideUri(Uri.parse('throttleiq://startride')),
        isTrue,
      );
    });

    // Android and iOS differ on trailing-slash handling, which is exactly why
    // this compares scheme + host instead of the whole string.
    test('matches regardless of a trailing slash or query', () {
      expect(
        HomeWidgetService.isStartRideUri(Uri.parse('throttleiq://startride/')),
        isTrue,
      );
      expect(
        HomeWidgetService.isStartRideUri(
            Uri.parse('throttleiq://startride?src=widget')),
        isTrue,
      );
    });

    test('rejects null — a normal icon launch has no URI', () {
      expect(HomeWidgetService.isStartRideUri(null), isFalse);
    });

    test('rejects a different host on the same scheme', () {
      expect(
        HomeWidgetService.isStartRideUri(Uri.parse('throttleiq://stats')),
        isFalse,
      );
    });

    test('rejects a foreign scheme, even with a matching host', () {
      expect(
        HomeWidgetService.isStartRideUri(Uri.parse('https://startride')),
        isFalse,
      );
      expect(
        HomeWidgetService.isStartRideUri(Uri.parse('evil://startride')),
        isFalse,
      );
    });

    test('the advertised URI constant is the one that matches', () {
      expect(
        HomeWidgetService.isStartRideUri(HomeWidgetService.startRideUri),
        isTrue,
      );
    });

    test('rejects the auto-tracking URI — the two must not cross-fire', () {
      expect(
        HomeWidgetService.isStartRideUri(
            Uri.parse('throttleiq://autotracking')),
        isFalse,
      );
    });
  });

  group('HomeWidgetService.isAutoTrackingUri', () {
    test('matches the auto-tracking URI', () {
      expect(
        HomeWidgetService.isAutoTrackingUri(
            Uri.parse('throttleiq://autotracking')),
        isTrue,
      );
    });

    test('matches regardless of a trailing slash or query', () {
      expect(
        HomeWidgetService.isAutoTrackingUri(
            Uri.parse('throttleiq://autotracking/')),
        isTrue,
      );
      expect(
        HomeWidgetService.isAutoTrackingUri(
            Uri.parse('throttleiq://autotracking?src=widget')),
        isTrue,
      );
    });

    test('rejects null — a normal icon launch has no URI', () {
      expect(HomeWidgetService.isAutoTrackingUri(null), isFalse);
    });

    test('rejects the start-ride URI — the two must not cross-fire', () {
      expect(
        HomeWidgetService.isAutoTrackingUri(
            Uri.parse('throttleiq://startride')),
        isFalse,
      );
    });

    test('rejects a foreign scheme, even with a matching host', () {
      expect(
        HomeWidgetService.isAutoTrackingUri(Uri.parse('https://autotracking')),
        isFalse,
      );
    });

    test('the advertised URI constant is the one that matches', () {
      expect(
        HomeWidgetService.isAutoTrackingUri(HomeWidgetService.autoTrackingUri),
        isTrue,
      );
    });
  });

  group('HomeWidgetService.isApexHunterUri', () {
    test('matches the apex hunter URI', () {
      expect(
        HomeWidgetService.isApexHunterUri(Uri.parse('throttleiq://apexhunter')),
        isTrue,
      );
    });

    test('matches regardless of trailing slash or query', () {
      expect(
        HomeWidgetService.isApexHunterUri(
            Uri.parse('throttleiq://apexhunter/')),
        isTrue,
      );
      expect(
        HomeWidgetService.isApexHunterUri(
            Uri.parse('throttleiq://apexhunter?filter=all')),
        isTrue,
      );
    });

    test('rejects null or non-matching URIs', () {
      expect(HomeWidgetService.isApexHunterUri(null), isFalse);
      expect(
        HomeWidgetService.isApexHunterUri(Uri.parse('throttleiq://startride')),
        isFalse,
      );
      expect(
        HomeWidgetService.isApexHunterUri(Uri.parse('https://apexhunter')),
        isFalse,
      );
    });

    test('matches the advertised apexHunterUri constant', () {
      expect(
        HomeWidgetService.isApexHunterUri(HomeWidgetService.apexHunterUri),
        isTrue,
      );
    });
  });

  group('formatLeanAngle', () {
    test('formats rounded whole degrees with degree sign', () {
      expect(formatLeanAngle(0), '0°');
      expect(formatLeanAngle(24.3), '24°');
      expect(formatLeanAngle(45.6), '46°');
      expect(formatLeanAngle(55.0), '55°');
    });

    test('collapses negative, NaN, and infinite inputs to 0°', () {
      expect(formatLeanAngle(-12), '0°');
      expect(formatLeanAngle(double.nan), '0°');
      expect(formatLeanAngle(double.infinity), '0°');
      expect(formatLeanAngle(double.negativeInfinity), '0°');
    });
  });

  group('calculateLeanSymmetry', () {
    test('computes symmetry percentage accurately', () {
      expect(calculateLeanSymmetry(45, 45), '100%');
      expect(calculateLeanSymmetry(30, 40), '75%');
      expect(calculateLeanSymmetry(40, 30), '75%');
      expect(calculateLeanSymmetry(0, 0), '100%');
    });

    test('handles edge cases safely without dividing by zero or exploding', () {
      expect(calculateLeanSymmetry(0, 45), '0%');
      expect(calculateLeanSymmetry(45, 0), '0%');
      expect(calculateLeanSymmetry(-10, 45), '0%');
      expect(calculateLeanSymmetry(double.nan, 45), '0%');
      expect(calculateLeanSymmetry(double.infinity, 45), '0%');
    });
  });

  group('resolveLeanRating', () {
    test('categorizes angles by performance thresholds', () {
      expect(resolveLeanRating(15), 'STREET');
      expect(resolveLeanRating(20), 'CANYON');
      expect(resolveLeanRating(28), 'CANYON');
      expect(resolveLeanRating(32), 'SPORT');
      expect(resolveLeanRating(38), 'SPORT');
      expect(resolveLeanRating(42), 'KNEE DOWN');
      expect(resolveLeanRating(58), 'KNEE DOWN');
    });

    test('safe fallbacks for invalid inputs', () {
      expect(resolveLeanRating(-5), 'STREET');
      expect(resolveLeanRating(double.nan), 'STREET');
      expect(resolveLeanRating(double.infinity), 'STREET');
    });
  });

  group('homeWidgetServiceProvider & refreshWithData', () {
    test('homeWidgetServiceProvider provides the HomeWidgetService instance',
        () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      expect(container.read(homeWidgetServiceProvider),
          same(HomeWidgetService.instance));
    });

    test(
        'refreshWithData runs safely without throwing when widgets are unplaced',
        () async {
      final service = HomeWidgetService();
      await service.refreshWithData(rides: [], bikes: []);
    });

    test('publishApexHunter runs safely without throwing', () async {
      final service = HomeWidgetService();
      await service.publishApexHunter(maxLeanLeft: 38.5, maxLeanRight: 42.1);
    });
  });

  // issues §101.C9: one shared click subscription routes each widget's URI
  // to its own handler. Two separate listens on the same EventChannel meant
  // the second replaced the first, and live Start-ride taps were lost.
  group('HomeWidgetService.dispatchWidgetUri', () {
    test('each URI reaches only its own handler', () {
      var startRide = 0;
      var autoTracking = 0;
      var fuelLog = 0;
      final service = HomeWidgetService()
        ..setHandlersForTesting(
          onStartRide: () => startRide++,
          onAutoTracking: () => autoTracking++,
          onFuelLog: () => fuelLog++,
        );

      service.dispatchWidgetUri(Uri.parse('throttleiq://startride'));
      expect([startRide, autoTracking, fuelLog], [1, 0, 0]);

      service.dispatchWidgetUri(Uri.parse('throttleiq://autotracking'));
      expect([startRide, autoTracking, fuelLog], [1, 1, 0]);

      service.dispatchWidgetUri(Uri.parse('throttleiq://fuellog/'));
      expect([startRide, autoTracking, fuelLog], [1, 1, 1]);

      service.dispatchWidgetUri(Uri.parse('throttleiq://apexhunter'));
      service.dispatchWidgetUri(null);
      expect([startRide, autoTracking, fuelLog], [1, 1, 1]);
    });

    test('no handler registered is a no-op', () {
      expect(
        () => HomeWidgetService()
            .dispatchWidgetUri(Uri.parse('throttleiq://startride')),
        returnsNormally,
      );
    });
  });

  group('widget theme payload', () {
    test('colors are #AARRGGBB, upper-case, zero-padded', () {
      expect(widgetColorHex(const Color(0xFFC8FF3D)), '#FFC8FF3D');
      expect(widgetColorHex(const Color(0x0000000A)), '#0000000A');
      expect(widgetColorHex(const Color(0xCC020A15)), '#CC020A15');
    });

    test('carries every themed role from the palette, plus brightness', () {
      const palette = AppColorPalette.sportLight;
      final data = widgetThemeData(palette);
      expect(
          data[kWidgetKeyThemeBackground], widgetColorHex(palette.background));
      expect(data[kWidgetKeyThemeSurface], widgetColorHex(palette.surface));
      expect(data[kWidgetKeyThemeBorder], widgetColorHex(palette.border));
      expect(data[kWidgetKeyThemeInk], widgetColorHex(palette.textPrimary));
      expect(data[kWidgetKeyThemePrimary], widgetColorHex(palette.primary));
      expect(data[kWidgetKeyThemeAccent], widgetColorHex(palette.secondary));
      expect(data[kWidgetKeyThemeTextPrimary],
          widgetColorHex(palette.textPrimary));
      expect(data[kWidgetKeyThemeTextMuted],
          widgetColorHex(palette.textSecondary));
      expect(data[kWidgetKeyThemeTextTertiary],
          widgetColorHex(palette.textTertiary));
      expect(data[kWidgetKeyThemeDanger], widgetColorHex(palette.danger));
      expect(data[kWidgetKeyThemeIsDark], isFalse);
    });

    test('on-primary matches the app\'s filled-button ink', () {
      for (final brightness in Brightness.values) {
        final palette = (brightness == Brightness.dark
            ? AppColorPalette.sportDark
            : AppColorPalette.sportLight);
        expect(widgetThemeData(palette)[kWidgetKeyThemeOnPrimary],
            widgetColorHex(AppTheme.primaryButtonForeground(palette)),
            reason: '$brightness');
      }
    });

    test('the keys match the native contract strings', () {
      // WidgetKeys.kt and ThrottleIQWidget.swift read these exact strings.
      expect(kWidgetKeyThemeBackground, 'ti_theme_background');
      expect(kWidgetKeyThemeSurface, 'ti_theme_surface');
      expect(kWidgetKeyThemeBorder, 'ti_theme_border');
      expect(kWidgetKeyThemeInk, 'ti_theme_ink');
      expect(kWidgetKeyThemePrimary, 'ti_theme_primary');
      expect(kWidgetKeyThemeOnPrimary, 'ti_theme_on_primary');
      expect(kWidgetKeyThemeAccent, 'ti_theme_accent');
      expect(kWidgetKeyThemeTextPrimary, 'ti_theme_text_primary');
      expect(kWidgetKeyThemeTextMuted, 'ti_theme_text_muted');
      expect(kWidgetKeyThemeTextTertiary, 'ti_theme_text_tertiary');
      expect(kWidgetKeyThemeDanger, 'ti_theme_danger');
      expect(kWidgetKeyThemeIsDark, 'ti_theme_is_dark');
    });

    test('the dark theme reports isDark', () {
      expect(widgetThemeData(AppColorPalette.sportDark)[kWidgetKeyThemeIsDark],
          isTrue);
    });
  });

  group('HomeWidgetService.publishTheme', () {
    test('is no-op safe with no platform plugin, and remembers the theme',
        () async {
      final service = HomeWidgetService();
      await service.publishTheme(AppColorPalette.sportDark);
      expect(service.publishedThemeData,
          widgetThemeData(AppColorPalette.sportDark));
    });
  });

  group('homeWidgetThemeSyncProvider', () {
    TestWidgetsFlutterBinding.ensureInitialized();

    test('publishes the active palette now and on every appearance change',
        () async {
      SharedPreferences.setMockInitialValues({});
      final fake = _RecordingWidgetService();
      final container = ProviderContainer(overrides: [
        homeWidgetServiceProvider.overrideWithValue(fake),
      ]);
      addTearDown(container.dispose);

      container.read(homeWidgetThemeSyncProvider);
      await pumpEventQueue();
      expect(fake.published.last, same(AppColorPalette.classicDark));

      await container
          .read(appearanceProvider.notifier)
          .setFamily(AppThemeFamily.neoWhite);
      expect(fake.published.last, same(AppColorPalette.sportLight));
    });
  });

  group('extended formatters (duration, speed, fuel, currency, lateral g)', () {
    test('monthlyDistanceKm sums only current calendar month', () {
      final now = DateTime(2026, 12, 21, 10);
      final rides = [
        _ride(startTime: DateTime(2026, 12, 1, 8), distanceM: 12000),
        _ride(startTime: DateTime(2026, 12, 20, 18), distanceM: 33500),
        _ride(startTime: DateTime(2026, 11, 30, 23), distanceM: 90000),
        _ride(startTime: DateTime(2026, 12, 2, 9), distanceM: double.nan),
      ];
      expect(monthlyDistanceKm(rides, now: now), closeTo(45.5, 1e-9));
      expect(monthlyDistanceKm(const [], now: now), 0);
    });

    test('formatDurationCompact handles 0, seconds, minutes, hours, and >=100h',
        () {
      expect(formatDurationCompact(0), '0m');
      expect(formatDurationCompact(-15), '0m');
      expect(formatDurationCompact(45), '45s');
      expect(formatDurationCompact(1920), '32m');
      expect(formatDurationCompact(11700), '3h 15m');
      expect(formatDurationCompact(7200), '2h');
      expect(formatDurationCompact(375000), '104h');
    });

    test('formatSpeed formats km/h and mph and guards invalid values', () {
      expect(formatSpeed(0), '0 km/h');
      expect(formatSpeed(-10), '0 km/h');
      expect(formatSpeed(double.nan), '0 km/h');
      expect(formatSpeed(42.4), '42 km/h');
      expect(formatSpeed(100, imperial: true), '62 mph');
    });

    test('formatPeakLateralG collapses <=0.01 and NaN to placeholder', () {
      expect(formatPeakLateralG(0), kWidgetPlaceholderValue);
      expect(formatPeakLateralG(0.005), kWidgetPlaceholderValue);
      expect(formatPeakLateralG(double.nan), kWidgetPlaceholderValue);
      expect(formatPeakLateralG(0.724), '0.72 g');
    });

    test('formatFuelEfficiency, formatFuelVolume, currency and cost/dist', () {
      expect(formatFuelEfficiency(null), kWidgetPlaceholderValue);
      expect(formatFuelEfficiency(0), kWidgetPlaceholderValue);
      expect(formatFuelEfficiency(double.nan), kWidgetPlaceholderValue);
      expect(formatFuelEfficiency(42.5), '42.5 km/L');
      expect(formatFuelEfficiency(42.5, imperial: true), '100.0 mpg');

      expect(formatFuelVolume(0), '0 L');
      expect(formatFuelVolume(4.20), '4.2 L');
      expect(formatFuelVolume(12.56), '12.6 L');
      expect(formatFuelVolume(3.785411784, imperial: true), '1 gal');

      // UK: litres and the larger gallon.
      FuelUnits.uk = true;
      addTearDown(() => FuelUnits.uk = false);
      expect(formatFuelEfficiency(42.5, imperial: true), '120.1 mpg');
      expect(formatFuelVolume(4.20, imperial: true), '4.2 L');

      expect(formatCurrencyCompact(0), '৳0');
      expect(formatCurrencyCompact(double.nan), '৳0');
      expect(formatCurrencyCompact(8.46), '৳8.5');
      expect(formatCurrencyCompact(1450.2), '৳1,450');
      expect(formatCurrencyCompact(1450.2, currency: 'PHP'), '₱1,450.20');
      expect(formatCurrencyCompact(0, currency: 'PHP'), '₱0');

      expect(formatFuelCostPerDistance(null), kWidgetPlaceholderValue);
      expect(formatFuelCostPerDistance(3.1), '৳3.10/km');
      expect(formatFuelCostPerDistance(3.1, currency: 'PHP'), '₱3.10/km');
      expect(formatFuelCostPerDistance(3.1, imperial: true), '৳4.99/mi');
    });

    test('formatLastRideSummary formats distance, duration, and short date',
        () {
      final withDur = _ride(
        startTime: DateTime(2026, 12, 18, 9),
        distanceM: 18400,
        durationSeconds: 1920,
      );
      expect(formatLastRideSummary(withDur, _en), '18.4 km · 32m · 18 Dec');

      final noDur = _ride(
        startTime: DateTime(2026, 12, 5, 9),
        distanceM: 5000,
      );
      expect(
          formatLastRideSummary(noDur, _en, imperial: true), '3.1 mi · 5 Dec');
    });
  });

  group('computeSevenDayChartData & computeAnalyticsWidgetSnapshot', () {
    test('seven-day chart returns zero ratios when there are no rides', () {
      final monday = DateTime(2026, 12, 21, 12); // Monday
      final chart = computeSevenDayChartData(const [], _en, now: monday);
      expect(chart.labels, 'T,W,T,F,S,S,M');
      expect(chart.ratios, '0.00,0.00,0.00,0.00,0.00,0.00,0.00');
      expect(chart.kms, '0,0,0,0,0,0,0');
    });

    test('seven-day chart normalizes against peak and ignores older rides', () {
      final today = DateTime(2026, 12, 21, 12);
      final rides = [
        _ride(startTime: DateTime(2026, 12, 10, 9), distanceM: 200000),
        _ride(startTime: DateTime(2026, 12, 19, 9), distanceM: 50000),
        _ride(startTime: DateTime(2026, 12, 21, 9), distanceM: 25000),
      ];
      final chart = computeSevenDayChartData(rides, _en, now: today);
      expect(chart.ratios, '0.00,0.00,0.00,0.00,1.00,0.00,0.50');
      expect(chart.kms, '0,0,0,0,50,0,25');
    });

    test('computeAnalyticsWidgetSnapshot aggregates rides and preserves order',
        () {
      final now = DateTime(2026, 12, 21, 12);
      final older = _ride(
        startTime: DateTime(2026, 12, 20, 8),
        distanceM: 20000,
        durationSeconds: 1800,
        avgSpeedMs: 10,
        maxSpeedMs: 18,
        peakLateralG: 0.42,
        hardBrakeCount: 2,
      );
      final newer = _ride(
        startTime: DateTime(2026, 12, 21, 8),
        distanceM: 40000,
        durationSeconds: 3600,
        avgSpeedMs: 12,
        maxSpeedMs: 25,
        peakLateralG: 0.68,
      );
      final snap =
          computeAnalyticsWidgetSnapshot([older, newer], _en, now: now);
      expect(snap.rideCount, 2);
      expect(snap.weeklyKm, closeTo(60, 1e-9));
      expect(snap.monthlyKm, closeTo(60, 1e-9));
      expect(snap.avgScore, 98); // (95 + 100) / 2, per 10 km
      expect(snap.streakDays, 2);
      expect(snap.totalDurationSec, 5400);
      expect(snap.peakLateralG, closeTo(0.68, 1e-9));
      expect(snap.lastRide?.id, newer.id);
    });
  });

  group('computeFuelWidgetSnapshot & topMaintenanceChecks', () {
    test('computeFuelWidgetSnapshot handles empty logs and full-to-full series',
        () {
      final empty = computeFuelWidgetSnapshot(const [], _en);
      expect(empty.summary.isEmpty, isTrue);
      expect(empty.lastFillLine, isNull);
      expect(empty.recentLines, isEmpty);

      final now = DateTime(2026, 12, 21);
      final logs = [
        _fill(
            id: 'f1',
            at: DateTime(2026, 11, 10),
            odo: 1000,
            liters: 10,
            totalCost: 1200),
        _fill(
            id: 'f2',
            at: DateTime(2026, 12, 5),
            odo: 1200,
            liters: 5,
            totalCost: 650),
        _fill(
            id: 'f3',
            at: DateTime(2026, 12, 18),
            odo: 1450,
            liters: 5,
            totalCost: 650),
      ];
      final snap =
          computeFuelWidgetSnapshot(logs, _en, now: now, recentLimit: 2);
      expect(snap.monthSpend, closeTo(1300, 1e-9));
      expect(snap.monthLiters, closeTo(10, 1e-9));
      expect(snap.summary.avgKmPerLiter, closeTo(45, 1e-9));
      expect(snap.summary.lastKmPerLiter, closeTo(50, 1e-9));
      expect(snap.recentLines.length, 2);
      expect(snap.recentLines.first, contains('18 Dec'));
      expect(snap.recentLines.first, contains('50.0 km/L'));
    });

    test('topMaintenanceChecks omits fuel/unknown and caps at limit', () {
      final now = DateTime(2026, 12, 21);
      final forecasts = forecastChecks(
        configs: const [
          MaintenanceConfigEntity(
              bikeId: 'b1', serviceType: ServiceType.fuel, intervalKm: 200),
          MaintenanceConfigEntity(
              bikeId: 'b1',
              serviceType: ServiceType.oilChange,
              intervalKm: 1500),
          MaintenanceConfigEntity(
              bikeId: 'b1', serviceType: ServiceType.chain, intervalKm: 600),
          MaintenanceConfigEntity(
              bikeId: 'b1',
              serviceType: ServiceType.airFilter,
              intervalKm: 5000),
          MaintenanceConfigEntity(
              bikeId: 'b1',
              serviceType: ServiceType.brakeFluid,
              intervalKm: 0,
              intervalDays: 365),
        ],
        logs: [
          _log(ServiceType.oilChange, 1000),
          _log(ServiceType.chain, 2200),
          _log(ServiceType.airFilter, 1000),
        ],
        input: ForecastInput(currentOdometerKm: 2600, now: now),
      );
      final top = topMaintenanceChecks(forecasts, _en, limit: 2);
      expect(top.length, 2);
      expect(top.first.overdue, isTrue);
      expect(top.first.label, 'Oil Change');
      expect(top.first.dueText, '100 km over');
      expect(top[1].label, 'Chain Lube');
      expect(top[1].dueText, '200 km left');
    });
  });

  group('extended widget URIs, routing, and refreshWithData', () {
    test('new URI matchers match host cleanly and do not cross-fire', () {
      expect(
          HomeWidgetService.isFuelHistoryUri(Uri.parse('throttleiq://fuel/')),
          isTrue);
      expect(HomeWidgetService.isFuelHistoryUri(HomeWidgetService.fuelLogUri),
          isFalse);
      expect(HomeWidgetService.isStatsUri(HomeWidgetService.statsUri), isTrue);
      expect(HomeWidgetService.isAnalyticsUri(HomeWidgetService.analyticsUri),
          isTrue);
      expect(
          HomeWidgetService.isMaintenanceUri(HomeWidgetService.maintenanceUri),
          isTrue);
      expect(
          HomeWidgetService.isMaintenanceUri(Uri.parse('https://maintenance')),
          isFalse);
    });

    test('dispatchWidgetUri routes all 7 widget handler channels', () {
      final counts = List<int>.filled(7, 0);
      final service = HomeWidgetService()
        ..setHandlersForTesting(
          onStartRide: () => counts[0]++,
          onAutoTracking: () => counts[1]++,
          onFuelLog: () => counts[2]++,
          onFuelHistory: () => counts[3]++,
          onStats: () => counts[4]++,
          onAnalytics: () => counts[5]++,
          onMaintenance: () => counts[6]++,
        );

      service.dispatchWidgetUri(HomeWidgetService.startRideUri);
      service.dispatchWidgetUri(HomeWidgetService.autoTrackingUri);
      service.dispatchWidgetUri(HomeWidgetService.fuelLogUri);
      service.dispatchWidgetUri(HomeWidgetService.fuelHistoryUri);
      service.dispatchWidgetUri(HomeWidgetService.statsUri);
      service.dispatchWidgetUri(HomeWidgetService.analyticsUri);
      service.dispatchWidgetUri(HomeWidgetService.apexHunterUri);
      service.dispatchWidgetUri(HomeWidgetService.maintenanceUri);

      expect(counts, [1, 1, 1, 1, 1, 2, 1]);
    });

    test('refreshWithData accepts rides, bikes, and fuelLogs without throwing',
        () async {
      final service = HomeWidgetService();
      final bike = BikeEntity(
        id: 'b1',
        userId: 'u1',
        brand: 'Yamaha',
        model: 'R15',
        isActive: true,
        createdAt: DateTime(2026, 1, 1),
      );
      await service.refreshWithData(
        rides: [
          _ride(
            startTime: DateTime(2026, 12, 20, 9),
            distanceM: 15000,
            durationSeconds: 1800,
          ),
        ],
        bikes: [bike],
        fuelLogs: [
          _fill(
            id: 'f1',
            at: DateTime(2026, 12, 19),
            odo: 1200,
            liters: 4,
            totalCost: 520,
          ),
        ],
      );
    });
  });
}

class _RecordingWidgetService extends HomeWidgetService {
  final published = <AppColorPalette>[];

  @override
  Future<void> publishTheme(AppColorPalette palette) async {
    published.add(palette);
  }
}
