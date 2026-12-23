'use strict';

/**
 * S1-8: unshare then re-share of the same ride id must not let a left-over
 * vote doc drive a tally negative.
 *
 * Run with:  npm run test:rules   (from scripts/)
 */

const test = require('node:test');
const fs = require('node:fs');
const path = require('node:path');

const {
  initializeTestEnvironment,
  assertFails,
  assertSucceeds,
} = require('@firebase/rules-unit-testing');

const {
  doc, collection, getDocs, setDoc, deleteDoc, writeBatch, increment,
} = require('firebase/firestore');

const RULES = fs.readFileSync(
  path.join(__dirname, '..', '..', '..', 'firestore.rules'),
  'utf8'
);

const ALICE = 'alice-uid';
const BOB = 'bob-uid';
const CAROL = 'carol-uid';

const RIDE = {
  userId: ALICE, audience: 'public', distanceKm: 10, durationSeconds: 1200,
  maxSpeedKmh: 60, comments: 0, upvotes: 0, downvotes: 0,
};
const POST = { userId: ALICE, upvotes: 0, downvotes: 0, replyCount: 0 };

let testEnv;

test.before(async () => {
  testEnv = await initializeTestEnvironment({
    projectId: 'demo-throttleiq-vote-reshare',
    firestore: { rules: RULES },
  });
});

test.after(async () => {
  if (testEnv) await testEnv.cleanup();
});

test.beforeEach(async () => {
  await testEnv.clearFirestore();
});

const db = (uid) => testEnv.authenticatedContext(uid).firestore();

async function seed(docs) {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    const f = ctx.firestore();
    for (const [p, data] of Object.entries(docs)) await setDoc(doc(f, p), data);
  });
}

/** castVote's batch for a known previous vote (app/lib/core/cloud/vote_batch.dart). */
function vote(uid, parentPath, previous, value) {
  const f = db(uid);
  const ref = doc(f, `${parentPath}/votes/${uid}`);
  const after = previous === value ? null : value;
  const up = (after === 1 ? 1 : 0) - (previous === 1 ? 1 : 0);
  const down = (after === -1 ? 1 : 0) - (previous === -1 ? 1 : 0);
  const batch = writeBatch(f);
  if (after === null) batch.delete(ref);
  else batch.set(ref, { value, uid });
  batch.update(doc(f, parentPath), {
    ...(up !== 0 && { upvotes: increment(up) }),
    ...(down !== 0 && { downvotes: increment(down) }),
  });
  return batch.commit();
}

for (const [label, parentPath, data] of [
  ['ride', 'rides/r1', RIDE],
  ['forum post', 'forums/f1/posts/p1', POST],
]) {
  for (const value of [1, -1]) {
    test(`S1-8 ${label}: a stale ${value} vote can't toggle or flip a zero tally negative`, async () => {
      await seed({ [parentPath]: data, [`${parentPath}/votes/${BOB}`]: { value, uid: BOB } });
      await assertFails(vote(BOB, parentPath, value, value));
      await assertFails(vote(BOB, parentPath, value, -value));
    });
  }

  test(`S1-8 ${label}: a tally already below zero still accepts a new vote`, async () => {
    await seed({ [parentPath]: { ...data, upvotes: -2 } });
    await assertSucceeds(vote(BOB, parentPath, null, 1));
  });
}

test('S1-8: deleteSharedRide (list votes, delete the ride, then the votes) works', async () => {
  await seed({
    'rides/r1': { ...RIDE, upvotes: 1, downvotes: 1 },
    [`rides/r1/votes/${BOB}`]: { value: 1, uid: BOB },
    [`rides/r1/votes/${CAROL}`]: { value: -1 }, // build-29 shape
  });
  const f = db(ALICE);
  const votes = await getDocs(collection(f, 'rides/r1/votes'));
  await assertSucceeds(deleteDoc(doc(f, 'rides/r1')));
  await assertSucceeds(Promise.all(votes.docs.map((d) => deleteDoc(d.ref))));
});

test('S1-8: nobody else can delete a vote while the ride exists', async () => {
  await seed({ 'rides/r1': { ...RIDE, upvotes: 1 }, [`rides/r1/votes/${BOB}`]: { value: 1, uid: BOB } });
  await assertFails(deleteDoc(doc(db(ALICE), `rides/r1/votes/${BOB}`)));
  await assertFails(deleteDoc(doc(db(CAROL), `rides/r1/votes/${BOB}`)));
  const anon = testEnv.unauthenticatedContext().firestore();
  await assertFails(deleteDoc(doc(anon, `rides/r1/votes/${BOB}`)));
});

test('S1-8: a signed-out caller cannot delete a left-over vote', async () => {
  await seed({ [`rides/r1/votes/${BOB}`]: { value: 1, uid: BOB } });
  const anon = testEnv.unauthenticatedContext().firestore();
  await assertFails(deleteDoc(doc(anon, `rides/r1/votes/${BOB}`)));
});
