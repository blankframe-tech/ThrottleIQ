import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/chat/presentation/screens/chat_room_screen.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';

void main() {
  final en = AppLocalizationsEn();
  final now = DateTime(2026, 12, 22, 18);

  test('today shows the time only', () {
    expect(chatMessageTime(DateTime(2026, 12, 22, 17, 30), en, now: now),
        isNot(contains('Dec')));
  });

  test('an older message carries its date, and the year when it differs', () {
    final sameYear =
        chatMessageTime(DateTime(2026, 12, 1, 17, 30), en, now: now);
    expect(sameYear, contains('1 Dec'));
    expect(sameYear, isNot(contains('2026')));
    expect(chatMessageTime(DateTime(2025, 12, 22, 17, 30), en, now: now),
        contains('22 Dec 2025'));
  });
}
