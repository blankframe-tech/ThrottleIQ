'use strict';

/**
 * Security-rules tests for `users/{uid}/receipts/{receiptId}` (§95.5):
 * compressed receipt photos stored as base64, owner-only with < 900,000 byte
 * `data` cap.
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
  doc,
  getDoc,
  setDoc,
  deleteDoc,
  serverTimestamp,
} = require('firebase/firestore');

const RULES = fs.readFileSync(
  path.join(__dirname, '..', '..', '..', 'firestore.rules'),
  'utf8'
);

const ALICE = 'alice-uid';
const BOB = 'bob-uid';

let testEnv;

test.before(async () => {
  testEnv = await initializeTestEnvironment({
    projectId: 'demo-throttleiq-rules-receipts',
    firestore: { rules: RULES },
  });
});

test.after(async () => {
  if (testEnv) await testEnv.cleanup();
});

test.beforeEach(async () => {
  await testEnv.clearFirestore();
});

function dbFor(uid) {
  return testEnv.authenticatedContext(uid).firestore();
}

function receipt(overrides = {}) {
  return {
    id: 'r1',
    data: '/9j/4AAQSkZJRgABAQAAAQABAAD/',
    mimeType: 'image/jpeg',
    sizeBytes: 1024,
    createdAt: serverTimestamp(),
    ...overrides,
  };
}

const ref = (db, uid = ALICE, id = 'r1') =>
  doc(db, 'users', uid, 'receipts', id);

test('owner can write, read, update and delete a receipt', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(setDoc(ref(db), receipt()));
  await assertSucceeds(getDoc(ref(db)));
  await assertSucceeds(setDoc(ref(db), receipt({ sizeBytes: 2048 })));
  await assertSucceeds(deleteDoc(ref(db)));
});

test('another rider is denied read, write and delete', async () => {
  await assertSucceeds(setDoc(ref(dbFor(ALICE)), receipt()));
  const bob = dbFor(BOB);
  await assertFails(getDoc(ref(bob, ALICE, 'r1')));
  await assertFails(setDoc(ref(bob, ALICE, 'r1'), receipt()));
  await assertFails(deleteDoc(ref(bob, ALICE, 'r1')));
});

test('signed-out access is denied', async () => {
  const anon = testEnv.unauthenticatedContext().firestore();
  await assertFails(setDoc(ref(anon), receipt()));
  await assertFails(getDoc(ref(anon)));
});

test('oversize data (>= 900,000 bytes) and bad payloads are denied', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(ref(db, ALICE, 'near-limit'), receipt({ id: 'near-limit', data: 'a'.repeat(899999) }))
  );
  await assertFails(
    setDoc(ref(db, ALICE, 'at-limit'), receipt({ id: 'at-limit', data: 'a'.repeat(900000) }))
  );
  await assertFails(setDoc(ref(db), receipt({ data: '' })));
  await assertFails(setDoc(ref(db), receipt({ id: 'wrong-id' })));
  await assertFails(setDoc(ref(db), receipt({ extraKey: true })));
  const { data: _omitted, ...noData } = receipt();
  await assertFails(setDoc(ref(db), noData));
});
