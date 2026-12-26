#!/usr/bin/env node
'use strict';
// What Google Play has live, and the store pages from the repo.
//
//   node scripts/play_store.js status              live builds, countries, store languages
//   node scripts/play_store.js listings            Play checks every store page; nothing is published
//   node scripts/play_store.js listings --commit   the same, then sends them to Google's review
//
// Store text comes from play_listing_v1/<lang>.md. Signs in through gcloud as
// PLAY_SERVICE_ACCOUNT, exported or in the git-ignored secret/play.env.

const fs = require('node:fs');
const path = require('node:path');
const { execFileSync } = require('node:child_process');

const ROOT = path.join(__dirname, '..');
const PACK = path.join(ROOT, 'DOCS', 'General', 'Files for Stores',
  'store_listing', 'play_listing_v1');
const API = 'https://androidpublisher.googleapis.com/androidpublisher/v3/applications/com.bft.throttleiq/';
const LIMITS = { title: 30, shortDescription: 80, fullDescription: 4000 };
const TRIES = 6;

/** One listing per Play language in the text of <lang>.md. */
function parseListing(lang, text) {
  const field = (name) => {
    const m = text.match(new RegExp(`<!-- ${name} -->\\n([\\s\\S]*?)\\n<!-- /${name} -->`));
    if (!m) throw new Error(`${lang}.md: no ${name}`);
    return m[1].trim();
  };
  const tags = { en: ['en-US'], bn: ['bn-BD'] }[lang] ??
    text.match(/^Play language: (.+?)\. Same/m)?.[1].split(' and ');
  if (!tags) throw new Error(`${lang}.md: no "Play language:" line`);
  const listing = { title: field('title'), shortDescription: field('short'), fullDescription: field('full') };
  for (const [key, max] of Object.entries(LIMITS)) {
    if ([...listing[key]].length > max) throw new Error(`${lang}.md: ${key} is over ${max} characters`);
  }
  return tags.map((language) => ({ language, ...listing }));
}

function account() {
  if (process.env.PLAY_SERVICE_ACCOUNT) return process.env.PLAY_SERVICE_ACCOUNT;
  const file = path.join(ROOT, 'secret', 'play.env');
  const m = fs.existsSync(file) && fs.readFileSync(file, 'utf8').match(/^PLAY_SERVICE_ACCOUNT=(.+)$/m);
  if (!m) throw new Error('Set PLAY_SERVICE_ACCOUNT, or put it in secret/play.env.');
  return m[1].trim();
}

/** Play drops connections often. A commit is never repeated: it may have gone through. */
function client(token, { fetchFn = fetch, waitMs = 2000 } = {}) {
  return async (method, route, body) => {
    for (let i = 1; ; i++) {
      let res;
      let text;
      try {
        res = await fetchFn(API + route, {
          method,
          headers: { Authorization: `Bearer ${token}`, 'Content-Type': 'application/json' },
          body: body && JSON.stringify(body),
          signal: AbortSignal.timeout(15000),
        });
        text = await res.text();
      } catch (e) {
        if (route.endsWith(':commit')) {
          throw new Error('No answer to the commit. It may have gone through: run "status" before trying again.');
        }
        if (i === TRIES) throw e;
        await new Promise((r) => setTimeout(r, waitMs));
        continue;
      }
      if (!res.ok) throw new Error(`${method} ${route}: ${res.status} ${text.slice(0, 500)}`);
      return text ? JSON.parse(text) : {};
    }
  };
}

async function status(call, edit) {
  const { tracks = [] } = await call('GET', `edits/${edit}/tracks`);
  for (const t of tracks) {
    for (const r of t.releases ?? []) console.log(`${t.track}: ${(r.versionCodes ?? []).join(', ') || 'no build'} (${r.status})`);
  }
  const { countries = [] } = await call('GET', `edits/${edit}/countryAvailability/production`);
  console.log(`production countries: ${countries.length}`);
  const { listings = [] } = await call('GET', `edits/${edit}/listings`);
  console.log(`store pages (${listings.length}): ${listings.map((l) => l.language).sort().join(', ')}`);
}

/** Returns whether the edit was committed. */
async function publish(call, edit, commit) {
  const pages = fs.readdirSync(PACK).filter((f) => /^[a-z]{2}\.md$/.test(f)).sort()
    .flatMap((f) => parseListing(f.slice(0, 2), fs.readFileSync(path.join(PACK, f), 'utf8')));
  const { listings = [] } = await call('GET', `edits/${edit}/listings`);
  const live = new Map(listings.map((l) => [l.language, l]));
  for (const page of pages) {
    const old = live.get(page.language);
    const changed = Object.keys(LIMITS).filter((k) => (old?.[k] ?? '').trim() !== page[k]);
    if (!changed.length) continue;
    console.log(`${page.language}: ${old ? changed.join(', ') : 'new page'}`);
    // A PUT replaces the page, so the video link has to go along.
    await call('PUT', `edits/${edit}/listings/${page.language}`, old?.video ? { ...page, video: old.video } : page);
  }
  await call('POST', `edits/${edit}:validate`);
  console.log(`Play accepts all ${pages.length} pages.`);
  if (!commit) { console.log('Nothing published. Add --commit to send them.'); return false; }
  await call('POST', `edits/${edit}:commit`);
  console.log("Sent to Google's review.");
  return true;
}

async function main([command, ...flags]) {
  if (!['status', 'listings'].includes(command)) throw new Error('Usage: node scripts/play_store.js status | listings [--commit]');
  const token = execFileSync('gcloud', ['auth', 'print-access-token', `--account=${account()}`,
    '--scopes=https://www.googleapis.com/auth/androidpublisher'], { encoding: 'utf8' }).trim();
  const call = client(token);
  const { id } = await call('POST', 'edits');
  let committed = false;
  try {
    if (command === 'status') await status(call, id);
    else committed = await publish(call, id, flags.includes('--commit'));
  } finally {
    // A leftover draft expires by itself; don't hide the real error.
    if (!committed) await call('DELETE', `edits/${id}`).catch(() => {});
  }
}

if (require.main === module) main(process.argv.slice(2)).catch((e) => { console.error(e.message); process.exit(1); });
module.exports = { parseListing, client };
