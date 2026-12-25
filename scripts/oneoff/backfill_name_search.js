#!/usr/bin/env node
'use strict';
/**
 * backfill_name_search.js — writes `nameSearch` (the name prefixes rider search
 * looks up) on `users/{uid}` profiles where it is missing or out of date, so
 * riders are found by name before they next sign in on a build that writes it.
 *
 * Dry run by default, idempotent, and a profile edited mid-run is skipped.
 * Deploy firestore.rules and the index first. Run it again once most riders
 * have build 54: older builds don't write the field.
 *
 * Usage (from scripts/):
 *   export GOOGLE_APPLICATION_CREDENTIALS=<service-account key>
 *   node oneoff/backfill_name_search.js --project=throttleiqfb
 *   node oneoff/backfill_name_search.js --project=throttleiqfb --yes-i-really-mean-it
 */

// Mirrors app/lib/features/profile/domain/rider_names.dart; both are tested
// against test/fixtures/name_search.json.
const ACCENTS = {
  'àáâãäåā': 'a', 'çćč': 'c', 'èéêëēę': 'e', 'ìíîïī': 'i', 'ñń': 'n', 'òóôõöøō': 'o',
  'ùúûüū': 'u', 'ýÿ': 'y', 'šś': 's', 'žźż': 'z',
};
const PLAIN = new Map(Object.entries(ACCENTS).flatMap(([from, to]) => [...from].map((c) => [c, to])));
const MAX_KEY = 15;

const normalise = (s) => [...s.toLowerCase()].map((c) => PLAIN.get(c) ?? c).join('')
  .trim().replace(/\s+/g, ' ');

function nameSearchKeys(displayName, nickname) {
  const keys = new Set();
  for (const name of [displayName, nickname]) {
    const words = normalise(typeof name === 'string' ? name : '').split(' ');
    for (let i = 0; i < Math.min(words.length, 5); i++) {
      const tail = [...words.slice(i).join(' ')].slice(0, MAX_KEY);
      for (let n = 1; n <= tail.length; n++) keys.add(tail.slice(0, n).join(''));
    }
  }
  return [...keys];
}

function needsBackfill(data) {
  return JSON.stringify(data.nameSearch ?? null) !== JSON.stringify(nameSearchKeys(data.displayName, data.nickname));
}

async function backfill(db, { write = false } = {}) {
  const snap = await db.collection('users').get(); // shortcut: one read of every profile, page it past ~50k riders
  const todo = snap.docs.filter((d) => needsBackfill(d.data()));
  const result = { scanned: snap.size, stale: todo.length, written: 0, skipped: [] };
  if (!write) return result;
  for (const doc of todo) {
    const { displayName, nickname } = doc.data();
    try {
      await doc.ref.update({ nameSearch: nameSearchKeys(displayName, nickname) }, { lastUpdateTime: doc.updateTime });
      result.written += 1;
    } catch (e) {
      if (e.code !== 9) throw e; // 9: failed precondition, the rider edited it just now
      result.skipped.push(doc.id);
    }
  }
  return result;
}

async function main() {
  const { parseArgs } = require('./backfill_users_visibility.js');
  const opts = parseArgs(process.argv.slice(2));
  if (!opts.project) throw new Error('Pass --project=<firebase project id>.');
  if (!process.env.FIRESTORE_EMULATOR_HOST) {
    const key = JSON.parse(require('node:fs').readFileSync(process.env.GOOGLE_APPLICATION_CREDENTIALS ?? '', 'utf8'));
    if (key.project_id !== opts.project) throw new Error(`The key is for '${key.project_id}', not '${opts.project}'.`);
  }
  const { initializeApp } = require('firebase-admin/app');
  const { getFirestore } = require('firebase-admin/firestore');
  const r = await backfill(getFirestore(initializeApp({ projectId: opts.project })), { write: opts.confirmed });
  console.log(`Scanned ${r.scanned} profiles; ${r.stale} need name search; wrote ${r.written}; skipped ${r.skipped.length}.`);
  if (!opts.confirmed) console.log('Dry run: nothing changed. Add --yes-i-really-mean-it to write.');
}

module.exports = { nameSearchKeys, needsBackfill, backfill };
if (require.main === module) main().catch((e) => { console.error(e.message); process.exitCode = 1; });
