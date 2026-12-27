'use strict';
// rideLinks/{rideId}: what a shared ride link shows to anyone who has it.
const test = require('node:test');
const fs = require('node:fs');
const path = require('node:path');
const { initializeTestEnvironment, assertFails, assertSucceeds } = require('@firebase/rules-unit-testing');
const { doc, getDoc, getDocs, setDoc, updateDoc, deleteDoc, collection, query, where, Timestamp } = require('firebase/firestore');

let env;
test.before(async () => {
  env = await initializeTestEnvironment({
    projectId: 'demo-throttleiq',
    firestore: { rules: fs.readFileSync(path.join(__dirname, '..', '..', '..', 'firestore.rules'), 'utf8') },
  });
});
test.after(() => env.cleanup());
test.beforeEach(() => env.clearFirestore());

const db = (uid) => (uid ? env.authenticatedContext(uid) : env.unauthenticatedContext()).firestore();
const link = (extra) => ({
  userId: 'alice', startTime: Timestamp.now(), distanceM: 38600.5, durationSeconds: 6000,
  movingSeconds: 5160, avgSpeedMs: 7.5, score: 90, route: [0, 1000, 0, 0],
  photoUrls: ['https://res.cloudinary.com/vjvcigkt/a.jpg'], ...extra,
});

test('the owner writes it, anyone opens it, nobody else changes or lists it', async () => {
  const ref = doc(db('alice'), 'rideLinks/r1');
  await assertSucceeds(setDoc(ref, link(), { merge: true }));
  await assertSucceeds(setDoc(ref, { ...link(), score: 80 }, { merge: true }));
  await assertSucceeds(updateDoc(ref, { photoUrls: [] }));
  await assertSucceeds(getDoc(doc(db(), 'rideLinks/r1')));
  await assertFails(getDocs(collection(db('bob'), 'rideLinks')));
  await assertSucceeds(getDocs(query(collection(db('alice'), 'rideLinks'), where('userId', '==', 'alice'))));
  await assertFails(updateDoc(doc(db('bob'), 'rideLinks/r1'), { score: 1 }));
  await assertFails(setDoc(doc(db('bob'), 'rideLinks/r1'), link({ userId: 'bob' })));
  await assertFails(deleteDoc(doc(db('bob'), 'rideLinks/r1')));
  await assertSucceeds(deleteDoc(ref));
});

test('deleting a link that was never made is allowed, so ride deletes go through', async () => {
  await assertSucceeds(deleteDoc(doc(db('alice'), 'rideLinks/none')));
  await assertFails(deleteDoc(doc(db(), 'rideLinks/none')));
});

test('junk, foreign photos, coordinates and other people\'s posts are refused', async () => {
  const put = (id, d, uid = 'alice') => setDoc(doc(db(uid), 'rideLinks', id), d);
  await assertFails(put('r1', link({ userId: 'bob' })));
  await assertFails(put('r1', link({ userName: 'Alice' })));
  await assertFails(put('r1', link({ photoUrls: ['https://evil.example/a.jpg'] })));
  await assertFails(put('r1', link({ score: 101 })));
  await assertFails(put('r1', link({ route: Array(701).fill(1) })));
  await env.withSecurityRulesDisabled((c) => setDoc(doc(c.firestore(), 'rides/posted'), { userId: 'bob', audience: 'public' }));
  await assertFails(put('posted', link()));
  await assertSucceeds(put('posted', link({ userId: 'bob' }), 'bob'));
});
