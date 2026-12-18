#!/usr/bin/env node
'use strict';

/**
 * seed_suggest_bike_guides.js — post the owner's suggest.bike guides into the
 * forum Hubs, one post per article, in the best-fitting board.
 *
 * The posts are a reviewed snapshot in oneoff/data/suggest_bike_posts.json
 * (exactly what gets written). Two kinds of entry:
 *   - `sb_maint_*`: generated from suggest.bike's src/lib/maintenance-posts.ts
 *     by `--build=<suggest.bike repo>` (EN, then BN, then links back).
 *   - `sb_guide_*`: hand-written summaries of the /guide/ pages (licence,
 *     fines, e-fines, speed limits). `--build` keeps them as they are.
 *
 * Usage (from scripts/):
 *   node oneoff/seed_suggest_bike_guides.js                       # dry run, offline
 *   node oneoff/seed_suggest_bike_guides.js --build=<suggest.bike> # refresh the snapshot
 *   FIREBASE_PROJECT_ID=throttleiqfb GOOGLE_APPLICATION_CREDENTIALS=<key.json> \
 *     node oneoff/seed_suggest_bike_guides.js --author-uid=<uid> --yes-i-really-mean-it
 *
 * Safety posture (same as the other seed scripts):
 *   - Dry run is the DEFAULT and touches no network.
 *   - Writing needs --yes-i-really-mean-it, FIREBASE_PROJECT_ID=throttleiqfb
 *     and --author-uid (the account the posts are by; its users/{uid}
 *     displayName/photoUrl become the byline, like the app's createPost).
 *   - Idempotent: deterministic doc ids (`forums/{home}/posts/sb_*`); a post
 *     that already exists is skipped, so a re-run never duplicates.
 *   - Each write mirrors ForumRepository.createPost: post + the home forum's
 *     postCount +1 / lastPostId in one transaction; a missing board doc is
 *     created with getOrCreateGeneralForum's fields.
 *   - Tagged `seedSource: 'suggest.bike'`: one collectionGroup('posts') query
 *     finds them all again.
 */

const fs = require('fs');
const path = require('path');

const EXPECTED_PROJECT_ID = 'throttleiqfb';
const SEED_SOURCE = 'suggest.bike';
const SITE = 'https://suggest.bike';
const DATA_FILE = path.join(__dirname, 'data', 'suggest_bike_posts.json');

// Mirrors firestore.rules' post create caps and forum_directory.dart.
const MAX_TITLE = 300;
const MAX_BODY = 20000;
const MAX_ALSO_IN = 4; // kForumPostMaxGroups (5) minus the home forum
const ALL_RIDERS = 'all_riders';
// generalForumSlug(topic) -> topic, for the boards this seed uses.
const BOARDS = {
  maintenance: 'Maintenance',
  spark_plug_corner: 'Spark Plug Corner',
  riding_skills: 'Riding Skills',
  engine_oil_review: 'Engine Oil Review',
  mileage_tips: 'Mileage Tips',
  all_riders: 'All Riders',
};

// Maintenance slug -> [home board, alsoIn[], postType]. Unlisted slugs fail the build.
const MAINT_MAP = {
  'tyre-pressure': ['maintenance', [], 'diyGuide'],
  'chain-clean-and-lube': ['maintenance', [], 'diyGuide'],
  'engine-oil': ['engine_oil_review', ['maintenance'], 'diyGuide'],
  brakes: ['maintenance', [], 'diyGuide'],
  'battery-and-starting': ['spark_plug_corner', ['maintenance'], 'diyGuide'],
  'monsoon-riding-and-care': ['maintenance', ['riding_skills'], 'diyGuide'],
  'air-filter': ['maintenance', [], 'diyGuide'],
  'toolkit-and-monthly-checklist': ['maintenance', [], 'diyGuide'],
  'spark-plug': ['spark_plug_corner', ['maintenance'], 'diyGuide'],
  'coolant-and-radiator': ['maintenance', [], 'diyGuide'],
  'clutch-and-throttle-cables': ['maintenance', [], 'diyGuide'],
  'headlight-bulb-and-fuse': ['spark_plug_corner', ['maintenance'], 'diyGuide'],
  'washing-your-bike': ['maintenance', [], 'diyGuide'],
  'long-term-storage': ['maintenance', [], 'diyGuide'],
  'winter-starting': ['maintenance', ['spark_plug_corner'], 'diyGuide'],
  'free-services-explained': ['maintenance', [], 'general'],
  'workshop-bill-and-upselling': ['maintenance', [], 'general'],
  'genuine-vs-duplicate-parts': ['maintenance', [], 'general'],
  'fuel-and-mileage-habits': ['mileage_tips', [], 'general'],
  'warranty-what-voids-it': ['maintenance', [], 'general'],
  'helmet-buying-and-care': ['riding_skills', [], 'gearReview'],
  'helmet-standards-bsti-ece-22-06': ['riding_skills', [], 'gearReview'],
  'rain-and-fog-riding': ['riding_skills', [], 'general'],
  'night-riding': ['riding_skills', [], 'general'],
  'emergency-braking': ['riding_skills', [], 'general'],
  'pillion-and-luggage': ['riding_skills', [], 'general'],
  'after-a-crash-or-breakdown': ['riding_skills', [], 'general'],
  'clutchless-shifting': ['riding_skills', [], 'general'],
  'used-check-carb': [ALL_RIDERS, ['maintenance'], 'general'],
  'used-check-air-cooled-fi': [ALL_RIDERS, ['maintenance'], 'general'],
  'used-check-oil-cooled-fi': [ALL_RIDERS, ['maintenance'], 'general'],
  'used-check-liquid-cooled': [ALL_RIDERS, ['maintenance'], 'general'],
};

const BN_DIGITS = '০১২৩৪৫৬৭৮৯';
/** suggest.bike's bnNumerals: the BN pages show Bangla digits. */
const bnNumerals = (s) => s.replace(/[0-9]/g, (d) => BN_DIGITS[d]);

/** One maintenance post (suggest.bike `Post`) -> forum post fields. */
function renderMaintenancePost(p) {
  const mapped = MAINT_MAP[p.slug];
  if (!mapped) throw new Error(`No hub mapping for maintenance slug '${p.slug}'`);
  const [forumId, alsoIn, postType] = mapped;
  const lang = (i) => {
    const t = (pair) => (i === 1 ? bnNumerals(pair[1]) : pair[0]);
    const h = i === 1
      ? ['যা লাগবে', 'ধাপগুলো', 'সাধারণ ভুল', 'কখন মেকানিকের কাছে যাবেন']
      : ['What you need', 'Steps', 'Common mistakes', 'When to go to a mechanic'];
    const out = [t(p.summary)];
    if (p.need?.length) out.push(`${h[0]}:\n${p.need.map((x) => `• ${t(x)}`).join('\n')}`);
    out.push(`${h[1]}:\n${p.steps.map((x, n) => `${i === 1 ? bnNumerals(String(n + 1)) : n + 1}. ${t(x)}`).join('\n')}`);
    if (p.avoid?.length) out.push(`${h[2]}:\n${p.avoid.map((x) => `• ${t(x)}`).join('\n')}`);
    if (p.mechanic?.length) out.push(`${h[3]}:\n${p.mechanic.map((x) => `• ${t(x)}`).join('\n')}`);
    return out.join('\n\n');
  };
  const en = `${SITE}/maintenance/${p.slug}/`;
  const bn = `${SITE}/bn/maintenance/${p.slug}/`;
  return {
    id: `sb_maint_${p.slug.replace(/-/g, '_')}`,
    forumId,
    alsoIn,
    postType,
    title: `${p.title[0]} · ${p.title[1]}`,
    body: [
      lang(0),
      '— বাংলা —',
      lang(1),
      `${p.figures?.length ? 'Full guide with pictures / ছবিসহ পুরো গাইড' : 'Full guide / পুরো গাইড'}:\n${en}\n${bn}`,
    ].join('\n\n'),
  };
}

/** Problems that would make Firestore (or the app) reject or hide a post. */
function validatePosts(posts) {
  const errors = [];
  const ids = new Set();
  for (const p of posts) {
    const where = p.id || '(no id)';
    if (!/^sb_[a-z0-9_]+$/.test(p.id || '')) errors.push(`${where}: bad id`);
    if (ids.has(p.id)) errors.push(`${where}: duplicate id`);
    ids.add(p.id);
    if (!BOARDS[p.forumId]) errors.push(`${where}: unknown forum '${p.forumId}'`);
    if (!Array.isArray(p.alsoIn) || p.alsoIn.length > MAX_ALSO_IN) errors.push(`${where}: alsoIn must be a list of ≤${MAX_ALSO_IN}`);
    for (const f of p.alsoIn || []) {
      if (!BOARDS[f] || f === ALL_RIDERS || f === p.forumId) errors.push(`${where}: bad alsoIn '${f}'`);
    }
    if (!['troubleshoot', 'diyGuide', 'gearReview', 'general'].includes(p.postType)) errors.push(`${where}: bad postType`);
    if (typeof p.title !== 'string' || !p.title.trim() || p.title.length > MAX_TITLE) errors.push(`${where}: title empty or > ${MAX_TITLE}`);
    if (typeof p.body !== 'string' || !p.body.trim() || p.body.length > MAX_BODY) errors.push(`${where}: body empty or > ${MAX_BODY}`);
    if (typeof p.body === 'string' && !/https:\/\/suggest\.bike\//.test(p.body)) errors.push(`${where}: body has no suggest.bike link`);
  }
  return errors;
}

/** Post doc fields, as newForumPostFields + createPost write them. */
function toPostDoc(p, author, now, serverTimestamp) {
  return {
    forumId: p.forumId,
    userId: author.uid,
    userName: author.name,
    userPhotoUrl: author.photoUrl,
    title: p.title,
    body: p.body,
    replyCount: 0,
    upvotes: 0,
    downvotes: 0,
    postType: p.postType,
    isSolved: false,
    ...(p.alsoIn.length ? { alsoIn: p.alsoIn } : {}),
    createdAt: serverTimestamp,
    writtenAt: now,
    seedSource: SEED_SOURCE,
  };
}

/** getOrCreateGeneralForum's fields for a board doc that doesn't exist yet. */
function generalForumDoc(forumId, serverTimestamp) {
  const topic = BOARDS[forumId];
  return {
    type: 'general', brand: '', model: null, topic, displayName: topic,
    followerCount: 0, postCount: 0, createdAt: serverTimestamp,
  };
}

async function build(suggestBikeRepo) {
  const src = path.resolve(suggestBikeRepo, 'src/lib/maintenance-posts.ts');
  // Node ≥ 23.6 strips the file's TypeScript types on import.
  const { POSTS } = await import(require('url').pathToFileURL(src).href);
  const kept = fs.existsSync(DATA_FILE)
    ? JSON.parse(fs.readFileSync(DATA_FILE, 'utf8')).filter((p) => !p.id.startsWith('sb_maint_'))
    : [];
  const posts = [...kept, ...POSTS.map(renderMaintenancePost)];
  const errors = validatePosts(posts);
  if (errors.length) throw new Error(`Build produced invalid posts:\n  ${errors.join('\n  ')}`);
  fs.writeFileSync(DATA_FILE, `${JSON.stringify(posts, null, 1)}\n`);
  console.log(`Wrote ${posts.length} posts (${POSTS.length} maintenance, ${kept.length} kept) to ${DATA_FILE}`);
}

function arg(name) {
  const hit = process.argv.slice(2).find((a) => a.startsWith(`--${name}=`));
  return hit ? hit.slice(name.length + 3) : null;
}

async function main() {
  const buildFrom = arg('build');
  if (buildFrom) return build(buildFrom);

  const writeForReal = process.argv.includes('--yes-i-really-mean-it');
  const posts = JSON.parse(fs.readFileSync(DATA_FILE, 'utf8'));
  const errors = validatePosts(posts);
  if (errors.length) {
    console.error(`Invalid posts, nothing written:\n  ${errors.join('\n  ')}`);
    process.exit(1);
  }

  console.log(`suggest.bike guides -> Hubs: ${posts.length} posts. Mode: ${writeForReal ? 'WRITING' : 'DRY RUN (offline)'}`);
  const byForum = {};
  for (const p of posts) (byForum[p.forumId] ||= []).push(p);
  for (const [forumId, list] of Object.entries(byForum)) {
    console.log(`\n[${forumId}] ${BOARDS[forumId]} — ${list.length}`);
    for (const p of list) {
      const also = p.alsoIn.length ? `  +also ${p.alsoIn.join(',')}` : '';
      console.log(`  forums/${forumId}/posts/${p.id}  (${p.postType}, ${p.body.length} chars)${also}\n    ${p.title}`);
    }
  }

  if (!writeForReal) {
    console.log('\nDry run: nothing written. To publish: FIREBASE_PROJECT_ID=throttleiqfb ' +
      'GOOGLE_APPLICATION_CREDENTIALS=<key.json> node oneoff/seed_suggest_bike_guides.js ' +
      '--author-uid=<uid> --yes-i-really-mean-it');
    return;
  }

  const projectId = process.env.FIREBASE_PROJECT_ID;
  if (projectId !== EXPECTED_PROJECT_ID) {
    console.error(`Refusing to write: FIREBASE_PROJECT_ID must be '${EXPECTED_PROJECT_ID}', got '${projectId}'`);
    process.exit(1);
  }
  const uid = arg('author-uid');
  if (!uid) {
    console.error('Refusing to write: --author-uid=<uid> is required (the account the posts are by).');
    process.exit(1);
  }

  const { getApps, initializeApp } = require('firebase-admin/app');
  const { getFirestore, FieldValue, Timestamp } = require('firebase-admin/firestore');
  if (!getApps().length) initializeApp({ projectId });
  const db = getFirestore();

  const user = await db.collection('users').doc(uid).get();
  if (!user.exists) {
    console.error(`Refusing to write: users/${uid} does not exist.`);
    process.exit(1);
  }
  const author = {
    uid,
    name: (user.get('displayName') || '').trim() || 'Rider',
    photoUrl: user.get('photoUrl') || '',
  };
  console.log(`\nAuthor: ${author.name} (${uid})`);

  let created = 0;
  let skipped = 0;
  for (const p of posts) {
    const forumRef = db.collection('forums').doc(p.forumId);
    const postRef = forumRef.collection('posts').doc(p.id);
    const wrote = await db.runTransaction(async (tx) => {
      const [existing, forum] = await Promise.all([tx.get(postRef), tx.get(forumRef)]);
      if (existing.exists) return false;
      tx.set(postRef, toPostDoc(p, author, Timestamp.now(), FieldValue.serverTimestamp()));
      if (forum.exists) {
        tx.update(forumRef, { postCount: FieldValue.increment(1), lastPostId: p.id });
      } else {
        tx.set(forumRef, { ...generalForumDoc(p.forumId, FieldValue.serverTimestamp()), postCount: 1, lastPostId: p.id });
      }
      return true;
    });
    if (wrote) created++; else skipped++;
    console.log(`  ${wrote ? 'created' : 'exists '} forums/${p.forumId}/posts/${p.id}`);
  }
  console.log(`\nDone: ${created} created, ${skipped} already there.`);
}

if (require.main === module) {
  main().catch((err) => {
    console.error('Failed:', err);
    process.exit(1);
  });
}

module.exports = {
  renderMaintenancePost,
  validatePosts,
  toPostDoc,
  generalForumDoc,
  bnNumerals,
  MAINT_MAP,
  BOARDS,
  DATA_FILE,
  SITE,
};
