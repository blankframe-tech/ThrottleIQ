'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const { spawnSync } = require('node:child_process');

const { planRefresh, backupEntries, osmDocId, parseArgs } = require('../oneoff/refresh_osm_places');
const { parseElement, toPlaceDocument, fetchOverpass, geohashEncode, SEED_AUTHOR, DHAKA_BBOX } =
  require('../oneoff/seed_dhaka_places');

const SCRIPT = path.join(__dirname, '..', 'oneoff', 'refresh_osm_places.js');

/** A small Overpass answer. 0.0001 degrees of latitude is about 11 m. */
const node = (id, lat, tags) => ({ type: 'node', id, lat, lon: 90.4, tags });
const ELEMENTS = [
  node(1, 23.7, { amenity: 'fuel', name: 'Same Pump' }),
  node(2, 23.71, { amenity: 'fuel', name: 'New Name', phone: '+880-new' }),
  node(3, 23.72, { shop: 'motorcycle_repair', name: 'Brand New Garage' }),
  node(4, 23.73, { shop: 'motorcycle_parts', name: 'Rider Knows It' }),
  node(5, 23.74, { amenity: 'fuel' }), // no name in OSM
  node(6, 23.7401, { amenity: 'fuel', name: 'Next To Five' }),
];
const file = {
  candidates: ELEMENTS.map(parseElement),
  bbox: DHAKA_BBOX,
  categories: ['fuel', 'garage', 'parts'],
};

const seeded = (id, element, extra = {}) => ({
  id,
  data: { ...toPlaceDocument(parseElement(element), { verified: true, createdAt: 0 }), ...extra },
});
const existing = () => [
  seeded('same', ELEMENTS[0]),
  seeded('old', node(2, 23.7105, { amenity: 'fuel', name: 'Old Name', phone: '+880-old', opening_hours: '24/7' })),
  seeded('five', ELEMENTS[4], { name: 'Named By Hand' }),
  seeded('gone', node(99, 23.75, { amenity: 'fuel', name: 'Closed Pump' })),
  seeded('elsewhere', node(98, 22.3, { amenity: 'fuel', name: 'Chattogram Pump' })),
  { id: 'rider', data: { name: 'My Parts Shop', category: 'parts', latitude: 23.7302, longitude: 90.4, createdBy: 'uid1' } },
];

test('planRefresh adds, updates, holds back near-copies and only lists what is gone', () => {
  const plan = planRefresh(file, existing());
  // node/6 is 11 m from node/5, but OSM has both, so it is a second place.
  assert.deepEqual(plan.creates.map((c) => c.osmId), ['node/3', 'node/6']);
  assert.deepEqual(plan.nearby.map((n) => [n.candidate.osmId, n.id]), [['node/4', 'rider']]);
  // OSM dropped the hours: ours stay. A nameless OSM entry never renames a place.
  assert.deepEqual(plan.updates, [{
    id: 'old',
    name: 'Old Name',
    patch: { name: 'New Name', phone: '+880-new', latitude: 23.71, longitude: 90.4, geohash: geohashEncode(23.71, 90.4, 9) },
  }]);
  assert.deepEqual(plan.gone.map((g) => g.id), ['gone']); // not the one outside the file's box
});

test('a second run after writing has nothing to do, and the backup puts updates back', () => {
  const places = existing();
  const before = structuredClone(places);
  const plan = planRefresh(file, places);
  const backup = backupEntries(plan.updates, new Map(places.map((p) => [p.id, p.data])));
  for (const u of plan.updates) Object.assign(places.find((p) => p.id === u.id).data, u.patch);
  for (const c of plan.creates) places.push({ id: osmDocId(c.osmId), data: toPlaceDocument(c, { verified: false, createdAt: 1 }) });

  const again = planRefresh(file, places);
  assert.deepEqual([again.creates, again.updates], [[], []]);

  for (const e of backup) Object.assign(places.find((p) => p.id === e.id).data, e.data);
  assert.deepEqual(places.slice(0, before.length), before);
});

test('only untouched places of the seed author are updated', () => {
  const stale = node(2, 23.71, { amenity: 'fuel', name: 'Old Name' });
  const updatesFor = (extra) => planRefresh(file, [seeded('x', stale, extra)]).updates.length;
  assert.equal(updatesFor({ createdBy: SEED_AUTHOR }), 1);
  assert.equal(updatesFor({ createdBy: 'uid1' }), 0); // a rider's own import
  assert.equal(updatesFor({ googlePlaceId: 'g1' }), 0); // revert_google_places.js compares its fields
  assert.equal(updatesFor({ updatedBy: 'admin' }), 0);
});

test('a small nudge of the pin is not a move', () => {
  const place = seeded('x', node(1, 23.7001, { amenity: 'fuel', name: 'Same Pump' })); // 11 m off
  assert.deepEqual(planRefresh(file, [place]).updates, []);
});

test('osmDocId matches PlaceRepository.osmDocId', () => {
  assert.equal(osmDocId('node/123'), 'osm_node_123');
});

test('dry run is the default; writing needs a backup file and the key', () => {
  assert.equal(parseArgs(['--from=a.json']).apply, false);
  assert.throws(() => parseArgs(['--from=a.json', '--apply']), /--backup/);
  assert.throws(() => parseArgs(['--from=a.json', '--limit=5']), /Unknown argument/);
  assert.throws(() => parseArgs([]), /--from/);

  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'osm-refresh-'));
  try {
    const from = path.join(dir, 'osm.json');
    fs.writeFileSync(from, JSON.stringify({ ...file, places: file.candidates }));
    const r = spawnSync(process.execPath, [SCRIPT, `--from=${from}`, '--apply', `--backup=${dir}/b.json`],
      { env: { PATH: process.env.PATH, FIREBASE_PROJECT_ID: 'throttleiqfb' }, encoding: 'utf8' });
    assert.equal(r.status, 1);
    assert.match(r.stderr, /GOOGLE_APPLICATION_CREDENTIALS/);
    assert.equal(fs.existsSync(`${dir}/b.json`), false);
  } finally {
    fs.rmSync(dir, { recursive: true });
  }
});

test('an Overpass answer cut short is an error, sent once', async (t) => {
  const reply = { elements: [ELEMENTS[0]], remark: 'runtime error: Query timed out in "query" at line 3 after 180 seconds.' };
  const mock = t.mock.method(globalThis, 'fetch', async () => new Response(JSON.stringify(reply)));
  await assert.rejects(fetchOverpass('q', 'http://overpass.invalid'), /stopped early/);
  assert.equal(mock.mock.callCount(), 1);
});
