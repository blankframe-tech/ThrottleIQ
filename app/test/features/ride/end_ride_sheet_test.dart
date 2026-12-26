import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:throttleiq/features/ride/presentation/widgets/end_ride_sheet.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

/// The end-ride sheet (grill §3.1.1). What matters is that a ride
/// can't be ended by a tap, and that the share toggle's state reaches the
/// caller. Same ticker note as hold_to_start_button_test.dart: pump once
/// after pointer-down before any timed pump.
void main() {
  late EndRideChoice? result;
  late bool closed;

  Future<void> openSheet(WidgetTester tester,
      {Map<String, Object> prefs = const {}, DateTime? stoppedAt}) async {
    closed = false;
    result = null;
    SharedPreferences.setMockInitialValues(prefs);
    await tester.pumpWidget(ProviderScope(
        child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await showEndRideSheet(context, stoppedAt: stoppedAt);
              closed = true;
            },
            child: const Text('open'),
          ),
        ),
      ),
    )));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> hold(WidgetTester tester, Duration d) async {
    final g = await tester.startGesture(
        tester.getCenter(find.byKey(const Key('holdToEndButton'))));
    await tester.pump();
    await tester.pump(d);
    await g.up();
    await tester.pumpAndSettle();
  }

  testWidgets('controls meet the glove-size floor', (tester) async {
    await openSheet(tester);
    expect(tester.getSize(find.byKey(const Key('holdToEndButton'))).height,
        greaterThanOrEqualTo(72));
    expect(tester.getSize(find.byKey(const Key('endRideShareToggle'))).height,
        greaterThanOrEqualTo(56));
    expect(
        tester
            .getSize(find.widgetWithText(OutlinedButton, 'Keep riding'))
            .height,
        greaterThanOrEqualTo(56));
  });

  testWidgets('a tap does not end the ride', (tester) async {
    await openSheet(tester);
    await tester.tap(find.byKey(const Key('holdToEndButton')));
    await tester.pumpAndSettle();
    expect(closed, isFalse);
    expect(find.text('Hold to end ride'), findsOneWidget);
  });

  testWidgets('a short hold unwinds without ending', (tester) async {
    await openSheet(tester);
    await hold(tester, const Duration(milliseconds: 600));
    expect(closed, isFalse);
  });

  testWidgets('a full hold ends the ride without sharing', (tester) async {
    await openSheet(tester);
    await hold(tester, const Duration(milliseconds: 1300));
    expect(closed, isTrue);
    expect(result?.share, isFalse);
  });

  testWidgets('share toggle is carried through', (tester) async {
    await openSheet(tester);
    await tester.tap(find.byKey(const Key('endRideShareToggle')));
    await tester.pump();
    await hold(tester, const Duration(milliseconds: 1300));
    expect(result?.share, isTrue);
  });

  testWidgets('a screen reader hears whether each switch is on',
      (tester) async {
    final semantics = tester.ensureSemantics();
    await openSheet(tester,
        stoppedAt: DateTime.now().subtract(const Duration(minutes: 47)));
    row(String key) => tester.getSemantics(find.byKey(Key(key)));
    expect(row('endRideCutToggle'),
        isSemantics(isToggled: true, hasTapAction: true));
    expect(row('endRideCutToggle').label, contains('47 min'));
    expect(row('endRideShareToggle'),
        isSemantics(isToggled: false, hasTapAction: true));
    await tester.tap(find.byKey(const Key('endRideShareToggle')));
    await tester.pump();
    expect(row('endRideShareToggle'), isSemantics(isToggled: true));
    semantics.dispose();
  });

  testWidgets('Keep riding closes with no choice', (tester) async {
    await openSheet(tester);
    await tester.tap(find.text('Keep riding'));
    await tester.pumpAndSettle();
    expect(closed, isTrue);
    expect(result, isNull);
  });

  // Sharing posts to the social feed, so riders with social turned off
  // (Settings → Your ThrottleIQ) aren't offered it.
  testWidgets('no share toggle when social is off', (tester) async {
    await openSheet(tester, prefs: {'module_community': 'forumsOnly'});
    expect(find.byKey(const Key('endRideShareToggle')), findsNothing);
    expect(find.byKey(const Key('holdToEndButton')), findsOneWidget);
  });

  testWidgets('no cut toggle for a ride still moving', (tester) async {
    await openSheet(tester);
    expect(find.byKey(const Key('endRideCutToggle')), findsNothing);
    await hold(tester, const Duration(milliseconds: 1400));
    expect(result!.endAt, isNull);
  });

  testWidgets('a forgotten ride is cut back by default, and can be kept',
      (tester) async {
    final stoppedAt = DateTime.now().subtract(const Duration(minutes: 47));
    await openSheet(tester, stoppedAt: stoppedAt);
    expect(find.byKey(const Key('endRideCutToggle')), findsOneWidget);
    expect(find.textContaining('47 min'), findsOneWidget);
    await hold(tester, const Duration(milliseconds: 1400));
    expect(result!.endAt, stoppedAt);

    await openSheet(tester, stoppedAt: stoppedAt);
    await tester.tap(find.byKey(const Key('endRideCutToggle')));
    await tester.pump();
    await hold(tester, const Duration(milliseconds: 1400));
    expect(result!.endAt, isNull);
  });
}
