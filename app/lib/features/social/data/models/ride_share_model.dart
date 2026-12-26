import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

import '../../../../core/utils/num_cast.dart';
import '../../../../core/utils/ride_speed_invariant.dart';
import '../../domain/entities/shared_ride_entity.dart';

/// Accepts a Firestore Timestamp (has toDate()), a DateTime, or an ISO
/// string — Firestore SDKs and local fixtures disagree on the shape.
DateTime _parseDate(dynamic value) {
  if (value == null) return DateTime.now();
  if (value is DateTime) return value;
  if (value is String) return DateTime.tryParse(value) ?? DateTime.now();
  try {
    return (value as dynamic).toDate() as DateTime;
  } catch (_) {
    return DateTime.now();
  }
}

class RideShareModel {
  final String id;
  final String userId;
  final String userName;
  final String userPhotoUrl;
  final String bikeId;
  final String bikeName;
  final String bikeType;
  final DateTime rideDate;
  final double distanceKm;
  final int durationSeconds;
  final int? movingSeconds;
  final double maxSpeedKmh;
  final List<LatLng> polyline;
  final String? mapSnapshotUrl;
  final int comments;
  final DateTime createdAt;
  final String audience;
  final List<String> allowedUserIds;
  final String? routeId;

  /// Up to [kMaxRidePhotos] rider photos. Written to Firestore as `photoUrls`,
  /// with the first one mirrored into the legacy `photoUrl` field — see
  /// [toFirestore].
  final List<String> photoUrls;

  final String? caption;
  final int upvotes;
  final int downvotes;
  final int? myVote;

  /// See [SharedRideEntity.hardBrakeCount] — null (all three together) on a
  /// ride shared before riding-score sharing existed.
  final int? hardBrakeCount;
  final int? rapidAccelCount;
  final int? highJerkCount;

  RideShareModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userPhotoUrl,
    required this.bikeId,
    required this.bikeName,
    required this.bikeType,
    required this.rideDate,
    required this.distanceKm,
    required this.durationSeconds,
    this.movingSeconds,
    required double maxSpeedKmh,
    required this.polyline,
    this.mapSnapshotUrl,
    this.comments = 0,
    required this.createdAt,
    this.audience = 'public',
    this.allowedUserIds = const [],
    this.routeId,
    this.photoUrls = const [],
    this.caption,
    this.upvotes = 0,
    this.downvotes = 0,
    this.myVote,
    this.hardBrakeCount,
    this.rapidAccelCount,
    this.highJerkCount,
  }) : maxSpeedKmh = RideSpeedInvariant.reconcileFromDistance(
          distanceKm: distanceKm,
          durationSeconds: durationSeconds,
          rawMaxSpeedKmh: maxSpeedKmh,
        );

  /// The lead photo, or null — also what gets written to the legacy
  /// `photoUrl` field.
  String? get photoUrl => photoUrls.isEmpty ? null : photoUrls.first;

  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'userPhotoUrl': userPhotoUrl,
      'bikeId': bikeId,
      'bikeName': bikeName,
      'bikeType': bikeType,
      'rideDate': rideDate,
      'distanceKm': distanceKm,
      'durationSeconds': durationSeconds,
      // Never above the duration (each is rounded on its own): the rules
      // refuse that.
      if (movingSeconds case final m?)
        'movingSeconds': math.min(m, durationSeconds),
      'maxSpeedKmh': maxSpeedKmh,
      'polyline': polyline
          .map((point) => {'lat': point.latitude, 'lng': point.longitude})
          .toList(),
      'mapSnapshotUrl': mapSnapshotUrl,
      'comments': comments,
      'createdAt': createdAt,
      'audience': audience,
      'allowedUserIds': allowedUserIds,
      'routeId': routeId,
      'photoUrls': photoUrls,
      // Legacy mirror: app builds shipped before multi-photo support only read
      // `photoUrl`, so a ride shared from a new build still shows its lead
      // photo there instead of appearing photo-less. Never read back when
      // `photoUrls` is present (see [fromFirestore]), so the two can't
      // double-count the same image.
      'photoUrl': photoUrl,
      'caption': caption,
      'upvotes': upvotes,
      'downvotes': downvotes,
      'hardBrakeCount': hardBrakeCount,
      'rapidAccelCount': rapidAccelCount,
      'highJerkCount': highJerkCount,
    };
  }

  factory RideShareModel.fromFirestore(
    Map<String, dynamic> data,
    String docId,
  ) {
    // Every rider's feed parses every public share, and any account can
    // write one, so a wrong-typed field falls back instead of throwing.
    final polylineList = [
      for (final point in asOrNull<List>(data['polyline']) ?? const [])
        if (point is Map && point['lat'] is num && point['lng'] is num)
          LatLng(asDouble(point['lat']), asDouble(point['lng'])),
    ];
    String str(String key) => asOrNull<String>(data[key]) ?? '';

    return RideShareModel(
      id: docId,
      userId: data['userId'] as String,
      userName: str('userName'),
      userPhotoUrl: str('userPhotoUrl'),
      bikeId: str('bikeId'),
      bikeName: str('bikeName'),
      bikeType: str('bikeType'),
      rideDate: _parseDate(data['rideDate']),
      distanceKm: (data['distanceKm'] as num?)?.toDouble() ?? 0,
      durationSeconds: (data['durationSeconds'] as num?)?.toInt() ?? 0,
      movingSeconds: asOrNull<num>(data['movingSeconds'])?.toInt(),
      // The constructor itself runs this through RideSpeedInvariant, so this
      // just needs to hand it the raw stored value.
      maxSpeedKmh: (data['maxSpeedKmh'] as num?)?.toDouble() ?? 0,
      polyline: polylineList,
      mapSnapshotUrl: asOrNull<String>(data['mapSnapshotUrl']),
      comments: (data['comments'] as num?)?.toInt() ?? 0,
      createdAt: _parseDate(data['createdAt']),
      audience: asOrNull<String>(data['audience']) ?? 'public',
      allowedUserIds: asOrNull<List>(data['allowedUserIds'])
              ?.whereType<String>()
              .toList() ??
          [],
      routeId: asOrNull<String>(data['routeId']),
      // Multi-photo rides carry `photoUrls`; anything shared before that has
      // only the single `photoUrl`, which is folded in as the lead photo so
      // existing shared rides keep rendering. Elements are checked rather than
      // cast so one malformed entry can't blow up the whole feed.
      photoUrls: normalizeRidePhotoUrls(
        asOrNull<List>(data['photoUrls'])?.map((e) => e is String ? e : null),
        legacyPhotoUrl: asOrNull<String>(data['photoUrl']),
      ),
      // Absent on every ride shared before captions shipped.
      caption: asOrNull<String>(data['caption']),
      upvotes: (data['upvotes'] as num?)?.toInt() ?? 0,
      downvotes: (data['downvotes'] as num?)?.toInt() ?? 0,
      // Absent on every ride shared before riding-score sharing existed —
      // left null rather than defaulted to 0, see [SharedRideEntity.hardBrakeCount].
      hardBrakeCount: (data['hardBrakeCount'] as num?)?.toInt(),
      rapidAccelCount: (data['rapidAccelCount'] as num?)?.toInt(),
      highJerkCount: (data['highJerkCount'] as num?)?.toInt(),
    );
  }

  SharedRideEntity toEntity() {
    return SharedRideEntity(
      id: id,
      userId: userId,
      userName: userName,
      userPhotoUrl: userPhotoUrl,
      bikeId: bikeId,
      bikeName: bikeName,
      bikeType: bikeType,
      rideDate: rideDate,
      distanceKm: distanceKm,
      durationSeconds: durationSeconds,
      movingSeconds: movingSeconds,
      maxSpeedKmh: maxSpeedKmh,
      polyline: polyline,
      mapSnapshotUrl: mapSnapshotUrl,
      comments: comments,
      createdAt: createdAt,
      audience: audience,
      allowedUserIds: allowedUserIds,
      routeId: routeId,
      photoUrls: photoUrls,
      caption: caption,
      upvotes: upvotes,
      downvotes: downvotes,
      myVote: myVote,
      hardBrakeCount: hardBrakeCount,
      rapidAccelCount: rapidAccelCount,
      highJerkCount: highJerkCount,
    );
  }
}
