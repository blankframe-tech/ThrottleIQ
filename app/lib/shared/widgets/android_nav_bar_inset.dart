import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Set by full-screen dark views ([DarkNavBarStrip]) while they are shown, so
/// the strip under them isn't a light band.
final ValueNotifier<Color?> androidNavBarColorOverride = ValueNotifier(null);

/// Keeps every screen, sheet and dialog above Android's navigation bar.
///
/// Android 15+ forces edge-to-edge, and a modal sheet (even with useSafeArea)
/// or a scroll view with its own padding then puts its last button under a
/// 3-button bar. Sits in `MaterialApp.builder`, above the Navigator, so it
/// covers them all; SafeArea consumes the padding, so inner SafeAreas don't
/// add it twice, and it drops to zero while the keyboard is up.
class AndroidNavBarInset extends StatelessWidget {
  final Color color;
  final Widget child;

  const AndroidNavBarInset({
    super.key,
    required this.color,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (defaultTargetPlatform != TargetPlatform.android) return child;
    final inset = MediaQuery.paddingOf(context).bottom > 0;
    return ValueListenableBuilder<Color?>(
      valueListenable: androidNavBarColorOverride,
      // The same widgets with or without an inset: a changing tree would
      // rebuild the whole app under it.
      builder: (context, override, child) {
        final strip = override ?? color;
        final dark =
            ThemeData.estimateBrightnessForColor(strip) == Brightness.dark;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: inset
              ? SystemUiOverlayStyle(
                  systemNavigationBarColor: strip,
                  systemNavigationBarIconBrightness:
                      dark ? Brightness.light : Brightness.dark,
                )
              : const SystemUiOverlayStyle(),
          child: ColoredBox(color: strip, child: child),
        );
      },
      child: SafeArea(top: false, left: false, right: false, child: child),
    );
  }
}

/// Turns the strip under the navigation bar black while [child] is shown.
class DarkNavBarStrip extends StatefulWidget {
  final Widget child;

  const DarkNavBarStrip({super.key, required this.child});

  @override
  State<DarkNavBarStrip> createState() => _DarkNavBarStripState();
}

class _DarkNavBarStripState extends State<DarkNavBarStrip> {
  @override
  void initState() {
    super.initState();
    _set(Colors.black);
  }

  @override
  void dispose() {
    _set(null);
    super.dispose();
  }

  // After the frame: the strip is an ancestor, which can't rebuild mid-build.
  void _set(Color? color) => WidgetsBinding.instance
      .addPostFrameCallback((_) => androidNavBarColorOverride.value = color);

  @override
  Widget build(BuildContext context) => widget.child;
}
