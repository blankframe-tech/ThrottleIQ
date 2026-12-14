import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/theme/app_theme_style.dart';
import '../../../../core/theme/theme_style_provider.dart';
import '../../../../l10n/app_localizations.dart';

/// Settings → Appearance: a dropdown of [AppThemeFamily]. The theme decides
/// light or dark; there is no separate brightness setting.
class SettingsAppearanceSection extends ConsumerWidget {
  const SettingsAppearanceSection({super.key});

  static String _label(AppLocalizations l10n, AppThemeFamily f) => switch (f) {
        AppThemeFamily.darkClassic => l10n.themeDarkClassicLabel,
        AppThemeFamily.neoWhite => l10n.themeNeoWhiteLabel,
        AppThemeFamily.neoDark => l10n.themeNeoDarkLabel,
        AppThemeFamily.retro => l10n.themeRetroWhiteLabel,
        AppThemeFamily.editorial => l10n.themeWhiteEditorialLabel,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final family = ref.watch(appearanceProvider).family;
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.appearanceSection,
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: palette.textPrimary)),
        const SizedBox(height: 12),
        Text(l10n.themeSection,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: palette.textSecondary)),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            boxShadow: context.panelShadow,
            color: palette.surface,
            borderRadius: BorderRadius.circular(context.shape.radiusMd),
            border: Border.all(color: palette.border),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<AppThemeFamily>(
              key: const Key('theme_dropdown'),
              value: family,
              isExpanded: true,
              dropdownColor: palette.surface,
              items: [
                for (final f in AppThemeFamily.values)
                  DropdownMenuItem(
                    key: Key('theme_${f.name}'),
                    value: f,
                    child: Row(
                      children: [
                        _Swatch(f.palette),
                        const SizedBox(width: 12),
                        Text(_label(l10n, f),
                            style: TextStyle(
                                fontSize: 14, color: palette.textPrimary)),
                      ],
                    ),
                  ),
              ],
              onChanged: (f) {
                if (f != null) {
                  ref.read(appearanceProvider.notifier).setFamily(f);
                }
              },
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(l10n.themeDescription,
            style: TextStyle(fontSize: 12, color: palette.textTertiary)),
      ],
    );
  }
}

/// The theme's own background with its accent on it.
class _Swatch extends StatelessWidget {
  const _Swatch(this.preview);

  final AppColorPalette preview;

  @override
  Widget build(BuildContext context) => Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: preview.background,
          borderRadius: BorderRadius.circular(context.shape.radiusSm),
          border: Border.all(color: preview.border),
        ),
        alignment: Alignment.center,
        child: Container(
          width: 12,
          height: 12,
          decoration:
              BoxDecoration(color: preview.primary, shape: BoxShape.circle),
        ),
      );
}
