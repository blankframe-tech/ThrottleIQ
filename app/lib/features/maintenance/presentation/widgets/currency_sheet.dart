import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/country_currencies.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/currency.dart';
import '../../../../core/services/phone_country.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/formatters/money.dart';
import '../../../../shared/widgets/editorial.dart';

/// "PHP (₱)", or just "KWD" where the code is the symbol.
String currencyLabel(String currency) {
  final symbol = currencySymbol(currency);
  return symbol == currency ? currency : '$currency ($symbol)';
}

/// Every currency, the one in use and the local one first.
class CurrencySheet extends ConsumerWidget {
  const CurrencySheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: context.palette.surface,
        builder: (_) => const CurrencySheet(),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final current = ref.watch(currencyProvider);
    final local =
        currencyOfCountry(ref.watch(phoneCountryProvider).valueOrNull);
    final all = {current, if (local != null) local, ...currencyCountries.keys};
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.7,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.currencyTitle, style: display(context, 18)),
                  const SizedBox(height: 4),
                  Text(l10n.currencyHint,
                      style: TextStyle(
                          fontSize: 12, color: context.palette.textSecondary)),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  for (final c in all)
                    ListTile(
                      key: Key('currency_$c'),
                      dense: true,
                      title: Text(currencyLabel(c)),
                      selected: c == current,
                      trailing: c == current ? const Icon(Icons.check) : null,
                      onTap: () {
                        ref.read(currencyProvider.notifier).set(c);
                        Navigator.of(context).pop();
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
