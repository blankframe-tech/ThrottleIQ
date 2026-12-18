'use strict';

/**
 * Security-rules tests for `users/{uid}/bikeNotes/{noteId}` (schema v33):
 * owner-only, like the maintenance logs.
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

const { doc, getDoc, setDoc, deleteDoc } = require('firebase/firestore');

const RULES = fs.readFileSync(
  path.join(__dirname, '..', '..', '..', 'firestore.rules'),
  'utf8'
);

const ALICE = 'alice-uid';
const BOB = 'bob-uid';

let testEnv;

test.before(async () => {
  testEnv = await initializeTestEnvironment({
    projectId: 'demo-throttleiq-rules-bike-notes',
    firestore: { rules: RULES },
  });
});

test.after(async () => {
  if (testEnv) await testEnv.cleanup();
});

test.beforeEach(async () => {
  await testEnv.clearFirestore();
});

const dbFor = (uid) => testEnv.authenticatedContext(uid).firestore();

const note = (overrides = {}) => ({
  id: 'n1',
  user_id: ALICE,
  bike_id: 'b1',
  kind: 'todo',
  text: 'Replace the chain',
  done: 0,
  cost: 1200,
  pinned: 0,
  deleted: 0,
  updated_at: '2026-09-01T10:00:00.000Z',
  ...overrides,
});

const ref = (db, uid, id = 'n1') => doc(db, 'users', uid, 'bikeNotes', id);

test('the owner can create, read, tombstone and delete their notes', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(setDoc(ref(db, ALICE), note()));
  await assertSucceeds(getDoc(ref(db, ALICE)));
  await assertSucceeds(setDoc(ref(db, ALICE), note({ deleted: 1 })));
  await assertSucceeds(deleteDoc(ref(db, ALICE)));
});

test('another rider cannot read, write, tombstone or delete a note', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(ref(ctx.firestore(), ALICE), note());
  });
  const bob = dbFor(BOB);
  await assertFails(getDoc(ref(bob, ALICE)));
  await assertFails(setDoc(ref(bob, ALICE), note({ text: 'pwned' })));
  await assertFails(setDoc(ref(bob, ALICE), note({ deleted: 1 })));
  await assertFails(deleteDoc(ref(bob, ALICE)));
  await assertFails(setDoc(ref(bob, ALICE, 'n2'), note({ id: 'n2' })));
});

test('a signed-out client cannot touch notes', async () => {
  const anon = testEnv.unauthenticatedContext().firestore();
  await assertFails(getDoc(ref(anon, ALICE)));
  await assertFails(setDoc(ref(anon, ALICE), note()));
  await assertFails(deleteDoc(ref(anon, ALICE)));
});
