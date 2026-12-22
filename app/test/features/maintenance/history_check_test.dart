import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/maintenance/domain/catalog/schedule_templates.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_entity.dart';

void main() {
  test('asks about more items the higher the odometer', () {
    expect(historyCheckTypes(5000), isNot(contains(ServiceType.brakeFluid)));
    expect(historyCheckTypes(10000), contains(ServiceType.brakeFluid));
    expect(
        historyCheckTypes(10000), isNot(contains(ServiceType.valveClearance)));
    expect(historyCheckTypes(20000), contains(ServiceType.valveClearance));
  });

  test('applyHistory sets the baseline, turns off absent items, leaves rest',
      () {
    final configs = configsFromTemplate(
            bikeId: 'b1', template: templateById('generic_commuter'))
        .map((c) => c.copyWith(baselineKm: 100))
        .toList();
    final date = DateTime(2026, 1, 1);
    final out = {
      for (final c in applyHistory(
        configs,
        done: {ServiceType.chain: (km: null, date: date)},
        notFitted: {ServiceType.battery},
      ))
        c.serviceType: c,
    };
    expect(out[ServiceType.chain]!.baselineDate, date);
    expect(out[ServiceType.chain]!.baselineKm, isNull); // old km not kept
    expect(out[ServiceType.battery]!.isEnabled, isFalse);
    expect(out[ServiceType.tire]!.baselineKm, 100);
  });
}
