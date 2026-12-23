import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/maintenance/domain/calculators/riding_conditions.dart';
import 'package:throttleiq/features/maintenance/domain/catalog/schedule_templates.dart';
import 'package:throttleiq/features/maintenance/domain/entities/maintenance_entity.dart';
import 'package:throttleiq/features/maintenance/presentation/maintenance_l10n.dart';
import 'package:throttleiq/l10n/app_localizations_en.dart';

void main() {
  group('suggestTemplate', () {
    test('matches model names first', () {
      // Hand-written or generated, whichever covers the model today.
      for (final (brand, model, word) in [
        ('Bajaj', 'Pulsar 150', 'pulsar'),
        ('Suzuki', 'Gixxer SF', 'gixxer'),
        ('TVS', 'Apache RTR 160 4V', 'apache'),
        ('Yamaha', 'R15 V4', 'r15'),
      ]) {
        final t = suggestTemplate(brand: brand, model: model);
        expect(t.isGeneric, isFalse, reason: model);
        expect(t.name.toLowerCase(), contains(word), reason: model);
      }
    });

    test('falls back to engine size', () {
      expect(suggestTemplate(brand: 'Nobody', model: 'Zero', cc: 100).id,
          'generic_commuter');
      expect(
          suggestTemplate(brand: 'Runner', model: 'Knight Rider', cc: 150).id,
          'generic_mid');
      expect(suggestTemplate(brand: 'KTM', model: 'Duke', cc: 390).id,
          'generic_large');
    });

    test('nothing known → the default template', () {
      expect(suggestTemplate(brand: 'X', model: 'Y').id, kDefaultTemplateId);
      expect(templateById('nope').id, kDefaultTemplateId);
    });
  });

  test('every template keeps fuel off and has unique ids', () {
    final ids = kScheduleTemplates.map((t) => t.id).toList();
    expect(ids.toSet().length, ids.length);
    for (final t in kScheduleTemplates) {
      expect(t.enabledByDefault, isNot(contains(ServiceType.fuel)),
          reason: t.id);
      expect(t.enabledByDefault, contains(ServiceType.oilChange), reason: t.id);
    }
    // Hand-written templates: only the manual-checked Pulsar may be verified.
    final generated = generatedScheduleTemplates.map((t) => t.id).toSet();
    expect(
        kScheduleTemplates
            .where((t) => t.verified && !generated.contains(t.id))
            .map((t) => t.id)
            .toSet()
            .difference({'bajaj_pulsar_150'}),
        isEmpty);
  });

  test('Pulsar 150 resolves to its manual-backed generated template', () {
    final t = suggestTemplate(brand: 'Bajaj', model: 'Pulsar 150', cc: 150);
    expect(t.id, 'bajaj-pulsar-150');
    expect(t.verified, isTrue);
    expect(t.region, 'BD');
    expect(t.brand, 'Bajaj');
    expect(templateById('bajaj_pulsar_150').id, 'bajaj-pulsar-150');
  },
      skip: generatedScheduleTemplates.any((t) => t.id == 'bajaj-pulsar-150')
          ? false
          : 'suggest.bike has no maintenance data for the Pulsar 150 yet');

  test('every generated template resolves for its own brand and model', () {
    for (final t in generatedScheduleTemplates) {
      final key = t.matchAny.first; // "brand model", lower-case
      final model = key.substring(t.brand!.length).trim();
      final hit = suggestTemplate(brand: t.brand!, model: model);
      // Two bikes can share brand+model (variants): the first listed wins.
      final firstWithKey =
          generatedScheduleTemplates.firstWhere((o) => o.matchAny.first == key);
      expect(hit.id, firstWithKey.id, reason: t.id);
      expect(
          t.verified, t.source != null && !t.source!.startsWith('Approximate'),
          reason: t.id);
      expect(t.enabledByDefault, isNot(contains(ServiceType.fuel)),
          reason: t.id);
    }
  });

  test(
      'an old template id resolves to its generated replacement once it exists',
      () {
    for (final e in kTemplateIdAliases.entries) {
      final replacement =
          generatedScheduleTemplates.where((t) => t.id == e.value).firstOrNull;
      if (replacement == null) {
        // Not generated yet: the old template stays and keeps its id.
        expect(templateById(e.key).id, e.key);
        expect(kScheduleTemplates.map((t) => t.id), contains(e.key));
      } else {
        expect(templateById(e.key).id, replacement.id);
        expect(kScheduleTemplates.map((t) => t.id), isNot(contains(e.key)));
      }
    }
    expect(templateById('bajaj_pulsar_150').id,
        anyOf('bajaj_pulsar_150', 'bajaj-pulsar-150'));
  });

  test('source label: brand + region for a manual, Approximate otherwise', () {
    final l10n = AppLocalizationsEn();
    const manual = ScheduleTemplate(
        id: 'm',
        name: 'M',
        brand: 'Bajaj',
        region: 'BD',
        verified: true,
        enabledByDefault: {});
    const coupon = ScheduleTemplate(
        id: 'c', name: 'C', brand: 'Honda', region: 'IN', enabledByDefault: {});
    expect(scheduleSourceLabel(l10n, manual), 'From the Bajaj manual (BD)');
    expect(scheduleSourceLabel(l10n, coupon), 'Approximate');
    expect(scheduleSourceLabel(l10n, templateById('bajaj_pulsar_150')),
        anyOf('From the manual', startsWith('From the Bajaj manual')));
  });

  test('days-only manual intervals keep the type\'s km', () {
    const t = ScheduleTemplate(
      id: 't',
      name: 't',
      enabledByDefault: {},
      overrides: {ServiceType.brakeFluid: ItemSchedule.daysOnly(365)},
    );
    final s = t.scheduleFor(ServiceType.brakeFluid);
    expect(s.km, ServiceType.brakeFluid.defaultIntervalKm);
    expect(s.days, 365);
  });

  test('configsFromTemplate lists every built-in type, oil from the grade', () {
    final configs = configsFromTemplate(
      bikeId: 'b',
      template: templateById('bajaj_pulsar_150'),
      oilGrade: OilGrade.fullSynthetic,
    );
    expect(configs.length, ServiceType.values.length - 1); // minus custom
    final oil =
        configs.firstWhere((c) => c.serviceType == ServiceType.oilChange);
    expect(oil.intervalKm, 3500);
    expect(oil.intervalDays, 365);
    final valves =
        configs.firstWhere((c) => c.serviceType == ServiceType.valveClearance);
    expect(valves.isEnabled, isTrue);
    expect(valves.intervalKm, 10000);
  });

  test('retuneToTemplate leaves the rider\'s own intervals and custom checks',
      () {
    final current = [
      const MaintenanceConfigEntity(
          bikeId: 'b',
          serviceType: ServiceType.oilChange,
          intervalKm: 1800,
          source: IntervalSource.user),
      const MaintenanceConfigEntity(
          bikeId: 'b', serviceType: ServiceType.airFilter, intervalKm: 1),
      const MaintenanceConfigEntity(
          bikeId: 'b',
          serviceType: ServiceType.custom,
          intervalKm: 777,
          customId: 'c',
          customLabel: 'Horn'),
    ];
    final out = retuneToTemplate(
        current: current, template: templateById('generic_large'));
    expect(out[0].intervalKm, 1800);
    expect(out[1].intervalKm, 12000);
    expect(out[1].intervalDays, 365);
    expect(out[2].intervalKm, 777);
  });

  test('oil grades get longer intervals as the oil improves', () {
    final kms = OilGrade.values.map((g) => g.schedule.km).toList();
    expect(kms, orderedEquals([...kms]..sort()));
  });

  test('riding profile parses with a safe default', () {
    expect(RidingProfileExt.fromString('severe'), RidingProfile.severe);
    expect(RidingProfileExt.fromString(null), RidingProfile.normal);
    expect(RidingProfileExt.fromString('???'), RidingProfile.normal);
  });

  test('with no oil grade chosen, every template is conservative and timed',
      () {
    for (final t in kScheduleTemplates) {
      final oil = configsFromTemplate(bikeId: 'b', template: t)
          .firstWhere((c) => c.serviceType == ServiceType.oilChange);
      expect(oil.intervalKm, lessThanOrEqualTo(2500), reason: t.id);
      expect(oil.intervalDays, isNotNull, reason: t.id);
      expect(t.scheduleFor(ServiceType.chain).days, isNotNull, reason: t.id);
    }
  });
}
