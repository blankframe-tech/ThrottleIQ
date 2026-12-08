import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/theme/app_theme_style.dart';
import '../../../../core/theme/theme_style_provider.dart';
import '../../../../l10n/app_localizations.dart';

/// Settings → Advanced → Theme: one row per [AppThemeFamily], each with a
/// swatch of its own colors. Light / Dark / System stays in Settings →
/// Appearance and applies to the themes that have both.
class SettingsThemePicker extends ConsumerWidget {
  const SettingsThemePicker({super.key});

  static (String, String) _text(AppLocalizations l10n, AppThemeFamily f) =>
      switch (f) {
        AppThemeFamily.neo => (l10n.themeNeoLabel, l10n.themeNeoDescription),
        AppThemeFamily.classic => (
            l10n.themeClassicLabel,
            l10n.themeClassicDescription
          ),
        AppThemeFamily.retro => (
            l10n.themeRetroLabel,
            l10n.themeRetroDescription
          ),
        AppThemeFamily.nocturne => (
            l10n.themeNocturneLabel,
            l10n.themeNocturneDescription
          ),
        AppThemeFamily.editorial => (
            l10n.themeEditorialLabel,
            l10n.themeEditorialDescription
          ),
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final appearance = ref.watch(appearanceProvider);
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.themeSection,
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: palette.textPrimary)),
        const SizedBox(height: 4),
        Text(l10n.themeDescription,
            style: TextStyle(fontSize: 12, color: palette.textTertiary)),
        const SizedBox(height: 12),
        for (final family in AppThemeFamily.values) ...[
          _ThemeRow(
            key: Key('theme_${family.name}'),
            // Preview in the brightness the rider would actually get.
            preview: family.palette(appearance.brightness),
            text: _text(l10n, family),
            selected: appearance.family == family,
            onTap: () =>
                ref.read(appearanceProvider.notifier).setFamily(family),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _ThemeRow extends StatelessWidget {
  const _ThemeRow({
    super.key,
    required this.preview,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  final AppColorPalette preview;
  final (String, String) text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final radius = BorderRadius.circular(context.shape.radiusLg);
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: radius,
            border: Border.all(
                color: selected ? palette.primary : palette.border,
                width: selected ? 2 : 1),
          ),
          child: Row(
            children: [
              // The theme's own background with its accent on it.
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: preview.background,
                  borderRadius: BorderRadius.circular(context.shape.radiusMd),
                  border: Border.all(color: preview.border),
                ),
                alignment: Alignment.center,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                      color: preview.primary, shape: BoxShape.circle),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(text.$1,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: palette.textPrimary)),
                    const SizedBox(height: 2),
                    Text(text.$2,
                        style: TextStyle(
                            fontSize: 12, color: palette.textSecondary)),
                  ],
                ),
              ),
              if (selected)
                Icon(Icons.check_circle, color: palette.primary, size: 22),
            ],
          ),
        ),
      ),
    );
  }
}
