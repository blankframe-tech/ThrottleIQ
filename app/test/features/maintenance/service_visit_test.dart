import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/maintenance_money.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_entity.dart';
import 'package:throttleiq/features/maintenance/domain/entities/service_visit.dart';

void main() {
  final now = DateTime(2026, 10, 6);
  var n = 0;
  String newId() => 'id${n++}';
  setUp(() => n = 0);

  group('buildVisitLogs', () {
    test('a one-item visit stores the bill as the item cost', () {
      final rows = buildVisitLogs(
        bikeId: 'b',
        visitId: 'v',
        newId: newId,
        now: now,
        draft: VisitDraft(
          date: now,
          odometerKm: 12340,
          totalCost: 650,
          shopName: '  Rahim Motors ',
          shopKind: ShopKind.local,
          items: const [
            VisitItemDraft(
                type: ServiceType.oilChange,
                partBrand: 'Motul 3000',
                partGrade: 'mineral'),
          ],
        ),
      );
      expect(rows.single.cost, 650);
      expect(rows.single.visitTotal, isNull);
      expect(rows.single.shopName, 'Rahim Motors');
      expect(rows.single.partBrand, 'Motul 3000');
      expect(rows.single.visitId, 'v');
    });

    test('a multi-item visit keeps one bill, on every row', () {
      final rows = buildVisitLogs(
        bikeId: 'b',
        visitId: 'v',
        newId: newId,
        now: now,
        draft: VisitDraft(
          date: now,
          odometerKm: 100,
          totalCost: 1200,
          items: const [
            VisitItemDraft(type: ServiceType.oilChange),
            VisitItemDraft(type: ServiceType.chain),
            VisitItemDraft(type: ServiceType.airFilter, cost: 300),
          ],
        ),
      );
      expect(rows.map((r) => r.visitTotal).toSet(), {1200});
      expect(rows.map((r) => r.cost), [null, null, 300]);
      expect(ServiceVisit('v', rows).totalCost, 1200);
    });

    test('editing reuses the ids of items still ticked', () {
      final first = buildVisitLogs(
        bikeId: 'b',
        visitId: 'v',
        newId: newId,
        now: now,
        draft: VisitDraft(date: now, odometerKm: 1, items: const [
          VisitItemDraft(type: ServiceType.oilChange),
          VisitItemDraft(type: ServiceType.chain),
        ]),
      );
      final edited = buildVisitLogs(
        bikeId: 'b',
        visitId: 'v',
        newId: newId,
        now: now,
        existing: first,
        draft: VisitDraft(date: now, odometerKm: 2, items: const [
          VisitItemDraft(type: ServiceType.oilChange),
          VisitItemDraft(type: ServiceType.tire),
        ]),
      );
      expect(edited[0].id, first[0].id);
      expect(edited[1].id, isNot(anyOf(first[0].id, first[1].id)));
      expect(edited.every((r) => r.odometerKm == 2), isTrue);
    });
  });

  group('groupVisits', () {
    MaintenanceEntity row(String id, String? visit, DateTime d,
            {double? cost, double? total, String? label}) =>
        MaintenanceEntity(
          id: id,
          bikeId: 'b',
          serviceType: ServiceType.oilChange,
          date: d,
          odometerKm: 1,
          createdAt: d,
          visitId: visit,
          cost: cost,
          visitTotal: total,
          visitLabel: label,
        );

    test('older logs without a visit id are visits of one; newest first', () {
      final visits = groupVisits([
        row('a', null, DateTime(2026, 1, 1), cost: 100),
        row('b', 'v1', DateTime(2026, 5, 1), total: 900),
        row('c', 'v1', DateTime(2026, 5, 1), total: 900),
      ]);
      expect(visits.map((v) => v.id), ['v1', 'a']);
      expect(visits.first.items, hasLength(2));
      expect(
          totalSpend([
            row('a', null, DateTime(2026, 1, 1), cost: 100),
            row('b', 'v1', DateTime(2026, 5, 1), total: 900),
            row('c', 'v1', DateTime(2026, 5, 1), total: 900),
          ]),
          1000);
    });

    test('free-service label is read back', () {
      final v = groupVisits([row('a', 'v', now, label: 'free:2')]).single;
      expect(v.freeServiceNumber, 2);
    });
  });

  group('computeMoney', () {
    MaintenanceEntity row(String id, String visit, ServiceType t, DateTime d,
            {double? cost, double? total}) =>
        MaintenanceEntity(
          id: id,
          bikeId: 'b',
          serviceType: t,
          date: d,
          odometerKm: 1,
          createdAt: d,
          visitId: visit,
          cost: cost,
          visitTotal: total,
        );

    test('per-km, monthly buckets and split', () {
      final money = computeMoney(
        now: now,
        distanceKm12m: 4000,
        fuelPricePerLitre: 130,
        kmPerLitre: 40,
        logs: [
          row('1', 'a', ServiceType.oilChange, DateTime(2026, 9, 10),
              cost: 650),
          row('2', 'b', ServiceType.chain, DateTime(2026, 10, 1), total: 1350),
          row('3', 'b', ServiceType.airFilter, DateTime(2026, 10, 1),
              total: 1350),
          // Older than 12 months: not in the per-km figure.
          row('4', 'c', ServiceType.tire, DateTime(2025, 1, 1), cost: 3000),
        ],
      );
      expect(money.spend12m, 2000);
      expect(money.maintenancePerKm, closeTo(0.5, 1e-9));
      expect(money.fuelPerKm, closeTo(3.25, 1e-9));
      expect(money.totalPerKm, closeTo(3.75, 1e-9));
      expect(money.split[SpendBucket.oil], 650);
      expect(money.split[SpendBucket.visit], 1350);
      expect(money.monthly.last.amount, 1350); // October
      expect(money.monthly[money.monthly.length - 2].amount, 650); // September
      expect(money.monthly, hasLength(6));
    });

    test('costed notes and done to-dos count as Other spend (#311)', () {
      final money = computeMoney(
        now: now,
        distanceKm12m: 1000,
        logs: [
          row('1', 'a', ServiceType.oilChange, DateTime(2026, 10, 2),
              cost: 500),
        ],
        otherSpend: [
          OtherSpend(DateTime(2026, 10, 5), 300),
          OtherSpend(DateTime(2025, 1, 1), 999), // older than 12 months
          OtherSpend(DateTime(2026, 10, 6), 0), // free: ignored
        ],
      );
      expect(money.split[SpendBucket.other], 300);
      expect(money.spend12m, 800);
      expect(money.monthly.last.amount, 800);
      expect(money.maintenancePerKm, closeTo(0.8, 1e-9));
    });

    test('bills spread over the odometer when rides are not recorded', () {
      double km({double? odometer = 16060, double recorded = 60}) =>
          distanceForBills(
            recordedKm: recorded,
            odometerKm: odometer,
            now: now,
            readings: [
              (date: DateTime(2024, 1, 1), odometerKm: 2000), // too old
              (date: now.subtract(const Duration(days: 300)), odometerKm: 0),
              (
                date: now.subtract(const Duration(days: 300)),
                odometerKm: 10000
              ),
              (date: now, odometerKm: 16000),
            ],
          );
      expect(km(), 6060);
      expect(km(recorded: 7000), 7000);
      expect(km(odometer: null), 60);
      expect(km(odometer: 500), 60, reason: 'a corrected odometer');
    });

    test('too little distance gives no per-km figure', () {
      expect(
          computeMoney(
            now: now,
            distanceKm12m: 60,
            logs: [row('1', 'a', ServiceType.oilChange, now, cost: 3000)],
          ).maintenancePerKm,
          isNull);
      final money = computeMoney(
        now: now,
        distanceKm12m: 10,
        logs: [row('1', 'a', ServiceType.oilChange, now, cost: 500)],
      );
      expect(money.maintenancePerKm, isNull);
      expect(money.isEmpty, isFalse);
    });
  });

  group('odometerBelowEarlierLog (#40)', () {
    MaintenanceEntity log(String id, DateTime date, double km) =>
        MaintenanceEntity(
          id: id,
          bikeId: 'b',
          serviceType: ServiceType.chain,
          date: date,
          odometerKm: km,
          createdAt: date,
        );
    final logs = [
      log('a', DateTime(2026, 9, 1, 10), 12000),
      log('b', DateTime(2026, 10, 1, 18), 13000),
    ];

    test('warns below an earlier or same-day log', () {
      expect(
          odometerBelowEarlierLog(
              odometerKm: 12500, date: DateTime(2026, 10, 5), logs: logs),
          isTrue);
      expect(
          odometerBelowEarlierLog(
              odometerKm: 12500, date: DateTime(2026, 10, 1), logs: logs),
          isTrue);
    });

    test('quiet when at or above, or only later logs are higher', () {
      expect(
          odometerBelowEarlierLog(
              odometerKm: 13000, date: DateTime(2026, 10, 5), logs: logs),
          isFalse);
      expect(
          odometerBelowEarlierLog(
              odometerKm: 12500, date: DateTime(2026, 9, 15), logs: logs),
          isFalse);
    });

    test('ignores the visit being edited', () {
      expect(
          odometerBelowEarlierLog(
              odometerKm: 12500,
              date: DateTime(2026, 10, 5),
              logs: logs,
              excludeVisitKey: 'b'),
          isFalse);
    });
  });
}
