/// What a bike costs to keep running: spend per month, per km, and where it
/// goes. Pure, like the other calculators here.
library;

import 'dart:math' as math;

import '../entities/maintenance_entity.dart';
import '../entities/service_visit.dart';

/// Where a ৳ went. Visits billed as one total can't be split by item, so
/// they land in [visit] rather than being guessed apart.
enum SpendBucket { oil, parts, visit, other }

class MonthSpend {
  final int year;
  final int month;
  final double amount;
  const MonthSpend(this.year, this.month, this.amount);
}

class MaintenanceMoney {
  /// Last [months] calendar months, oldest first, current month included.
  final List<MonthSpend> monthly;

  /// Spend over the last 365 days.
  final double spend12m;

  /// [spend12m] ÷ km ridden in the same window; null with too few km.
  final double? maintenancePerKm;

  /// Fuel ৳/km, typed or from the fill-ups; null if neither is there.
  final double? fuelPerKm;
  final Map<SpendBucket, double> split;

  const MaintenanceMoney({
    required this.monthly,
    required this.spend12m,
    this.maintenancePerKm,
    this.fuelPerKm,
    required this.split,
  });

  double? get totalPerKm => (maintenancePerKm == null && fuelPerKm == null)
      ? null
      : (maintenancePerKm ?? 0) + (fuelPerKm ?? 0);

  bool get isEmpty => spend12m <= 0 && fuelPerKm == null;
}

/// A costed bike note or done to-do, counted as "Other" spend.
class OtherSpend {
  final DateTime date;
  final double amount;
  const OtherSpend(this.date, this.amount);
}

/// Km to spread a year of bills over: the larger of what the app recorded and
/// how far the odometer moved past the year's lowest [readings], for riders
/// who log services and fuel but don't record rides.
double distanceForBills({
  required double recordedKm,
  required double? odometerKm,
  required Iterable<({DateTime date, double odometerKm})> readings,
  required DateTime now,
}) {
  final yearAgo = now.subtract(const Duration(days: 365));
  var best = recordedKm;
  for (final r in readings) {
    if (odometerKm == null || r.odometerKm <= 0) continue;
    if (!r.date.isAfter(yearAgo)) continue;
    best = math.max(best, odometerKm - r.odometerKm);
  }
  return best;
}

/// Below this the km are too few for the bills: a ৳3,000 service logged last
/// week would read as ৳50 per km.
const _minKmForRate = 500;

const _oilTypes = {ServiceType.oilChange, ServiceType.oilFilter};

MaintenanceMoney computeMoney({
  required List<MaintenanceEntity> logs,
  required DateTime now,
  double? distanceKm12m,
  double? fuelPricePerLitre,
  double? kmPerLitre,
  int months = 6,
  List<OtherSpend> otherSpend = const [],
}) {
  final visits = groupVisits(logs);
  final other = otherSpend.where((o) => o.amount > 0).toList();
  final yearAgo = now.subtract(const Duration(days: 365));

  final monthly = <MonthSpend>[];
  for (var i = months - 1; i >= 0; i--) {
    final m = DateTime(now.year, now.month - i);
    final amount = visits
        .where((v) => v.date.year == m.year && v.date.month == m.month)
        .map((v) => v.totalCost ?? 0)
        .fold<double>(0, (a, b) => a + b);
    final extra = other
        .where((o) => o.date.year == m.year && o.date.month == m.month)
        .fold<double>(0, (a, o) => a + o.amount);
    monthly.add(MonthSpend(m.year, m.month, amount + extra));
  }

  var spend12m = 0.0;
  final split = {for (final b in SpendBucket.values) b: 0.0};
  for (final v in visits.where((v) => v.date.isAfter(yearAgo))) {
    final total = v.totalCost ?? 0;
    spend12m += total;
    final itemized = v.items.every((i) => i.visitTotal == null);
    if (!itemized && v.items.length > 1) {
      split[SpendBucket.visit] = split[SpendBucket.visit]! + total;
      continue;
    }
    for (final i in v.items) {
      final c = i.cost ?? (v.items.length == 1 ? total : 0);
      final bucket = _oilTypes.contains(i.serviceType)
          ? SpendBucket.oil
          : SpendBucket.parts;
      split[bucket] = split[bucket]! + c;
    }
  }

  for (final o in other.where((o) => o.date.isAfter(yearAgo))) {
    spend12m += o.amount;
    split[SpendBucket.other] = split[SpendBucket.other]! + o.amount;
  }

  final fuelPerKm = (fuelPricePerLitre != null &&
          kmPerLitre != null &&
          fuelPricePerLitre > 0 &&
          kmPerLitre > 0)
      ? fuelPricePerLitre / kmPerLitre
      : null;

  return MaintenanceMoney(
    monthly: monthly,
    spend12m: spend12m,
    maintenancePerKm: (distanceKm12m != null &&
            distanceKm12m >= _minKmForRate &&
            spend12m > 0)
        ? spend12m / distanceKm12m
        : null,
    fuelPerKm: fuelPerKm,
    split: split,
  );
}
