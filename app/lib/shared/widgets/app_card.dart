import 'package:flutter/material.dart';
import '../../core/theme/app_theme_context.dart';
import '../../core/constants/app_dimensions.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? color;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(context.shape.radiusXl);
    final hardShadow = context.shape.hardShadow;
    return Container(
      // Fill, border and hard shadow share one decoration: a blur-less shadow
      // painted by a widget behind the fill would cover it (issues §74).
      decoration: BoxDecoration(
        color: color ?? context.palette.surface,
        borderRadius: radius,
        border: Border.all(
            color: context.palette.border, width: hardShadow ? 2 : 1),
        boxShadow: hardShadow
            ? [
                BoxShadow(
                    color: context.palette.border, offset: const Offset(4, 4))
              ]
            : null,
      ),
      // Transparent Material so InkWell still has somewhere to paint its
      // splash, above the decoration rather than beneath it.
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: padding ?? const EdgeInsets.all(AppDimensions.paddingMd),
            child: child,
          ),
        ),
      ),
    );
  }
}
