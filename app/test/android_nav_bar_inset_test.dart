import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/l10n/app_localizations.dart';
import 'package:throttleiq/features/social/presentation/widgets/share_group_ride_code_sheet.dart';
import 'package:throttleiq/shared/widgets/android_nav_bar_inset.dart';

void main() {
  testWidgets('sheet buttons stay above a 48dp navigation bar', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 800);
    tester.view.padding = const FakeViewPadding(bottom: 48);
    tester.view.viewPadding = const FakeViewPadding(bottom: 48);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.build(AppAppearance.defaultAppearance),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) =>
          AndroidNavBarInset(color: Colors.black, child: child!),
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => ShareGroupRideCodeSheet.show(context,
              code: 'ABC123', rideName: 'Ride'),
          child: const Text('open'),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(tester.getRect(find.byType(FilledButton)).bottom,
        lessThanOrEqualTo(800 - 48));
  });

  testWidgets('a dark view darkens the strip, and insets keep app state',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 800);
    addTearDown(tester.view.reset);
    var builds = 0;

    await tester.pumpWidget(MaterialApp(
      builder: (context, child) =>
          AndroidNavBarInset(color: Colors.white, child: child!),
      home: DarkNavBarStrip(child: _Counter(onInit: () => builds++)),
    ));
    await tester.pump();
    expect(tester.widget<ColoredBox>(_strip).color, Colors.black);

    // The keyboard or a gesture-bar change flips the inset on and off.
    for (final bottom in [48.0, 0.0]) {
      tester.view.padding = FakeViewPadding(bottom: bottom);
      tester.view.viewPadding = FakeViewPadding(bottom: bottom);
      await tester.pump();
    }
    expect(builds, 1);

    await tester.pumpWidget(MaterialApp(
      builder: (context, child) =>
          AndroidNavBarInset(color: Colors.white, child: child!),
      home: const SizedBox(),
    ));
    await tester.pump();
    expect(tester.widget<ColoredBox>(_strip).color, Colors.white);
  });
}

// The inset's own box is the outermost one under it.
final _strip = find
    .descendant(
        of: find.byType(AndroidNavBarInset), matching: find.byType(ColoredBox))
    .first;

class _Counter extends StatefulWidget {
  final VoidCallback onInit;
  const _Counter({required this.onInit});

  @override
  State<_Counter> createState() => _CounterState();
}

class _CounterState extends State<_Counter> {
  @override
  void initState() {
    super.initState();
    widget.onInit();
  }

  @override
  Widget build(BuildContext context) => const SizedBox();
}
