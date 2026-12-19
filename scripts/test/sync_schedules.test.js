'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('fs');
const os = require('os');
const path = require('path');
const { spawnSync } = require('child_process');
const { generate, matchKeys } = require('../sync_schedules.js');

const FIXTURE = path.join(__dirname, 'fixtures/suggest_bikes_maintenance.json');
const SCRIPT = path.join(__dirname, '../sync_schedules.js');
const bikes = JSON.parse(fs.readFileSync(FIXTURE, 'utf8'));

test('generates one template per bike with maintenance, in specificity order', () => {
  const out = generate(bikes);
  assert.match(out, /^\/\/ GENERATED — do not edit; run node scripts\/sync_schedules\.js/);
  assert.match(out, /part of 'schedule_templates\.dart';/);
  assert.equal((out.match(/ScheduleTemplate\(/g) || []).length, 2);
  assert.ok(!out.includes('acme-no-data'));
  assert.ok(out.indexOf('acme-roadster-150') < out.indexOf('acme-city-110'));
});

test('manual is verified with region in the source; coupon is not', () => {
  const [manual, coupon] = generate(bikes).split('  ScheduleTemplate(').slice(1);
  assert.match(manual, /verified: true,/);
  assert.match(manual, /source: 'Acme Roadster 150 owner\\'s manual \(BD market, checked 2026-12\)\./);
  assert.match(manual, /region: 'BD',/);
  assert.match(manual, /brand: 'Acme',/);
  assert.ok(!coupon.includes('verified'));
  assert.match(coupon, /source:\s+'Approximate: /);
  assert.match(coupon, /region: 'IN',/);
});

test('items, free services and enabled-by-default are mapped', () => {
  const manual = generate(bikes).split('  ScheduleTemplate(')[1];
  assert.match(manual, /ServiceType\.oilChange: ItemSchedule\(3000, 180\),/);
  assert.match(manual, /ServiceType\.brakeFluid: ItemSchedule\.daysOnly\(730\),/);
  assert.match(manual, /ServiceType\.valveClearance: ItemSchedule\(10000\),/);
  assert.match(manual, /\.\.\._commonEnabled,\n\s+ServiceType\.valveClearance,\n\s+\},/);
  assert.doesNotMatch(manual, /enabledByDefault: \{[^}]*ServiceType\.oilChange/);
  assert.match(manual, /FreeService\(500, 750, 45\),/);
  assert.match(manual, /FreeService\(4500, 5000\),/);
});

test('items due more often than every 5,000 km are listed but not enabled by default', () => {
  const coupon = generate(bikes).split('  ScheduleTemplate(')[2];
  assert.match(coupon, /ServiceType\.valveClearance: ItemSchedule\(3000\),/);
  assert.doesNotMatch(coupon, /enabledByDefault: \{[^}]*valveClearance/);
});

test('match keys: brand+model, ASCII aliases only, never the bare brand', () => {
  assert.deepEqual(matchKeys(bikes[0]), ['acme roadster 150', 'roadstar', 'roadster one fifty',
    'acme roadster one fifty disc', 'roadster 150 disc brake']);
});

test('no bikes with maintenance gives an empty const list', () => {
  assert.match(generate([bikes[2]]), /generatedScheduleTemplates = \[\];\n$/);
});

test('rejects an unknown item key', () => {
  const bad = [{ ...bikes[1], maintenance: { ...bikes[1].maintenance, items: { warpDrive: { km: 1000 } } } }];
  assert.throws(() => generate(bad), /unknown maintenance item/);
});

test('--check passes on a fresh file, fails on a stale one, skips without a source', () => {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'sync-sched-'));
  const out = path.join(dir, 'x.g.dart');
  const run = (...a) => spawnSync('node', [SCRIPT, ...a], { encoding: 'utf8' });
  assert.equal(run('--src', FIXTURE, '--out', out).status, 0);
  assert.equal(run('--check', '--src', FIXTURE, '--out', out).status, 0);
  fs.appendFileSync(out, '// edited\n');
  assert.equal(run('--check', '--src', FIXTURE, '--out', out).status, 1);
  const missing = run('--check', '--src', path.join(dir, 'nope.json'), '--out', out);
  assert.equal(missing.status, 0);
  assert.match(missing.stdout, /skipped/);
});
