import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_profile.dart';

void main() {
  test('adaptation is off for a new profile and a row without the flag', () {
    expect(
        const MaintenanceProfileEntity(bikeId: 'b', templateId: 't')
            .adaptIntervals,
        isFalse);
    final restored =
        MaintenanceProfileEntity.fromMap({'bike_id': 'b', 'template_id': 't'});
    expect(restored.adaptIntervals, isFalse);
  });

  test('a stored choice is kept', () {
    for (final on in [0, 1]) {
      final p = MaintenanceProfileEntity.fromMap(
          {'bike_id': 'b', 'template_id': 't', 'adapt_intervals': on});
      expect(p.adaptIntervals, on == 1);
    }
  });
}
