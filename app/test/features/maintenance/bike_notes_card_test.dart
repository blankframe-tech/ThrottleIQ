import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/maintenance/domain/entities/bike_note.dart';
import 'package:throttleiq/features/maintenance/presentation/providers/bike_notes_provider.dart';
import 'package:throttleiq/features/maintenance/presentation/widgets/bike_notes_card.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

/// In-memory stand-in for the DAO-backed notifier.
class _FakeNotes extends BikeNotesNotifier {
  _FakeNotes(this.items);
  final List<BikeNote> items;

  @override
  Future<List<BikeNote>> build(String bikeId) async => List.of(items);

  @override
  Future<void> save(BikeNote note) async {
    final i = items.indexWhere((n) => n.id == note.id);
    i < 0 ? items.add(note) : items[i] = note;
    state = AsyncData(List.of(items));
  }

  @override
  Future<void> delete(String id) async {
    items.removeWhere((n) => n.id == id);
    state = AsyncData(List.of(items));
  }
}

void main() {
  BikeNote n(String id, String text,
          {bool todo = false, bool done = false, bool pinned = false}) =>
      BikeNote(
          id: id,
          bikeId: 'b1',
          isTodo: todo,
          text: text,
          done: done,
          pinned: pinned,
          createdAt: DateTime(2026, 9, 1));

  Future<_FakeNotes> pump(WidgetTester tester, List<BikeNote> items) async {
    final fake = _FakeNotes(items);
    await tester.pumpWidget(ProviderScope(
      overrides: [bikeNotesProvider.overrideWith(() => fake)],
      child: const MaterialApp(
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: [Locale('en')],
        home: Scaffold(body: BikeNotesCard(bikeId: 'b1')),
      ),
    ));
    await tester.pumpAndSettle();
    return fake;
  }

  testWidgets('shows pinned notes and open to-dos only', (tester) async {
    await pump(tester, [
      n('1', 'Pinned note', pinned: true),
      n('2', 'Buy a chain', todo: true),
      n('3', 'Plain note'),
      n('4', 'Finished job', todo: true, done: true),
    ]);
    expect(find.text('Pinned note'), findsOneWidget);
    expect(find.text('Buy a chain'), findsOneWidget);
    expect(find.text('Plain note'), findsNothing);
    expect(find.text('Finished job'), findsNothing);
  });

  testWidgets('ticking a to-do removes it from the card', (tester) async {
    final fake = await pump(tester, [n('2', 'Buy a chain', todo: true)]);
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    expect(fake.items.single.done, isTrue);
    expect(find.text('Buy a chain'), findsNothing);
  });

  testWidgets('the sheet adds a costed to-do', (tester) async {
    final fake = await pump(tester, []);
    await tester.tap(find.text('All notes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('To-do').last);
    await tester.enterText(find.byKey(const Key('bikeNoteText')), 'New tyre');
    await tester.enterText(find.byKey(const Key('bikeNoteCost')), '4500');
    await tester.tap(find.byKey(const Key('bikeNoteSubmit')));
    await tester.pumpAndSettle();
    expect(fake.items.single.text, 'New tyre');
    expect(fake.items.single.isTodo, isTrue);
    expect(fake.items.single.cost, 4500);
  });
}
