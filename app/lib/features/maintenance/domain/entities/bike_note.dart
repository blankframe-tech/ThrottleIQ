/// A free-text note or a to-do on one bike (schema v33), with an optional
/// ৳ cost. A note with a cost, or a done to-do with a cost, counts as
/// "Other" spend in the Money card and the PDF.
class BikeNote {
  final String id;
  final String bikeId;
  final bool isTodo;
  final String text;
  final bool done;
  final double? cost;
  final bool pinned;
  final DateTime createdAt;

  const BikeNote({
    required this.id,
    required this.bikeId,
    required this.isTodo,
    required this.text,
    this.done = false,
    this.cost,
    this.pinned = false,
    required this.createdAt,
  });

  /// Whether this entry's cost is money actually spent.
  bool get counted => cost != null && cost! > 0 && (!isTodo || done);

  /// Shown on the maintenance page: pinned items and open to-dos.
  bool get showOnCard => pinned || (isTodo && !done);

  factory BikeNote.fromMap(Map<String, dynamic> m) => BikeNote(
        id: m['id'] as String,
        bikeId: m['bike_id'] as String,
        isTodo: m['kind'] == 'todo',
        text: m['text'] as String,
        done: m['done'] == 1,
        cost: (m['cost'] as num?)?.toDouble(),
        pinned: m['pinned'] == 1,
        createdAt:
            DateTime.tryParse(m['created_at'] as String? ?? '') ?? DateTime(0),
      );

  /// The row for [BikeNotesDao.upsert] (it stamps `updated_at`/`synced`).
  Map<String, dynamic> toMap(String userId) => {
        'id': id,
        'user_id': userId,
        'bike_id': bikeId,
        'kind': isTodo ? 'todo' : 'note',
        'text': text,
        'done': done ? 1 : 0,
        'cost': cost,
        'pinned': pinned ? 1 : 0,
        'created_at': createdAt.toUtc().toIso8601String(),
      };

  BikeNote copyWith({
    String? text,
    bool? done,
    Object? cost = _keep,
    bool? pinned,
    bool? isTodo,
  }) =>
      BikeNote(
        id: id,
        bikeId: bikeId,
        isTodo: isTodo ?? this.isTodo,
        text: text ?? this.text,
        done: done ?? this.done,
        cost: identical(cost, _keep) ? this.cost : cost as double?,
        pinned: pinned ?? this.pinned,
        createdAt: createdAt,
      );
}

const Object _keep = Object();
