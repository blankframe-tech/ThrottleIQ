#!/usr/bin/env node
'use strict';
const { initializeApp } = require('firebase-admin/app');
const { getFirestore } = require('firebase-admin/firestore');

/**
 * weekly_riders.js — the weekly riding riders (WRR) count for the Sunday row
 * in the post-launch plan.
 *
 * Counts the accounts with at least one finished ride that started in a
 * 7-day window (Dhaka days), from the backed-up `users/{uid}/rides`. Seeded QA
 * riders and the Play review account are left out; your own rides count.
 *
 * Read-only, and prints totals only: no uid, name, place or time of any ride.
 * It can read higher than Firebase Analytics, which misses auto-recorded rides
 * and opted-out riders, and lower while a phone has not synced yet.
 *
 * Usage (from scripts/):
 *   export GOOGLE_APPLICATION_CREDENTIALS=<service-account key, outside the repo>
 *   FIREBASE_PROJECT_ID=throttleiqfb node weekly_riders.js                    # the 7 days up to yesterday
 *   FIREBASE_PROJECT_ID=throttleiqfb node weekly_riders.js --end=2026-12-29   # the 7 days up to and including 29 Dec
 *
 * shortcut: one query per account, about 2 Firestore reads each (Spark allows
 * 50,000 a day); past ~5,000 accounts use a collection-group index instead.
 */

const fs = require('fs');

const EXPECTED_PROJECT_ID = 'throttleiqfb';
const DAY_MS = 24 * 60 * 60 * 1000;
const DHAKA_OFFSET_MS = 6 * 60 * 60 * 1000;
const CONCURRENT_QUERIES = 50;
const FINISHED = new Set(['completed', 'crash']);

/** The 7 Dhaka days ending with `end` (YYYY-MM-DD, default yesterday). */
function weekWindow(end, now = new Date()) {
  const last = end || new Date(now.getTime() + DHAKA_OFFSET_MS - DAY_MS).toISOString().slice(0, 10);
  const start = new Date(`${last}T00:00:00Z`);
  // Round-trips only for a real date: JS turns 2026-02-30 into 2 March.
  if (Number.isNaN(start.getTime()) || start.toISOString().slice(0, 10) !== last) {
    throw new Error(`--end must be a date like 2026-12-29 (got '${last}').`);
  }
  const until = new Date(start.getTime() + DAY_MS - DHAKA_OFFSET_MS);
  return {
    from: new Date(start.getTime() - 6 * DAY_MS).toISOString().slice(0, 10),
    to: last,
    since: new Date(until.getTime() - 7 * DAY_MS),
    until,
  };
}

/** Totals for one window. `reads` is what the run cost in Firestore reads. */
async function weeklyRiders(db, { since, until }) {
  const users = await db.collection('users').select('qaSeed', 'playReviewAccount').get();
  const accounts = users.docs.filter((d) => !d.get('qaSeed') && !d.get('playReviewAccount'));
  const totals = { accounts: accounts.length, riders: 0, rides: 0, reads: users.size };
  for (let i = 0; i < accounts.length; i += CONCURRENT_QUERIES) {
    // start_time is a UTC ISO string (RideModel.toMap), so it compares as text.
    const snaps = await Promise.all(accounts.slice(i, i + CONCURRENT_QUERIES).map((d) =>
      d.ref.collection('rides')
        .where('start_time', '>=', since.toISOString())
        .where('start_time', '<', until.toISOString())
        .select('status')
        .get()));
    for (const snap of snaps) {
      const rides = snap.docs.filter((r) => FINISHED.has(r.get('status'))).length;
      totals.rides += rides;
      if (rides > 0) totals.riders += 1;
      totals.reads += Math.max(1, snap.size); // an empty query is billed as one read
    }
  }
  return totals;
}

function fail(message) {
  console.error(`\n  ERROR  ${message}\n`);
  process.exit(1);
}

async function main() {
  const args = process.argv.slice(2);
  const unknown = args.find((a) => !a.startsWith('--end='));
  if (unknown) fail(`Unknown argument: ${unknown}`);
  const window = weekWindow(args.length ? args[0].slice('--end='.length) : undefined);
  if (process.env.FIREBASE_PROJECT_ID !== EXPECTED_PROJECT_ID) {
    fail(`FIREBASE_PROJECT_ID must be '${EXPECTED_PROJECT_ID}'.`);
  }
  if (!process.env.FIRESTORE_EMULATOR_HOST) {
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
  const { from, to } = window;
  console.log(JSON.stringify({ from, to, ...(await weeklyRiders(getFirestore(), window)) }, null, 2));
}

module.exports = { weekWindow, weeklyRiders };

if (require.main === module) {
  main().catch((e) => fail(e.message));
}
