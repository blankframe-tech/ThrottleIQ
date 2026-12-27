import 'dart:async';
import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/cloud/firebase_providers.dart';
import '../../../../core/cloud/write_ack.dart';
import '../../../ride/domain/entities/ride_entity.dart';
import '../../domain/entities/shared_ride_entity.dart';

/// What a shared ride link shows: the ride picture's own content, plus the
/// photos when the ride is posted publicly.
typedef RideLinkData = ({
  RideEntity ride,
  int score,
  List<LatLng> route,
  List<String> photoUrls,
});

final rideLinkRepositoryProvider =
    Provider((ref) => RideLinkRepository(ref.watch(firestoreProvider)));

/// `rideLinks/{rideId}`: readable by anyone who has the link, signed in or
/// not, so it holds no name, no bike and no coordinates. The route is its
/// shape only.
class RideLinkRepository {
  const RideLinkRepository(this._firestore);

  final FirebaseFirestore _firestore;

  static const String collection = 'rideLinks';
  static const int _size = 1000;
  static const int _maxPoints = 300;

  DocumentReference<Map<String, dynamic>> _ref(String rideId) =>
      _firestore.collection(collection).doc(rideId);

  /// Makes the link for [ride] work. [route] must already be trimmed. Offline
  /// the write waits on the phone, and the link works once it is sent.
  Future<void> save(
    RideEntity ride, {
    required List<LatLng> route,
    required int score,
  }) async {
    List<String>? photos;
    try {
      photos = _publicPhotos((await _firestore
              .collection('rides')
              .doc(ride.id)
              .get()
              .timeout(const Duration(seconds: 4)))
          .data());
    } on Exception {
      // Offline: leave the photos the link already has.
    }
    await ackOrQueued(
      _ref(ride.id).set({
        'userId': ride.userId,
        'startTime': Timestamp.fromDate(ride.startTime),
        'distanceM': ride.distanceM,
        'durationSeconds': ride.durationSeconds ?? 0,
        'movingSeconds': ride.movingSeconds ?? 0,
        'avgSpeedMs': ride.avgSpeedMs ?? 0,
        'score': score,
        'route': encodeRouteShape(route),
        if (photos != null) 'photoUrls': photos,
      }, SetOptions(merge: true)),
      timeout: const Duration(seconds: 6),
    );
  }

  static List<String> _publicPhotos(Map<String, dynamic>? post) =>
      post?['audience'] == 'public'
          ? normalizeRidePhotoUrls([
              for (final u in (post?['photoUrls'] as List?) ?? const [])
                if (u is String) u
            ])
          : const [];

  /// Brings an existing link's photos in line with the ride's post. Does
  /// nothing when the ride was never shared by link.
  Future<void> syncPhotos(String rideId) async {
    final post = await _firestore.collection('rides').doc(rideId).get();
    try {
      await ackOrQueued(
          _ref(rideId).update({'photoUrls': _publicPhotos(post.data())}));
    } on FirebaseException catch (e) {
      // A missing doc is `not-found`, or `permission-denied` from the rules.
      if (e.code != 'not-found' && e.code != 'permission-denied') rethrow;
    }
  }

  Future<void> delete(String rideId) => ackOrQueued(_ref(rideId).delete());

  Future<RideLinkData?> get(String rideId) async {
    final data = (await _ref(rideId).get()).data();
    final start = data?['startTime'];
    if (data == null || start is! Timestamp) return null;
    num n(String key) => data[key] is num ? data[key] as num : 0;
    return (
      ride: RideEntity(
        id: rideId,
        userId: '',
        bikeId: '',
        startTime: start.toDate(),
        distanceM: n('distanceM').toDouble(),
        durationSeconds: n('durationSeconds').toInt(),
        movingSeconds: n('movingSeconds').toInt(),
        avgSpeedMs: n('avgSpeedMs').toDouble(),
      ),
      score: n('score').toInt(),
      route: decodeRouteShape(data['route']),
      photoUrls: normalizeRidePhotoUrls([
        for (final u in (data['photoUrls'] as List?) ?? const [])
          if (u is String) u
      ]),
    );
  }

  /// [route] as `[x0, y0, x1, y1, …]` in a 1000 × 1000 box, north up, with its
  /// proportions kept. Where on earth it was can't be read back from it.
  static List<int> encodeRouteShape(List<LatLng> route) {
    if (route.length < 2) return const [];
    // A degree of longitude is shorter than one of latitude.
    final k = math.cos(route.first.latitude * math.pi / 180);
    final step = math.max(1, (route.length / _maxPoints).ceil());
    final kept = [
      for (var i = 0; i < route.length - 1; i += step) route[i],
      route.last,
    ];
    final xs = [for (final p in kept) p.longitude * k];
    final ys = [for (final p in kept) -p.latitude];
    final minX = xs.reduce(math.min), minY = ys.reduce(math.min);
    final span =
        math.max(xs.reduce(math.max) - minX, ys.reduce(math.max) - minY);
    if (span <= 0) return const [];
    return [
      for (var i = 0; i < kept.length; i++) ...[
        ((xs[i] - minX) / span * _size).round(),
        ((ys[i] - minY) / span * _size).round(),
      ],
    ];
  }

  /// The shape as points around 0°, 0°, which the ride picture's painter draws
  /// in the same proportions.
  static List<LatLng> decodeRouteShape(Object? raw) {
    if (raw is! List || raw.any((v) => v is! num)) return const [];
    final v = raw.cast<num>();
    double degrees(num n) => n.clamp(0, _size) / 1e5;
    return [
      for (var i = 0; i + 1 < v.length; i += 2)
        LatLng(-degrees(v[i + 1]), degrees(v[i])),
    ];
  }
}
