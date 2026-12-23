import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:throttleiq/features/chat/presentation/screens/chat_room_screen.dart';

void main() {
  setUpAll(initializeDateFormatting);

  final now = DateTime(2026, 12, 22, 18);

  test('today shows the time only', () {
    expect(chatMessageTime(DateTime(2026, 12, 22, 17, 30), now: now),
        isNot(contains('Dec')));
  });

  test('an older message carries its date, and the year when it differs', () {
    final sameYear = chatMessageTime(DateTime(2026, 12, 1, 17, 30), now: now);
    expect(sameYear, contains('1 Dec'));
    expect(sameYear, isNot(contains('2026')));
    expect(chatMessageTime(DateTime(2025, 12, 22, 17, 30), now: now),
        contains('22 Dec 2025'));
  });
}
