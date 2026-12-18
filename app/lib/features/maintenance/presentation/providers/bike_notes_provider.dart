import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/database/daos/bike_notes_dao.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../domain/entities/bike_note.dart';

final _dao = BikeNotesDao();
const _uuid = Uuid();

/// One bike's notes and to-dos, pinned first. Rows upload with the next
/// SyncManager cycle.
final bikeNotesProvider =
    AsyncNotifierProvider.family<BikeNotesNotifier, List<BikeNote>, String>(
        BikeNotesNotifier.new);

class BikeNotesNotifier extends FamilyAsyncNotifier<List<BikeNote>, String> {
  @override
  Future<List<BikeNote>> build(String bikeId) async =>
      (await _dao.getForBike(bikeId)).map(BikeNote.fromMap).toList();

  /// Inserts or rewrites [note].
  Future<void> save(BikeNote note) async {
    final uid = ref.read(currentUserProvider)?.uid;
    if (uid == null) return;
    await _dao.upsert(note.toMap(uid));
    ref.invalidateSelf();
  }

  Future<void> add({
    required bool isTodo,
    required String text,
    double? cost,
    bool pinned = false,
  }) =>
      save(BikeNote(
        id: _uuid.v4(),
        bikeId: arg,
        isTodo: isTodo,
        text: text,
        cost: cost,
        pinned: pinned,
        createdAt: DateTime.now(),
      ));

  Future<void> delete(String id) async {
    await _dao.delete(id);
    ref.invalidateSelf();
  }
}
