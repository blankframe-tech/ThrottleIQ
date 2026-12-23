import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/ride/presentation/providers/auto_tracking_provider.dart';
import 'package:throttleiq/features/ride/presentation/widgets/auto_tracking_tile.dart';
import 'package:throttleiq/features/ride/presentation/widgets/recording_gate.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

class _Geo extends GeolocatorPlatform {
  int opened = 0;

  @override
  Future<bool> openAppSettings() async {
    opened++;
    return true;
  }
}

class _Notifier extends AutoTrackingNotifier {
  @override
  Future<bool> build() async => false;

  @override
  Future<AutoTrackingEnableFailure?> enable() async =>
      AutoTrackingEnableFailure.alwaysPermissionRequired;
}

void main() {
  testWidgets('missing "Always" offers a way into the app settings',
      (tester) async {
    final original = GeolocatorPlatform.instance;
    addTearDown(() => GeolocatorPlatform.instance = original);
    final geo = _Geo();
    GeolocatorPlatform.instance = geo;
    SharedPreferences.setMockInitialValues(
        {kBackgroundDisclosureAcceptedPref: true});

    await tester.pumpWidget(ProviderScope(
      overrides: [autoTrackingEnabledProvider.overrideWith(_Notifier.new)],
      child: const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: AutoTrackingTile()),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(find.textContaining('choose "Always"'), findsOneWidget);
    await tester.tap(find.widgetWithText(SnackBarAction, 'SETTINGS'));
    await tester.pump();
    expect(geo.opened, 1);
  });
}
