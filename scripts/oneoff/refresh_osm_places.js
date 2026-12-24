#!/usr/bin/env node
'use strict';
const { initializeApp } = require('firebase-admin/app');
const { getFirestore, Timestamp } = require('firebase-admin/firestore');

/**
 * refresh_osm_places.js — brings the OpenStreetMap places in `places` up to
 * date from a reviewed file (`seed_dhaka_places.js --out=<file>`).
 *
 *   - Adds OSM places not in the directory yet, unless a place that is not in
 *     the file (a rider's, an import's) sits within MATCH_RADIUS_M.
 *   - Updates the places this seed author created where OSM now says something
 *     else. An empty OSM field never clears ours.
 *   - Lists seeded places OSM no longer has. It never deletes one.
 *
 * Safety:
 *   - Dry run is the DEFAULT: reads only. Writes need --apply, --backup=<new file>
 *     and a key for throttleiqfb.
 *   - The backup holds the old value of every updated field, in the format
 *     `revert_google_places.js --restore=<backup> [--apply]` puts back.
 *   - Each update carries the doc's read time as a precondition; each new place
 *     has the app's own OSM doc id, so nothing is overwritten or added twice.
 *
 * Usage: scripts/README.md. OSM data is ODbL 1.0, © OpenStreetMap contributors.
 */

const fs = require('fs');
const {
  geohashEncode,
  loadCandidatesFile,
  toPlaceDocument,
  SEED_AUTHOR,
  OSM_ATTRIBUTION,
} = require('./seed_dhaka_places');
const { distanceM } = require('./import_google_places');
const { writeAll } = require('./revert_google_places');

const EXPECTED_PROJECT_ID = 'throttleiqfb';
const COLLECTION = 'places';
const MATCH_RADIUS_M = 60;
/** Mappers nudge pins and redraw outlines; a smaller move isn't worth a write. */
const MOVED_M = 20;

/** PlaceRepository.osmDocId: the id an in-app import gives the same place. */
const osmDocId = (osmId) => `osm_${osmId.replaceAll('/', '_')}`;

/** The fields of a seeded place that OSM candidate `c` changes. */
function changedFields(data, c) {
  const patch = {};
  // `_named: false` means the name is only our own "Fuel"/"Garage"/"Parts".
  if (c._named !== false && c.name !== data.name) patch.name = c.name;
  for (const f of ['category', 'address', 'phone', 'hours']) {
    if (c[f] && c[f] !== data[f]) patch[f] = c[f];
  }
  if (distanceM(data.latitude, data.longitude, c.latitude, c.longitude) > MOVED_M) {
    patch.latitude = c.latitude;
    patch.longitude = c.longitude;
    patch.geohash = geohashEncode(c.latitude, c.longitude, 9);
  }
  return patch;
}

/**
 * Pure planning step. `file` is { candidates, bbox, categories }; `existing` is
 * [{id, data}] for every place doc. Returns { creates: [candidate],
 * nearby: [{candidate, id, name}], updates: [{id, name, patch}],
 * gone: [{id, name, osmId}] }.
 */
function planRefresh({ candidates, bbox, categories }, existing) {
  const inOsm = new Map(candidates.map((c) => [c.osmId, c]));
  const known = new Set(existing.map((p) => p.data.osmId).filter(Boolean));
  // Two OSM ids are two places, however close; anything else may be a copy.
  const notInOsm = existing.filter((p) => !inOsm.has(p.data.osmId));

  const creates = [];
  const nearby = [];
  for (const c of inOsm.values()) {
    if (known.has(c.osmId)) continue;
    const twin = notInOsm.find((p) => p.data.category === c.category &&
      distanceM(c.latitude, c.longitude, p.data.latitude, p.data.longitude) <= MATCH_RADIUS_M);
    if (twin) nearby.push({ candidate: c, id: twin.id, name: twin.data.name });
    else creates.push(c);
  }

  const updates = [];
  const gone = [];
  for (const { id, data } of existing) {
    if (data.createdBy !== SEED_AUTHOR) continue;
    const c = inOsm.get(data.osmId);
    if (c) {
      if (data.googlePlaceId || data.updatedBy) continue;
      const patch = changedFields(data, c);
      if (Object.keys(patch).length) updates.push({ id, name: data.name, patch });
    } else if (categories.includes(data.category) &&
        data.latitude >= bbox.south && data.latitude <= bbox.north &&
        data.longitude >= bbox.west && data.longitude <= bbox.east) {
      gone.push({ id, name: data.name, osmId: data.osmId });
    }
  }
  return { creates, nearby, updates, gone };
}

/** What `revert_google_places.js --restore` writes back. `docs` maps id -> data as read. */
function backupEntries(updates, docs) {
  return updates.map(({ id, patch }) => ({
    id,
    action: 'clear',
    data: Object.fromEntries(Object.keys(patch).map((f) => [f, docs.get(id)[f] ?? null])),
  }));
}

function fail(message) {
  console.error(`\n  ERROR  ${message}\n`);
  process.exit(1);
}

function parseArgs(argv) {
  const opts = { from: '', backup: '', apply: false };
  for (const arg of argv) {
    if (arg === '--apply') opts.apply = true;
    else if (arg.startsWith('--from=')) opts.from = arg.slice('--from='.length);
    else if (arg.startsWith('--backup=')) opts.backup = arg.slice('--backup='.length);
    else throw new Error(`Unknown argument: ${arg}`);
  }
  if (!opts.from) throw new Error('--from=<file> is required (from seed_dhaka_places.js --out=<file>).');
  if (opts.apply && !opts.backup) throw new Error('--apply needs --backup=<new file>.');
  return opts;
}

async function main() {
  const { from, backup, apply } = parseArgs(process.argv.slice(2));
  if (backup && fs.existsSync(backup)) fail(`${backup} already exists; pick a new file.`);
  const file = loadCandidatesFile(from);
  if (!file.bbox || !file.categories) fail(`${from} does not say which area it covers; make it with seed_dhaka_places.js --out=.`);
  if (process.env.FIREBASE_PROJECT_ID !== EXPECTED_PROJECT_ID) {
    fail(`FIREBASE_PROJECT_ID must be '${EXPECTED_PROJECT_ID}'.`);
  }
  const emulator = process.env.FIRESTORE_EMULATOR_HOST;
  if (!emulator) {
    const keyPath = process.env.GOOGLE_APPLICATION_CREDENTIALS;
    if (!keyPath) fail('Set GOOGLE_APPLICATION_CREDENTIALS to the service-account key.');
    let projectId;
    try {
      projectId = JSON.parse(fs.readFileSync(keyPath, 'utf8')).project_id;
    } catch (e) {
      // Not e.message: a JSON parse error quotes the file, and it is a key.
      fail(`Cannot read the service-account key (${e.code || 'not valid JSON'}).`);
    }
    if (projectId !== EXPECTED_PROJECT_ID) fail(`The key is not for '${EXPECTED_PROJECT_ID}'.`);
  }

  initializeApp({ projectId: EXPECTED_PROJECT_ID });
  const db = getFirestore();
  const ref = (id) => db.collection(COLLECTION).doc(id);

  const snap = await db.collection(COLLECTION).get();
  const plan = planRefresh(file, snap.docs.map((d) => ({ id: d.id, data: d.data() })));

  console.log(`  ${apply ? 'WRITING' : 'DRY RUN'} (${emulator ? `emulator ${emulator}` : 'PRODUCTION'}) — ${snap.size} places, ${file.candidates.length} from OSM`);
  console.log(`  Data: ${OSM_ATTRIBUTION}`);
  console.log(`  New places to add:       ${plan.creates.length}`);
  for (const c of plan.creates) console.log(`    + ${c.osmId}  ${c.category}  ${c.name}`);
  console.log(`  Held back, one is there: ${plan.nearby.length}`);
  for (const n of plan.nearby) console.log(`    ~ ${n.candidate.osmId}  ${n.candidate.name}  (within ${MATCH_RADIUS_M} m of ${n.id} "${n.name}")`);
  console.log(`  Places to update:        ${plan.updates.length}`);
  for (const u of plan.updates) console.log(`    * ${u.id}  ${u.name}  ${JSON.stringify(u.patch)}`);
  console.log(`  Gone from OSM, kept:     ${plan.gone.length}`);
  for (const g of plan.gone) console.log(`    ? ${g.id}  ${g.name}  (${g.osmId})`);
  if (!apply) return console.log('\n  Nothing written. Re-run with --apply --backup=<new file> to write.');
  if (plan.creates.length + plan.updates.length === 0) return console.log('  Nothing to do.');

  const docs = new Map(snap.docs.map((d) => [d.id, d]));
  const entries = backupEntries(plan.updates, new Map(snap.docs.map((d) => [d.id, d.data()])));
  fs.writeFileSync(backup, JSON.stringify(entries, null, 1), { flag: 'wx', mode: 0o600 });
  const createdAt = Timestamp.now();
  console.log(`  Backup: ${backup}   createdAt of the new places: ${createdAt.toDate().toISOString()}`);
  const [done, skipped] = await writeAll(db, [
    // No updatedAt: it would make every phone pull every change at once (Spark's daily reads).
    ...plan.creates.map((c) => ({
      id: osmDocId(c.osmId),
      run: (w) => w.create(ref(osmDocId(c.osmId)), toPlaceDocument(c, { verified: false, createdAt })),
    })),
    ...plan.updates.map(({ id, patch }) => ({
      id,
      run: (w) => w.update(ref(id), patch, { lastUpdateTime: docs.get(id).updateTime }),
    })),
  ]);
  console.log(`  Wrote ${done.length}; skipped ${skipped.length} (changed during the run; re-run to retry)`);
  for (const s of skipped) console.log(`    - ${s}`);
}

module.exports = { planRefresh, changedFields, backupEntries, osmDocId, parseArgs };

if (require.main === module) {
  main().catch((e) => fail(e.message));
}
