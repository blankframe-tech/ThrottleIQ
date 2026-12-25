import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/i18n/locale_provider.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../l10n/app_localizations.dart';

/// Settings → Language.
///
/// "System default" is its own choice, not the same as "English": a rider
/// whose phone is already in Bangla should get Bangla without touching this
/// screen, and keep getting whatever their phone says later. Each language is
/// listed by its own name so a rider can find it from any UI language.
class SettingsLanguageSection extends ConsumerWidget {
  const SettingsLanguageSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.languageSection,
            style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: palette.textPrimary)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            boxShadow: context.panelShadow,
            color: palette.surface,
            borderRadius: BorderRadius.circular(context.shape.radiusMd),
            border: Border.all(color: palette.border),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<AppLocale>(
              key: const Key('language_dropdown'),
              value: ref.watch(localeProvider),
              isExpanded: true,
              dropdownColor: palette.surface,
              items: [
                for (final l in AppLocale.values)
                  DropdownMenuItem(
                    key: Key('language_${l.name}'),
                    value: l,
                    child: Text(
                        l.nativeName ??
                            '${l10n.languageSystemLabel} · ${l10n.languageSystemDescription}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 14, color: palette.textPrimary)),
                  ),
              ],
              onChanged: (l) {
                if (l != null) ref.read(localeProvider.notifier).setLocale(l);
              },
            ),
          ),
        ),
      ],
    );
  }
}
