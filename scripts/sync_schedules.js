#!/usr/bin/env node
'use strict';

/**
 * sync_schedules.js — generate the app's per-model service schedules from the
 * suggest.bike bike data (the optional `maintenance` field of each bike).
 *
 * Usage (from the repo root or scripts/):
 *   node scripts/sync_schedules.js                  # rewrite the generated file
 *   node scripts/sync_schedules.js --check          # exit 1 when it is stale
 *   node scripts/sync_schedules.js --src <bikes.json>
 *
 * Source: suggest.bike's src/data/bikes.json, found through the main
 * checkout's sibling folder (worktree-safe), or --src. With --check and no
 * source the check is skipped (exit 0) so CI, which has no sibling, passes.
 *
 * Output: app/lib/features/maintenance/domain/catalog/schedule_templates.g.dart
 * (a `part` of schedule_templates.dart), in dart-format shape, bikes sorted so
 * the most specific match comes first. Bikes without `maintenance` are skipped.
 */

const fs = require('fs');
const path = require('path');
const { execFileSync } = require('child_process');

const ROOT = path.resolve(__dirname, '..');
const OUT = path.join(
  ROOT,
  'app/lib/features/maintenance/domain/catalog/schedule_templates.g.dart'
);

// ServiceType names suggest.bike may use (its MaintenanceItemKey).
const KEYS = new Set([
  'oilChange', 'oilFilter', 'airFilter', 'sparkPlug', 'chain', 'chainTension',
  'valveClearance', 'brakeFluid', 'radiatorCoolant', 'frontDiscPads',
  'rearDrumPads', 'brakeRotors', 'clutchCable', 'throttleCables', 'forkSeals',
  'wheelBearings', 'suspension', 'tire', 'battery', 'driveBelt',
]);

// Mirror of _commonEnabled in schedule_templates.dart: a const set can't repeat
// an element, so these are not listed again (a drift fails the Dart build).
const COMMON = new Set(['oilChange', 'chain', 'chainTension', 'tire', 'airFilter',
  'sparkPlug', 'brakeFluid', 'battery']);

const MIN_ENABLE_KM = 5000;

const q = (s) =>
  `'${String(s).replace(/[\\'$]/g, '\\$&').replace(/\r?\n/g, ' ')}'`;
const num = (n) => String(n);
const WIDTH = 80;

/** `    key: value,` the way dart format lays it out: value on the next line when the line won't fit. */
function field(key, lit) {
  const one = `    ${key}: ${lit},`;
  return one.length <= WIDTH ? one : `    ${key}:\n        ${lit},`;
}
function listField(key, lits) {
  const one = `    ${key}: [${lits.join(', ')}],`;
  return one.length <= WIDTH ? one : `    ${key}: [\n${lits.map((l) => `      ${l},`).join('\n')}\n    ],`;
}

function sourceText(m) {
  const { title, region, kind, checkedAt } = m.source;
  const lead = kind === 'manual' ? '' : 'Approximate: ';
  return `${lead}${title} (${region} market, checked ${checkedAt}).`;
}

/** Lower-case match keys: "brand model" first, then ASCII aliases that aren't just the brand. */
function matchKeys(b) {
  const brand = b.brand.toLowerCase();
  const keys = [`${brand} ${b.model.toLowerCase()}`];
  for (const a of b.aliases || []) {
    const k = String(a).trim().toLowerCase();
    if (k.length >= 3 && /^[\x20-\x7e]+$/.test(k) && k !== brand && !keys.includes(k)) keys.push(k);
  }
  return keys;
}

function itemLine(key, v) {
  // days-only items use ItemSchedule.daysOnly (km falls back to the type's default).
  if (v.km === undefined) return `ServiceType.${key}: ItemSchedule.daysOnly(${num(v.days)}),`;
  return `ServiceType.${key}: ItemSchedule(${num(v.km)}${v.days === undefined ? '' : `, ${num(v.days)}`}),`;
}

function templateCode(b) {
  const m = b.maintenance;
  const keys = Object.keys(m.items).sort();
  for (const k of keys) if (!KEYS.has(k)) throw new Error(`${b.id}: unknown maintenance item "${k}"`);
  const name = [b.brand, b.model, b.variant].filter(Boolean).join(' ');
  const L = [];
  L.push('  ScheduleTemplate(');
  L.push(`    id: ${q(b.id)},`);
  L.push(field('name', q(name)));
  L.push(`    brand: ${q(b.brand)},`);
  L.push(`    region: ${q(m.source.region)},`);
  if (m.source.kind === 'manual') L.push('    verified: true,');
  L.push(field('source', q(sourceText(m))));
  L.push(listField('matchAny', matchKeys(b).map(q)));
  L.push('    overrides: {');
  for (const k of keys) L.push(`      ${itemLine(k, m.items[k])}`);
  L.push('    },');
  L.push('    enabledByDefault: {');
  L.push('      ..._commonEnabled,');
  // Items checked every service (< 5,000 km, e.g. valves every 3,000 km on Hero) stay
  // available in Customize checks but don't start on, so a new rider isn't flooded.
  for (const k of keys) if (!COMMON.has(k) && !(m.items[k].km < MIN_ENABLE_KM)) L.push(`      ServiceType.${k},`);
  L.push('    },');
  if (m.freeServices && m.freeServices.length) {
    L.push('    freeServices: [');
    for (const f of m.freeServices)
      L.push(`      FreeService(${num(f.minKm)}, ${num(f.maxKm)}${f.maxDays === undefined ? '' : `, ${num(f.maxDays)}`}),`);
    L.push('    ],');
  }
  L.push('  ),');
  return L.join('\n');
}

function generate(bikes) {
  const withMaint = bikes.filter((b) => b.maintenance);
  // Most specific key first: suggestTemplate takes the first template that matches.
  const longest = (b) => Math.max(...matchKeys(b).map((k) => k.length));
  withMaint.sort((a, b) => longest(b) - longest(a) || (a.id < b.id ? -1 : 1));
  const head = `// GENERATED — do not edit; run node scripts/sync_schedules.js
// Source: suggest.bike src/data/bikes.json (\`maintenance\` field).

part of 'schedule_templates.dart';

`;
  if (!withMaint.length) return `${head}const List<ScheduleTemplate> generatedScheduleTemplates = [];\n`;
  return `${head}const List<ScheduleTemplate> generatedScheduleTemplates = [\n${withMaint.map(templateCode).join('\n')}\n];\n`;
}

function defaultSrc() {
  try {
    const common = execFileSync('git', ['-C', ROOT, 'rev-parse', '--path-format=absolute', '--git-common-dir'],
      { encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'] }).trim();
    return path.join(path.dirname(common), '..', 'suggest.bike', 'src/data/bikes.json');
  } catch {
    return path.join(ROOT, '..', 'suggest.bike', 'src/data/bikes.json');
  }
}

function main(argv) {
  const check = argv.includes('--check');
  const i = argv.indexOf('--src');
  const src = i >= 0 ? path.resolve(argv[i + 1] || '') : defaultSrc();
  const outArg = argv.indexOf('--out');
  const out = outArg >= 0 ? path.resolve(argv[outArg + 1]) : OUT;
  if (!fs.existsSync(src)) {
    if (check) { console.log(`sync_schedules: ${src} not found; skipped.`); return 0; }
    console.error(`sync_schedules: ${src} not found (use --src <bikes.json>).`);
    return 1;
  }
  const next = generate(JSON.parse(fs.readFileSync(src, 'utf8')));
  const cur = fs.existsSync(out) ? fs.readFileSync(out, 'utf8') : '';
  if (check) {
    if (cur === next) { console.log('sync_schedules: up to date.'); return 0; }
    console.error('sync_schedules: schedule_templates.g.dart is stale; run node scripts/sync_schedules.js');
    return 1;
  }
  fs.writeFileSync(out, next);
  console.log(`sync_schedules: wrote ${path.relative(ROOT, out)}`);
  return 0;
}

if (require.main === module) process.exit(main(process.argv.slice(2)));
module.exports = { generate, matchKeys };
