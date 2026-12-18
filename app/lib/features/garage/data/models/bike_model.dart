import '../../domain/entities/bike_entity.dart';
import '../../domain/hibernation.dart';

class BikeModel {
  static BikeEntity fromMap(Map<String, dynamic> m) => BikeEntity(
        id: m['id'] as String,
        userId: m['user_id'] as String,
        brand: m['brand'] as String,
        model: m['model'] as String,
        year: m['year'] as int?,
        cc: m['cc'] as int?,
        imagePath: m['image_path'] as String?,
        isActive: (m['is_active'] as int) == 1,
        totalDistanceM: (m['total_distance_m'] as num).toDouble(),
        rideCount: m['ride_count'] as int,
        lastRideAt: m['last_ride_at'] != null
            ? DateTime.parse(m['last_ride_at'] as String)
            : null,
        odometerKm: (m['odometer_km'] as num?)?.toDouble(),
        odometerAtAddKm: (m['odometer_at_add_km'] as num?)?.toDouble(),
        odometerConfirmedAt: m['odometer_confirmed_at'] != null
            ? DateTime.tryParse(m['odometer_confirmed_at'] as String)
            : null,
        colorValue: m['color_value'] as int?,
        // Absent on cloud docs written before v15 and on any bike that was
        // never archived (see CloudRepository.bikePayload).
        isArchived: (m['archived'] as num?)?.toInt() == 1,
        isEbike: (m['is_ebike'] as num?)?.toInt() == 1,
        archivedAt: m['archived_at'] != null
            ? DateTime.tryParse(m['archived_at'] as String)
            : null,
        hibernatedAt: m['hibernated_at'] != null
            ? DateTime.tryParse(m['hibernated_at'] as String)
            : null,
        hibernationPeriods: decodeNaps(m['hibernation_periods'] as String?),
        createdAt: DateTime.parse(m['created_at'] as String),
      );

  static Map<String, dynamic> toMap(BikeEntity e) => {
        'id': e.id,
        'user_id': e.userId,
        'brand': e.brand,
        'model': e.model,
        'year': e.year,
        'cc': e.cc,
        'image_path': e.imagePath,
        'is_active': e.isActive ? 1 : 0,
        'total_distance_m': e.totalDistanceM,
        'ride_count': e.rideCount,
        'last_ride_at': e.lastRideAt?.toIso8601String(),
        'odometer_km': e.odometerKm,
        'odometer_at_add_km': e.odometerAtAddKm,
        'odometer_confirmed_at': e.odometerConfirmedAt?.toIso8601String(),
        'color_value': e.colorValue,
        'archived': e.isArchived ? 1 : 0,
        'is_ebike': e.isEbike ? 1 : 0,
        'archived_at': e.archivedAt?.toIso8601String(),
        'hibernated_at': e.hibernatedAt?.toIso8601String(),
        'hibernation_periods': e.hibernationPeriods.isEmpty
            ? null
            : encodeNaps(e.hibernationPeriods),
        'synced': 0,
        'created_at': e.createdAt.toIso8601String(),
        // Every toMap is a local write: the edit time last-writer-wins
        // sync compares (C4).
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      };
}
