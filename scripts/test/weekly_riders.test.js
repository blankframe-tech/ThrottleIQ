'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('node:path');
const { spawnSync } = require('node:child_process');

const { weekWindow, weeklyRiders } = require('../weekly_riders');

const SCRIPT = path.join(__dirname, '..', 'weekly_riders.js');

/** Only the read calls the script may use: anything else (set, update…) throws as undefined. */
function fakeDb(users) {
  const doc = (data) => ({ get: (field) => data[field] });
  const query = (rows, wrap) => ({
    where: (field, op, value) =>
      query(rows.filter((r) => (op === '>=' ? r[field] >= value : r[field] < value)), wrap),
    select: () => query(rows, wrap),
    get: async () => ({ size: rows.length, docs: rows.map(wrap) }),
  });
  return {
    collection: (name) => {
      assert.equal(name, 'users');
      return query(users, (u) => ({
        ...doc(u),
        ref: {
          collection: (sub) => {
            assert.equal(sub, 'rides');
            return query(u.rides || [], doc);
          },
        },
      }));
    },
  };
}

test('weekWindow covers 7 whole Dhaka days', () => {
  const w = weekWindow('2026-12-29');
  assert.equal(w.from, '2026-12-23');
  assert.equal(w.to, '2026-12-29');
  assert.equal(w.since.toISOString(), '2026-12-22T18:00:00.000Z'); // 23 Dec 00:00 in Dhaka
  assert.equal(w.until.toISOString(), '2026-12-29T18:00:00.000Z');
  // 20:00 UTC on the 23rd is already the 24th in Dhaka, so yesterday is the 23rd.
  assert.equal(weekWindow(undefined, new Date('2026-12-23T20:00:00Z')).to, '2026-12-23');
  for (const bad of ['29 Dec', '2026-02-30', '2026-13-01']) assert.throws(() => weekWindow(bad), /--end/);
});

test('weeklyRiders counts riders with a finished ride in the window, once each', async () => {
  const ride = (start_time, status = 'completed') => ({ start_time, status });
  const db = fakeDb([
    { displayName: 'Two Rides', rides: [ride('2026-12-22T18:00:00.000Z'), ride('2026-12-29T17:59:59.999Z', 'crash')] },
    { displayName: 'Outside', rides: [ride('2026-12-22T17:59:59.000Z'), ride('2026-12-29T18:00:00.000Z')] },
    { displayName: 'Unfinished', rides: [ride('2026-12-25T10:00:00.000Z', 'active')] },
    { displayName: 'No Rides' },
    { displayName: 'Seeded', qaSeed: true, rides: [ride('2026-12-25T10:00:00.000Z')] },
    { displayName: 'Play Reviewer', playReviewAccount: true, rides: [ride('2026-12-25T10:00:00.000Z')] },
  ]);
  const totals = await weeklyRiders(db, weekWindow('2026-12-29'));
  // Exact shape: totals only, nothing about any one rider.
  assert.deepEqual(totals, { accounts: 4, riders: 1, rides: 2, reads: 6 + 2 + 1 + 1 + 1 });
});

test('weeklyRiders handles more accounts than one round of queries', async () => {
  const users = Array.from({ length: 120 }, () => ({ rides: [{ start_time: '2026-12-25T10:00:00.000Z', status: 'completed' }] }));
  assert.equal((await weeklyRiders(fakeDb(users), weekWindow('2026-12-29'))).riders, 120);
});

test('the script refuses without the project id, the key, or a readable key', () => {
  const run = (env, ...args) =>
    spawnSync(process.execPath, [SCRIPT, ...args], { env: { PATH: process.env.PATH, ...env }, encoding: 'utf8' });
  assert.match(run({}).stderr, /FIREBASE_PROJECT_ID/);
  assert.match(run({ FIREBASE_PROJECT_ID: 'throttleiqfb' }).stderr, /GOOGLE_APPLICATION_CREDENTIALS/);
  const notAKey = run({ FIREBASE_PROJECT_ID: 'throttleiqfb', GOOGLE_APPLICATION_CREDENTIALS: SCRIPT });
  assert.equal(notAKey.status, 1);
  assert.match(notAKey.stderr, /not valid JSON/);
  assert.doesNotMatch(notAKey.stderr, /env node/); // never echoes the file
  assert.match(run({ FIREBASE_PROJECT_ID: 'throttleiqfb' }, '--csv').stderr, /Unknown argument/);
});
