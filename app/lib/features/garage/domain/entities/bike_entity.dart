import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../hibernation.dart';

/// How long an archived bike is kept before it is permanently deleted.
const Duration kArchiveRetention = Duration(days: 90);

class BikeEntity extends Equatable {
  final String id;
  final String userId;
  final String brand;
  final String model;
  final int? year;
  final int? cc;
  final String? imagePath;
  final bool isActive;
  final double totalDistanceM;
  final int rideCount;
  final DateTime? lastRideAt;

  /// Optional real-world odometer reading captured when the bike was added
  /// (or edited) — a baseline the app can't derive from GPS alone (rides
  /// before the bike was added to the app, odometer drift, etc.).
  final double? odometerKm;

  /// What the bike's odometer read when the bike was added to ThrottleIQ
  /// (§95.12). Unlike [odometerKm], this never moves when the rider syncs
  /// their odometer or auto-tracking credits trips, so never-logged checks
  /// keep their new-bike baseline across reinstalls.
  final double? odometerAtAddKm;

  /// When the rider last confirmed or corrected the odometer reading. Null
  /// until the first check/sync; prompts fall back to [createdAt].
  final DateTime? odometerConfirmedAt;

  /// The bike's own color (as an ARGB int, `Color.toARGB32()`), picked by the
  /// rider when adding/editing it. Used to tint screens to the bike actually
  /// being ridden — see `RecordScreen` — rather than everything reading the
  /// app's neutral accent regardless of which bike is active. Null when the
  /// rider never picked one, so an accent still needs a hash-based fallback
  /// at the call site rather than assuming this is always set.
  final int? colorValue;

  /// Retired from the garage but kept, with its rides, for history and stats.
  /// Hidden from the garage list and every bike picker; see
  /// `BikeDao.setArchived`.
  final bool isArchived;
  final bool isEbike;

  /// When the bike was archived; null while it isn't. The bike is permanently
  /// deleted [kArchiveRetention] after this.
  final DateTime? archivedAt;

  /// When the bike was put into hibernation; null while it's awake. A
  /// hibernated bike keeps everything but is out of the garage list, every
  /// picker and every reminder; see `BikeDao.setHibernated`.
  final DateTime? hibernatedAt;

  /// Finished hibernations, so time-based service intervals skip them.
  final List<Nap> hibernationPeriods;

  final DateTime createdAt;

  const BikeEntity({
    required this.id,
    required this.userId,
    required this.brand,
    required this.model,
    this.year,
    this.cc,
    this.imagePath,
    this.isActive = false,
    this.totalDistanceM = 0,
    this.rideCount = 0,
    this.lastRideAt,
    this.odometerKm,
    this.odometerAtAddKm,
    this.odometerConfirmedAt,
    this.colorValue,
    this.isArchived = false,
    this.isEbike = false,
    this.archivedAt,
    this.hibernatedAt,
    this.hibernationPeriods = const [],
    required this.createdAt,
  });

  bool get isHibernated => hibernatedAt != null;

  /// Every nap including the current one (running until [now]), for the
  /// maintenance forecast.
  List<Nap> napsUntil(DateTime now) => [
        ...hibernationPeriods,
        if (hibernatedAt case final from?) (from: from, to: now),
      ];

  double get totalDistanceKm => totalDistanceM / 1000;

  /// The bike's best-known current mileage: the manually-entered baseline
  /// plus everything GPS-tracked since. Falls back to just the GPS total
  /// when no baseline was ever set.
  double get currentOdometerKm => (odometerKm ?? 0) + totalDistanceKm;

  String get displayName => '$brand $model${year != null ? ' ($year)' : ''}';

  Color? get color => colorValue != null ? Color(colorValue!) : null;

  /// When an archived bike will be permanently deleted; null if not archived.
  DateTime? get purgeAt => archivedAt?.add(kArchiveRetention);

  /// Whole days until [purgeAt], never negative; null if not archived.
  int? daysUntilPurge([DateTime? now]) {
    final at = purgeAt;
    if (at == null) return null;
    final left = at.difference(now ?? DateTime.now()).inDays;
    return left < 0 ? 0 : left;
  }

  BikeEntity copyWith({
    String? brand,
    String? model,
    int? year,
    int? cc,
    String? imagePath,
    bool? isActive,
    double? totalDistanceM,
    int? rideCount,
    DateTime? lastRideAt,
    double? odometerKm,
    bool clearOdometer = false,
    double? odometerAtAddKm,
    DateTime? odometerConfirmedAt,
    bool clearOdometerConfirmedAt = false,
    int? colorValue,
    bool clearColor = false,
    bool clearYear = false,
    bool clearCc = false,
    bool? isArchived,
    bool? isEbike,
  }) {
    return BikeEntity(
      id: id,
      userId: userId,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: clearYear ? null : (year ?? this.year),
      cc: clearCc ? null : (cc ?? this.cc),
      imagePath: imagePath ?? this.imagePath,
      isActive: isActive ?? this.isActive,
      totalDistanceM: totalDistanceM ?? this.totalDistanceM,
      rideCount: rideCount ?? this.rideCount,
      lastRideAt: lastRideAt ?? this.lastRideAt,
      odometerKm: clearOdometer ? null : (odometerKm ?? this.odometerKm),
      odometerAtAddKm: odometerAtAddKm ?? this.odometerAtAddKm,
      odometerConfirmedAt: clearOdometerConfirmedAt
          ? null
          : (odometerConfirmedAt ?? this.odometerConfirmedAt),
      colorValue: clearColor ? null : (colorValue ?? this.colorValue),
      isArchived: isArchived ?? this.isArchived,
      isEbike: isEbike ?? this.isEbike,
      archivedAt: archivedAt,
      hibernatedAt: hibernatedAt,
      hibernationPeriods: hibernationPeriods,
      createdAt: createdAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        brand,
        model,
        year,
        cc,
        imagePath,
        isActive,
        odometerKm,
        odometerAtAddKm,
        odometerConfirmedAt,
        colorValue,
        isArchived,
        isEbike,
        archivedAt,
        hibernatedAt,
        hibernationPeriods,
      ];
}
