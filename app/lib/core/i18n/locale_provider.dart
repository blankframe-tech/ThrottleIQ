import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/error_reporter.dart';

const _prefsKey = 'locale';

/// The rider's language choice.
///
/// [system] is deliberately distinct from [english]: "follow the phone" and
/// "pin to English" look identical on an English handset but diverge the
/// moment the rider switches their phone to Bangla, and we want that switch
/// to carry through unless they explicitly opted out of it.
enum AppLocale {
  system(null, null, 'en-US'),
  // First language = the fallback for phones in a language we don't have.
  english('en', 'English', 'en-US'),
  bangla('bn', 'বাংলা', 'bn-BD'),
  spanish('es', 'Español', 'es-ES'),
  hindi('hi', 'हिन्दी', 'hi-IN'),
  indonesian('id', 'Bahasa Indonesia', 'id-ID'),
  japanese('ja', '日本語', 'ja-JP'),
  german('de', 'Deutsch', 'de-DE'),
  french('fr', 'Français', 'fr-FR'),
  italian('it', 'Italiano', 'it-IT'),
  nepali('ne', 'नेपाली', 'ne-NP'),
  dutch('nl', 'Nederlands', 'nl-NL'),
  portuguese('pt', 'Português (Brasil)', 'pt-BR'),
  swedish('sv', 'Svenska', 'sv-SE'),
  tamil('ta', 'தமிழ்', 'ta-IN'),
  telugu('te', 'తెలుగు', 'te-IN'),
  thai('th', 'ไทย', 'th-TH'),
  urdu('ur', 'اردو', 'ur-PK'),
  vietnamese('vi', 'Tiếng Việt', 'vi-VN');

  const AppLocale(this.code, this.nativeName, this.speechTag);

  /// ISO language code, also the saved preference; `null` for [system].
  final String? code;

  /// The language's name in that language, the same in every UI language.
  final String? nativeName;

  /// Voice for the spoken ride coach.
  final String speechTag;

  /// The [Locale] to hand [WidgetsApp.locale], or `null` to defer to the
  /// platform (which then resolves against [appSupportedLocales]).
  Locale? get toLocale => code == null ? null : Locale(code!);

  /// The language with [code]; `null` when this build doesn't have it.
  static AppLocale? forCode(String? code) =>
      values.where((l) => l.code != null && l.code == code).firstOrNull;

  // Null (never chosen) and a language written by a future version both follow
  // the phone: better than falling back to English.
  static AppLocale _fromPrefs(String? value) =>
      forCode(value) ?? AppLocale.system;
}

/// Every language the app ships, English first: Flutter falls back to the
/// first entry. Not `AppLocalizations.supportedLocales`, which is alphabetical
/// and would hand Bangla to every unsupported phone.
final List<Locale> appSupportedLocales = [
  for (final l in AppLocale.values)
    if (l.toLocale case final locale?) locale,
];

/// Persisted language preference. Defaults to [AppLocale.system] until a saved
/// choice loads from [SharedPreferences] — same shape as
/// `theme_style_provider.dart`, including the `mounted` guard after the await.
/// A failing preferences store never throws out of here (#39): a failed read
/// keeps the default, a failed write keeps the in-memory choice.
class LocaleNotifier extends StateNotifier<AppLocale> {
  LocaleNotifier(
      {Future<SharedPreferences> Function() prefs =
          SharedPreferences.getInstance})
      : _prefs = prefs,
        super(AppLocale.system) {
    _loadPersisted();
  }

  final Future<SharedPreferences> Function() _prefs;

  Future<void> _loadPersisted() async {
    try {
      final prefs = await _prefs();
      if (!mounted) return; // disposed while the read was in flight
      final saved = AppLocale._fromPrefs(prefs.getString(_prefsKey));
      if (saved != state) state = saved;
    } catch (e, st) {
      reportSilently(e, st, where: 'locale.load');
    }
  }

  Future<void> setLocale(AppLocale locale) async {
    if (locale == state) return;
    state = locale;
    try {
      final prefs = await _prefs();
      await prefs.setString(_prefsKey, locale.code ?? 'system');
    } catch (e, st) {
      reportSilently(e, st, where: 'locale.save');
    }
  }
}

final localeProvider =
    StateNotifierProvider<LocaleNotifier, AppLocale>((ref) => LocaleNotifier());

/// The resolved locale for `MaterialApp.router`'s `locale:` — `null` means
/// "follow the system", which is what [WidgetsApp] already does when the field
/// is omitted.
final appLocaleProvider = Provider<Locale?>(
  (ref) => ref.watch(localeProvider).toLocale,
);

/// The saved language as a [Locale] (`null` = follow the phone), read straight
/// from preferences for code that has neither a `ref` nor a `BuildContext` —
/// a notification, say. See `l10n_lookup.dart`.
Future<Locale?> readSavedLocale() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    return AppLocale._fromPrefs(prefs.getString(_prefsKey)).toLocale;
  } catch (e, st) {
    reportSilently(e, st, where: 'locale.readSaved');
    return null;
  }
}
