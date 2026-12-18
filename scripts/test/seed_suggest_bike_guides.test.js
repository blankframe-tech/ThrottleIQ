'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('fs');

const {
  renderMaintenancePost, validatePosts, toPostDoc, generalForumDoc, bnNumerals, DATA_FILE, SITE,
} = require('../oneoff/seed_suggest_bike_guides.js');

const sample = {
  slug: 'tyre-pressure',
  title: ['Tyre pressure', 'টায়ারের প্রেসার'],
  summary: ['Check it monthly at 30 psi.', 'মাসে একবার 30 psi দেখুন।'],
  steps: [['Step one', 'ধাপ এক'], ['Step two', 'ধাপ দুই']],
  avoid: [['Guessing', 'আন্দাজ']],
  mechanic: [],
};

test('renders a maintenance post into its mapped board with EN, BN and both links', () => {
  const p = renderMaintenancePost(sample);
  assert.equal(p.id, 'sb_maint_tyre_pressure');
  assert.equal(p.forumId, 'maintenance');
  assert.match(p.body, /2\. Step two/);
  assert.match(p.body, /২\. ধাপ দুই/);
  assert.match(p.body, /৩০ psi/, 'BN digits like the BN page');
  assert.match(p.body, /Check it monthly at 30 psi/);
  assert.ok(p.body.includes(`${SITE}/maintenance/tyre-pressure/`));
  assert.ok(p.body.includes(`${SITE}/bn/maintenance/tyre-pressure/`));
  assert.ok(!p.body.includes('When to go to a mechanic'), 'empty sections are left out');
  assert.deepEqual(validatePosts([p]), []);
});

test('an unmapped slug fails loudly instead of landing in a wrong board', () => {
  assert.throws(() => renderMaintenancePost({ ...sample, slug: 'new-guide' }), /No hub mapping/);
});

test('validatePosts rejects what Firestore or the app would refuse', () => {
  const ok = renderMaintenancePost(sample);
  const errs = validatePosts([
    ok,
    { ...ok },
    { ...ok, id: 'sb_x', forumId: 'nope' },
    { ...ok, id: 'sb_y', body: 'x'.repeat(20001) },
    { ...ok, id: 'sb_z', alsoIn: ['all_riders'] },
    { ...ok, id: 'sb_w', body: 'no link' },
  ]);
  for (const want of [/duplicate id/, /unknown forum/, /body empty or > 20000/, /bad alsoIn 'all_riders'/, /no suggest\.bike link/]) {
    assert.ok(errs.some((e) => want.test(e)), `missing ${want}: ${errs.join(' | ')}`);
  }
});

test('the committed snapshot is valid', () => {
  const posts = JSON.parse(fs.readFileSync(DATA_FILE, 'utf8'));
  assert.ok(posts.length >= 36);
  assert.deepEqual(validatePosts(posts), []);
});

test('post and forum docs carry the fields createPost / getOrCreateGeneralForum write', () => {
  const p = { ...renderMaintenancePost(sample), alsoIn: ['riding_skills'] };
  const doc = toPostDoc(p, { uid: 'u1', name: 'Owner', photoUrl: '' }, 'NOW', 'TS');
  assert.equal(doc.userId, 'u1');
  assert.equal(doc.createdAt, 'TS');
  assert.equal(doc.writtenAt, 'NOW');
  assert.deepEqual(doc.alsoIn, ['riding_skills']);
  assert.equal(doc.seedSource, 'suggest.bike');
  assert.equal(doc.isSolved, false);
  assert.ok(!('alsoIn' in toPostDoc({ ...p, alsoIn: [] }, { uid: 'u1', name: 'O', photoUrl: '' }, 0, 0)));
  assert.deepEqual(generalForumDoc('riding_skills', 'TS').topic, 'Riding Skills');
  assert.equal(bnNumerals('৳518'), '৳৫১৮');
});
