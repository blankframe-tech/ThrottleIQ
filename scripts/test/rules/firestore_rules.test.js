'use strict';

/**
 * Security-rules tests for the engagement-counter clauses in
 * `firestore.rules` — docs/Issues.md §24.7.
 *
 * These need the Firestore emulator, which needs a JVM. There is no `java` on
 * PATH on this machine (the `/usr/bin/java` stub is Apple's, and it fails), but
 * Android Studio ships a JBR — so the runner script points `JAVA_HOME` at it.
 * That is also why this file lives under `test/rules/` rather than `test/`:
 * `npm test`'s glob is `test/*.test.js`, deliberately non-recursive, so the
 * pure-function tests keep running with no emulator involved.
 *
 * Run with:  npm run test:rules   (from scripts/)
 *
 * What's actually being pinned down here is the fix's central claim: a counter
 * may only move when the doc it claims to count is created in the SAME commit.
 * The negative cases matter more than the positive one — a rule that allows
 * legitimate traffic but also allows the attack is the bug being fixed.
 */

const test = require('node:test');
const assert = require('node:assert/strict');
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
  getDocs,
  setDoc,
  updateDoc,
  deleteDoc,
  collection,
  query,
  where,
  increment,
  arrayUnion,
  runTransaction,
  writeBatch,
  Timestamp,
  serverTimestamp,
} = require('firebase/firestore');

const RULES = fs.readFileSync(
  path.join(__dirname, '..', '..', '..', 'firestore.rules'),
  'utf8'
);

const ALICE = 'alice-uid';
const MALLORY = 'mallory-uid';
const STRANGER = 'stranger-uid';
const RIDE_ID = 'ride-1';
const FORUM_ID = 'forum-1';
const POST_ID = 'post-1';
const GROUP_RIDE_ID = 'group-ride-1';
const JOIN_CODE = 'AB12CD';

let testEnv;

test.before(async () => {
  testEnv = await initializeTestEnvironment({
    projectId: 'demo-throttleiq-rules',
    firestore: { rules: RULES }, // host: FIRESTORE_EMULATOR_HOST (emulators:exec)
  });
});

test.after(async () => {
  if (testEnv) await testEnv.cleanup();
});

test.beforeEach(async () => {
  await testEnv.clearFirestore();
  // Seed with rules bypassed: these fixtures stand in for state that got there
  // legitimately, and seeding them through the rules would just be testing the
  // create rules a second time.
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    const db = ctx.firestore();
    await setDoc(doc(db, 'rides', RIDE_ID), {
      userId: ALICE,
      audience: 'public',
      allowedUserIds: [],
      likes: 0,
      comments: 0,
      upvotes: 0,
      downvotes: 0,
      userName: 'Alice',
      userPhotoUrl: '',
    });
    await setDoc(doc(db, 'forums', FORUM_ID), { name: 'Test forum' });
    await setDoc(doc(db, 'forums', FORUM_ID, 'posts', POST_ID), {
      userId: ALICE,
      title: 'Test post',
      replyCount: 0,
      upvotes: 0,
      downvotes: 0,
    });
    // Alice is the creator and only joined member; Mallory is invited but
    // has not accepted — the shape voiceNotes' create rule needs to tell
    // "joined" from "merely invited" apart.
    await setDoc(doc(db, 'groupRides', GROUP_RIDE_ID), {
      creatorId: ALICE,
      creatorName: 'Alice',
      name: "Alice's group ride",
      startTime: new Date(),
      status: 'active',
      memberIds: [ALICE],
      invitedIds: [MALLORY],
      createdAt: new Date(),
      maxParticipants: 20,
      joinCode: JOIN_CODE,
    });
    await setDoc(doc(db, 'groupRideJoinCodes', JOIN_CODE), {
      groupRideId: GROUP_RIDE_ID,
      createdAt: new Date(),
    });
  });
});

/** A signed-in Firestore handle for `uid`. */
function dbFor(uid) {
  return testEnv.authenticatedContext(uid).firestore();
}

// ---------------------------------------------------------------------------
// rides/{rideId}.comments — §24.7 residual
// ---------------------------------------------------------------------------

test('comment bump succeeds when the comment is created in the same transaction', async () => {
  const db = dbFor(MALLORY);
  const rideRef = doc(db, 'rides', RIDE_ID);
  const commentRef = doc(collection(rideRef, 'comments'));

  // Exactly the shape RideShareRepository.addComment() now writes.
  await assertSucceeds(
    runTransaction(db, async (tx) => {
      tx.set(commentRef, { userId: MALLORY, userName: 'Mallory', userPhotoUrl: '', text: 'nice ride', rideId: RIDE_ID, createdAt: serverTimestamp() });
      tx.update(rideRef, { comments: increment(1), lastCommentId: commentRef.id });
    })
  );
});

test('comment bump alone, with no comment doc, is denied', async () => {
  // The actual §24.7 attack: loop this and the count goes anywhere.
  const db = dbFor(MALLORY);
  await assertFails(
    updateDoc(doc(db, 'rides', RIDE_ID), { comments: increment(1) })
  );
});

test('comment bump naming a comment that already existed is denied', async () => {
  // The replay variant: post one real comment, then keep bumping while
  // pointing at it. `!exists(...)` in newDocBy() is what stops this.
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(
      doc(ctx.firestore(), 'rides', RIDE_ID, 'comments', 'existing-comment'),
      { userId: MALLORY, text: 'earlier' }
    );
  });

  const db = dbFor(MALLORY);
  await assertFails(
    updateDoc(doc(db, 'rides', RIDE_ID), {
      comments: increment(1),
      lastCommentId: 'existing-comment',
    })
  );
});

test('comment bump naming a nonexistent comment is denied', async () => {
  const db = dbFor(MALLORY);
  await assertFails(
    updateDoc(doc(db, 'rides', RIDE_ID), {
      comments: increment(1),
      lastCommentId: 'no-such-comment',
    })
  );
});

test('comment bump larger than +1 is denied even with a real comment', async () => {
  const db = dbFor(MALLORY);
  const rideRef = doc(db, 'rides', RIDE_ID);
  const commentRef = doc(collection(rideRef, 'comments'));

  await assertFails(
    runTransaction(db, async (tx) => {
      tx.set(commentRef, { userId: MALLORY, userName: 'Mallory', userPhotoUrl: '', text: 'hi', rideId: RIDE_ID, createdAt: serverTimestamp() });
      tx.update(rideRef, { comments: increment(50), lastCommentId: commentRef.id });
    })
  );
});

test('comment bump cannot smuggle another field along with it', async () => {
  const db = dbFor(MALLORY);
  const rideRef = doc(db, 'rides', RIDE_ID);
  const commentRef = doc(collection(rideRef, 'comments'));

  await assertFails(
    runTransaction(db, async (tx) => {
      tx.set(commentRef, { userId: MALLORY, userName: 'Mallory', userPhotoUrl: '', text: 'hi', rideId: RIDE_ID, createdAt: serverTimestamp() });
      tx.update(rideRef, {
        comments: increment(1),
        lastCommentId: commentRef.id,
        userName: 'Not Alice',
      });
    })
  );
});

test('a second bump reusing the first transaction id is denied', async () => {
  const db = dbFor(MALLORY);
  const rideRef = doc(db, 'rides', RIDE_ID);
  const commentRef = doc(collection(rideRef, 'comments'));

  await assertSucceeds(
    runTransaction(db, async (tx) => {
      tx.set(commentRef, { userId: MALLORY, userName: 'Mallory', userPhotoUrl: '', text: 'hi', rideId: RIDE_ID, createdAt: serverTimestamp() });
      tx.update(rideRef, { comments: increment(1), lastCommentId: commentRef.id });
    })
  );

  // Same id, second time round: the comment now exists, so !exists() fails.
  await assertFails(
    updateDoc(rideRef, { comments: increment(1), lastCommentId: commentRef.id })
  );
});

// ---------------------------------------------------------------------------
// forums/{forumId}/posts/{postId}.replyCount — §24.7 residual
// ---------------------------------------------------------------------------

test('reply bump succeeds when the reply is created in the same transaction', async () => {
  const db = dbFor(MALLORY);
  const postRef = doc(db, 'forums', FORUM_ID, 'posts', POST_ID);
  const replyRef = doc(collection(postRef, 'replies'));

  await assertSucceeds(
    runTransaction(db, async (tx) => {
      tx.set(replyRef, {
        userId: MALLORY, body: 'agreed', postId: POST_ID, forumId: FORUM_ID,
        createdAt: serverTimestamp(),
      });
      tx.update(postRef, { replyCount: increment(1), lastReplyId: replyRef.id });
    })
  );
});

test('reply bump alone, with no reply doc, is denied', async () => {
  const db = dbFor(MALLORY);
  await assertFails(
    updateDoc(doc(db, 'forums', FORUM_ID, 'posts', POST_ID), {
      replyCount: increment(1),
    })
  );
});

test('reply bump naming a pre-existing reply is denied', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(
      doc(ctx.firestore(), 'forums', FORUM_ID, 'posts', POST_ID, 'replies', 'existing-reply'),
      { userId: MALLORY, body: 'earlier' }
    );
  });

  const db = dbFor(MALLORY);
  await assertFails(
    updateDoc(doc(db, 'forums', FORUM_ID, 'posts', POST_ID), {
      replyCount: increment(1),
      lastReplyId: 'existing-reply',
    })
  );
});

/** Seeds a reply by `uid` on the shared post, with replyCount already at 1. */
async function seedReply(uid, replyId) {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    const db = ctx.firestore();
    await setDoc(doc(db, 'forums', FORUM_ID, 'posts', POST_ID, 'replies', replyId), {
      userId: uid,
      body: 'to be deleted',
    });
    await updateDoc(doc(db, 'forums', FORUM_ID, 'posts', POST_ID), { replyCount: 1 });
  });
}

test('a rider may delete their own reply on someone else\'s post', async () => {
  // §24.11 regression. The post belongs to ALICE, the reply to MALLORY. The
  // old -1 clause checked `resource.data.userId` — the POST's author — so this
  // whole batch was denied and riders could not delete their own replies.
  await seedReply(MALLORY, 'r1');

  const db = dbFor(MALLORY);
  const postRef = doc(db, 'forums', FORUM_ID, 'posts', POST_ID);
  const batch = writeBatch(db);
  batch.delete(doc(postRef, 'replies', 'r1'));
  batch.update(postRef, { replyCount: increment(-1), lastReplyId: 'r1' });
  await assertSucceeds(batch.commit());
});

test('a stranger cannot decrement replyCount without deleting a reply', async () => {
  await seedReply(ALICE, 'r1');

  const db = dbFor(MALLORY);
  await assertFails(
    updateDoc(doc(db, 'forums', FORUM_ID, 'posts', POST_ID), {
      replyCount: increment(-1),
      lastReplyId: 'r1',
    })
  );
});

test('a stranger cannot delete someone else\'s reply to drive the count down', async () => {
  await seedReply(ALICE, 'r1');

  const db = dbFor(MALLORY);
  const postRef = doc(db, 'forums', FORUM_ID, 'posts', POST_ID);
  const batch = writeBatch(db);
  batch.delete(doc(postRef, 'replies', 'r1'));
  batch.update(postRef, { replyCount: increment(-1), lastReplyId: 'r1' });
  // Denied by the reply's own delete rule, which fails the whole batch — this
  // is exactly the delegation docRemoved() relies on.
  await assertFails(batch.commit());
});

// ---------------------------------------------------------------------------
// isAdmin() must not blow up on a token with no email claims — §24.11
// ---------------------------------------------------------------------------

/** ForumRepository.deletePost: the post and its postCount drop in one batch. */
function deletePost(db) {
  const batch = writeBatch(db);
  batch.delete(doc(db, 'forums', FORUM_ID, 'posts', POST_ID));
  batch.update(doc(db, 'forums', FORUM_ID), { postCount: increment(-1), lastPostId: POST_ID });
  return batch.commit();
}

test('a forum creator can moderate even with no email_verified claim', async () => {
  // isAdmin() used to read request.auth.token.email_verified directly. On a
  // token without that claim (anonymous/phone sign-in, and every test token
  // here) that is an evaluation ERROR, not false — and because
  // canModerateForum() is `isAdmin() || (creator/maintainer check)`, the error
  // took the whole expression down before the branch that should have allowed
  // this. The `.get('email_verified', false)` form fixes it.
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await updateDoc(doc(ctx.firestore(), 'forums', FORUM_ID), {
      createdBy: MALLORY,
    });
  });

  const db = dbFor(MALLORY);
  // ALICE's post, deleted by the forum's creator.
  await assertSucceeds(deletePost(db));
});

test('a non-moderator still cannot delete someone else\'s post', async () => {
  const db = dbFor(MALLORY);
  await assertFails(deletePost(db));
});

// docs/Issues.md §47: a QA sweep reported "permission-denied" when a
// rider deleted their OWN post — the plain author case, not the
// creator/maintainer path §329's test above covers. The rule text
// (`resource.data.userId == request.auth.uid || canModerateForum(...)`)
// already allows this, so this was never a gap in this file; it pins the
// author-delete path down explicitly so a future rules edit can't silently
// break it again without a red test, the way an undeployed/stale rules file
// could have caused the reported failure with no local test ever catching it.
test('a rider can delete their own post', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(deletePost(db));
});

// ---------------------------------------------------------------------------
// Regression cover: the 2026-08-12 like/vote clauses must still behave.
// ---------------------------------------------------------------------------

// `likes` was retired as an engagement model (issues §80/§81) and its rules
// clauses were dropped 2026-09-21. These three pin what that means, because
// "we deleted some rules" is exactly the change that quietly opens a door.

test('the likes tally can no longer be bumped, even with its own doc', async () => {
  const db = dbFor(MALLORY);
  const rideRef = doc(db, 'rides', RIDE_ID);

  // This used to be the supported shape. There is no longer any branch that
  // permits `rides.likes` to move, so the whole transaction fails.
  await assertFails(
    runTransaction(db, async (tx) => {
      tx.set(doc(rideRef, 'likes', MALLORY), { likedAt: 1 });
      tx.update(rideRef, { likes: increment(1) });
    })
  );
});

test('a bare likes bump is denied', async () => {
  const db = dbFor(MALLORY);
  await assertFails(updateDoc(doc(db, 'rides', RIDE_ID), { likes: increment(1) }));
});

test('the likes subcollection is still reachable, so share deletes work', async () => {
  // Deliberately kept: RideShareRepository.deleteSharedRide LISTS this
  // subcollection to sweep up legacy documents before deleting a share, and
  // a list against a path with no matching rule is denied even when it would
  // return nothing. Dropping the match block would turn every share-delete
  // into permission-denied.
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'rides', RIDE_ID, 'likes', MALLORY), { likedAt: 1 });
  });
  const db = dbFor(MALLORY);
  const rideRef = doc(db, 'rides', RIDE_ID);
  await assertSucceeds(getDocs(collection(rideRef, 'likes')));
  await assertSucceeds(deleteDoc(doc(rideRef, 'likes', MALLORY)));
});

test('a new like doc can no longer be created (§101.S3)', async () => {
  const db = dbFor(MALLORY);
  await assertFails(setDoc(doc(db, 'rides', RIDE_ID, 'likes', MALLORY), { likedAt: 1 }));
});

test('vote bump still succeeds alongside its own votes/{uid} doc', async () => {
  const db = dbFor(MALLORY);
  const rideRef = doc(db, 'rides', RIDE_ID);

  await assertSucceeds(
    runTransaction(db, async (tx) => {
      tx.set(doc(rideRef, 'votes', MALLORY), { value: 1 });
      tx.update(rideRef, { upvotes: increment(1) });
    })
  );
});

test('vote bump without the votes/{uid} doc is still denied', async () => {
  const db = dbFor(MALLORY);
  await assertFails(updateDoc(doc(db, 'rides', RIDE_ID), { upvotes: increment(1) }));
});

// ---------------------------------------------------------------------------
// liveSessions/{token} — §33.2: the read rule must also honor expiresAt, not
// just shareable.
// ---------------------------------------------------------------------------

const LIVE_TOKEN = 'a'.repeat(32);

function seedLiveSession(overrides) {
  return testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'liveSessions', LIVE_TOKEN), {
      uid: ALICE,
      rideId: RIDE_ID,
      shareable: true,
      expiresAt: Timestamp.fromMillis(Date.now() + 60_000),
      ...overrides,
    });
  });
}

test('an unauthenticated reader can read a shareable, unexpired live session', async () => {
  await seedLiveSession({});
  const db = testEnv.unauthenticatedContext().firestore();
  await assertSucceeds(getDoc(doc(db, 'liveSessions', LIVE_TOKEN)));
});

test('an expired live session is denied even though shareable is still true', async () => {
  // The exact §33.2 exploit: a link the app itself would call "expired,"
  // read straight off Firestore instead of through the 24h JS check.
  await seedLiveSession({ expiresAt: Timestamp.fromMillis(Date.now() - 60_000) });
  const db = testEnv.unauthenticatedContext().firestore();
  await assertFails(getDoc(doc(db, 'liveSessions', LIVE_TOKEN)));
});

test('a live session with no expiresAt at all is denied (fails closed, like legacy shareable)', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'liveSessions', LIVE_TOKEN), {
      uid: ALICE,
      rideId: RIDE_ID,
      shareable: true,
      // no expiresAt
    });
  });
  const db = testEnv.unauthenticatedContext().firestore();
  await assertFails(getDoc(doc(db, 'liveSessions', LIVE_TOKEN)));
});

// ---------------------------------------------------------------------------
// users/{uid}/notifications/{id} — §33.4: type enum + fromPhotoUrl domain
// allowlist on create.
// ---------------------------------------------------------------------------

function notificationRef(db, ownerUid = ALICE) {
  return doc(collection(db, 'users', ownerUid, 'notifications'));
}

test('a valid follow notification (no photo) is allowed', async () => {
  const db = dbFor(MALLORY);
  await assertSucceeds(
    setDoc(doc(db, 'users', ALICE, 'notifications', `follow_${MALLORY}`), {
      type: 'follow',
      fromUid: MALLORY,
      fromName: 'Mallory',
      fromPhotoUrl: null,
      createdAt: serverTimestamp(),
      read: false,
    })
  );
});

test('a valid follow notification with an allowlisted Cloudinary photo is allowed', async () => {
  const db = dbFor(MALLORY);
  await assertSucceeds(
    setDoc(doc(db, 'users', ALICE, 'notifications', `follow_${MALLORY}`), {
      type: 'follow',
      fromUid: MALLORY,
      fromName: 'Mallory',
      fromPhotoUrl: 'https://res.cloudinary.com/vjvcigkt/image/upload/v1/avatars/mallory.jpg',
      createdAt: serverTimestamp(),
      read: false,
    })
  );
});

test('a valid groupRideInvite notification with a groupRideId is allowed', async () => {
  // The creator inviting a rider on the ride's invitedIds.
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(notificationRef(db, MALLORY), {
      type: 'groupRideInvite',
      fromUid: ALICE,
      fromName: 'Alice',
      fromPhotoUrl: '',
      groupRideId: GROUP_RIDE_ID,
      createdAt: serverTimestamp(),
      read: false,
    })
  );
});

test('a valid groupRideJoined notification with a groupRideId is allowed', async () => {
  // A member telling the ride's creator they joined.
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await updateDoc(doc(ctx.firestore(), 'groupRides', GROUP_RIDE_ID),
      { memberIds: [ALICE, MALLORY], invitedIds: [] });
  });
  const db = dbFor(MALLORY);
  await assertSucceeds(
    setDoc(notificationRef(db), {
      type: 'groupRideJoined',
      fromUid: MALLORY,
      fromName: 'Mallory',
      fromPhotoUrl: '',
      groupRideId: GROUP_RIDE_ID,
      createdAt: serverTimestamp(),
      read: false,
    })
  );
});

test('a groupRideJoined notification with no groupRideId is denied', async () => {
  const db = dbFor(MALLORY);
  await assertFails(
    setDoc(notificationRef(db), {
      type: 'groupRideJoined',
      fromUid: MALLORY,
      fromName: 'Mallory',
      fromPhotoUrl: '',
      createdAt: serverTimestamp(),
      read: false,
    })
  );
});

test('a notification with an unknown type is denied', async () => {
  const db = dbFor(MALLORY);
  await assertFails(
    setDoc(notificationRef(db), {
      type: 'systemAlert',
      fromUid: MALLORY,
      fromName: 'Admin: verify your account',
      createdAt: serverTimestamp(),
      read: false,
    })
  );
});

test('a notification with a non-allowlisted fromPhotoUrl (the tracking-pixel vector) is denied', async () => {
  const db = dbFor(MALLORY);
  await assertFails(
    setDoc(doc(db, 'users', ALICE, 'notifications', `follow_${MALLORY}`), {
      type: 'follow',
      fromUid: MALLORY,
      fromName: 'Mallory',
      fromPhotoUrl: 'https://attacker.example/pixel.png',
      createdAt: serverTimestamp(),
      read: false,
    })
  );
});

test('a groupRideInvite notification with no groupRideId is denied', async () => {
  const db = dbFor(MALLORY);
  await assertFails(
    setDoc(notificationRef(db), {
      type: 'groupRideInvite',
      fromUid: MALLORY,
      fromName: 'Mallory',
      fromPhotoUrl: '',
      createdAt: serverTimestamp(),
      read: false,
    })
  );
});

test('a notification spoofing fromUid as someone else is still denied', async () => {
  const db = dbFor(MALLORY);
  await assertFails(
    setDoc(doc(db, 'users', ALICE, 'notifications', `follow_${MALLORY}`), {
      type: 'follow',
      fromUid: ALICE,
      fromName: 'Alice',
      fromPhotoUrl: null,
      createdAt: serverTimestamp(),
      read: false,
    })
  );
});

// ---------------------------------------------------------------------------
// crashNotifications/{id} — §33.18: create-only, no client update/delete.
// ---------------------------------------------------------------------------

test('a rider can create their own pending crash notification', async () => {
  const db = dbFor(MALLORY);
  await assertSucceeds(
    setDoc(doc(db, 'crashNotifications', RIDE_ID), {
      uid: MALLORY,
      rideId: RIDE_ID,
      status: 'pending',
    })
  );
});

test('a crash notification created with a non-pending status is denied', async () => {
  const db = dbFor(MALLORY);
  await assertFails(
    setDoc(doc(db, 'crashNotifications', RIDE_ID), {
      uid: MALLORY,
      rideId: RIDE_ID,
      status: 'acknowledged',
    })
  );
});

// §83.19: the document id must BE the rideId, which makes a retried crash
// sequence idempotent instead of creating a second alert for the same ride.
// This is NOT an abuse bound — a client can invent an id and match rideId to
// it. Rules can't limit request volume; App Check is the control for that.
test('a crash notification whose id is not the rideId is denied', async () => {
  const db = dbFor(MALLORY);
  await assertFails(
    setDoc(doc(db, 'crashNotifications', 'some-other-id'), {
      uid: MALLORY,
      rideId: RIDE_ID,
      status: 'pending',
    })
  );
});

test('a rider cannot rewrite their own crash notification status after creation', async () => {
  // The exact §33.18 exploit: suppress the escalation by self-acknowledging.
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'crashNotifications', RIDE_ID), {
      uid: MALLORY,
      rideId: RIDE_ID,
      status: 'pending',
    });
  });
  const db = dbFor(MALLORY);
  await assertFails(
    updateDoc(doc(db, 'crashNotifications', RIDE_ID), { status: 'acknowledged' })
  );
});

// ---------------------------------------------------------------------------
// groupRides/{id}/voiceNotes/{noteId} — push-to-talk clips, create+read only.
// ---------------------------------------------------------------------------

/** A syntactically valid voice-note payload, as GroupRideRepository writes it. */
function voiceNoteData(overrides = {}) {
  return {
    senderId: ALICE,
    senderName: 'Alice',
    senderPhotoUrl: '',
    audioUrl:
      'https://res.cloudinary.com/vjvcigkt/video/upload/v1/voiceNotes/clip.m4a',
    durationMs: 2000,
    createdAt: serverTimestamp(),
    ...overrides,
  };
}

function voiceNotesCollection(db) {
  return collection(db, 'groupRides', GROUP_RIDE_ID, 'voiceNotes');
}

test('a joined member can send a voice note', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(doc(voiceNotesCollection(db)), voiceNoteData())
  );
});

test('an invited-but-not-yet-joined rider cannot send a voice note', async () => {
  const db = dbFor(MALLORY);
  await assertFails(
    setDoc(
      doc(voiceNotesCollection(db)),
      voiceNoteData({ senderId: MALLORY, senderName: 'Mallory' })
    )
  );
});

test('a rider with no relationship to the ride cannot send a voice note', async () => {
  const db = dbFor(STRANGER);
  await assertFails(
    setDoc(
      doc(voiceNotesCollection(db)),
      voiceNoteData({ senderId: STRANGER, senderName: 'Stranger' })
    )
  );
});

test('sending a voice note as somebody else is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(doc(voiceNotesCollection(db)), voiceNoteData({ senderId: MALLORY }))
  );
});

test('a voice note with an extra field is denied (hasOnly)', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(
      doc(voiceNotesCollection(db)),
      voiceNoteData({ note: 'not on the whitelist' })
    )
  );
});

test('a voice note pointing off Cloudinary is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(
      doc(voiceNotesCollection(db)),
      voiceNoteData({ audioUrl: 'https://evil.example.com/clip.m4a' })
    )
  );
});

test('a voice note under the 800ms accidental-tap floor is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(doc(voiceNotesCollection(db)), voiceNoteData({ durationMs: 500 }))
  );
});

test('a voice note over the 60s ceiling is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(doc(voiceNotesCollection(db)), voiceNoteData({ durationMs: 90000 }))
  );
});

test('a voice note stamped with a client clock instead of serverTimestamp() is denied', async () => {
  // The spoof this file's other create-time checks all guard against: a
  // plain Date lets the sender claim any moment, including one that would
  // let a note jump ahead of ones that arrived first.
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(doc(voiceNotesCollection(db)), voiceNoteData({ createdAt: new Date() }))
  );
});

test('a sent voice note cannot be updated by anyone, including its sender', async () => {
  let noteRef;
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    noteRef = doc(collection(ctx.firestore(), 'groupRides', GROUP_RIDE_ID, 'voiceNotes'));
    await setDoc(noteRef, voiceNoteData());
  });

  const db = dbFor(ALICE);
  await assertFails(updateDoc(doc(db, noteRef.path), { durationMs: 5000 }));
});

// GroupRideRepository.deleteGroupRide() deletes every voice note before the
// ride doc; with delete pinned to false, deleting a ride with any clip failed
// half-way through.
test('only the ride creator can delete a voice note', async () => {
  let noteRef;
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    noteRef = doc(collection(ctx.firestore(), 'groupRides', GROUP_RIDE_ID, 'voiceNotes'));
    await setDoc(noteRef, voiceNoteData());
  });

  await assertFails(deleteDoc(doc(dbFor(MALLORY), noteRef.path)));
  await assertFails(deleteDoc(doc(dbFor(STRANGER), noteRef.path)));
  await assertSucceeds(deleteDoc(doc(dbFor(ALICE), noteRef.path)));
});

test('an invited-but-not-yet-joined rider can still read voice notes', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(
      doc(collection(ctx.firestore(), 'groupRides', GROUP_RIDE_ID, 'voiceNotes')),
      voiceNoteData()
    );
  });
  const db = dbFor(MALLORY);
  const snap = await getDocs(voiceNotesCollection(db));
  assert.equal(snap.empty, false);
});

test('a rider with no relationship to the ride cannot read voice notes', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(
      doc(collection(ctx.firestore(), 'groupRides', GROUP_RIDE_ID, 'voiceNotes')),
      voiceNoteData()
    );
  });
  const db = dbFor(STRANGER);
  await assertFails(getDocs(voiceNotesCollection(db)));
});

// ---------------------------------------------------------------------------
// roadSpeedSamples/{segmentId}/samples/{sampleId} — anonymous, no-owner,
// bounded-shape create-only pool (road-baseline feature, 2026-08-28).
// ---------------------------------------------------------------------------

const SEGMENT_ID = 'w7z3s';

/** A syntactically valid road-speed sample, as _publishSegmentBaselines writes it. */
function roadSpeedSampleData(overrides = {}) {
  return {
    speedKmh: 42.5,
    weekday: 3,
    hour: 14,
    weatherCode: 1,
    day: todayUtc(),
    ...overrides,
  };
}

/** UTC day number (days since the epoch), the sample's only time field. */
function todayUtc() {
  return Math.floor(Date.now() / 86400000);
}

function roadSpeedSamplesCollection(db, segmentId = SEGMENT_ID) {
  return collection(db, 'roadSpeedSamples', segmentId, 'samples');
}

test('any authenticated rider can contribute a valid sample', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(doc(roadSpeedSamplesCollection(db)), roadSpeedSampleData())
  );
});

test('a sample with no weather (fetch failed) is still allowed', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(
      doc(roadSpeedSamplesCollection(db)),
      roadSpeedSampleData({ weatherCode: null })
    )
  );
});

test('an unauthenticated writer cannot contribute a sample', async () => {
  const db = testEnv.unauthenticatedContext().firestore();
  await assertFails(
    setDoc(doc(roadSpeedSamplesCollection(db)), roadSpeedSampleData())
  );
});

test('an unauthenticated reader cannot read the pool either', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(
      doc(collection(ctx.firestore(), 'roadSpeedSamples', SEGMENT_ID, 'samples')),
      roadSpeedSampleData()
    );
  });
  const db = testEnv.unauthenticatedContext().firestore();
  await assertFails(getDocs(roadSpeedSamplesCollection(db)));
});

test('a signed-in rider can read the pool for a segment they never rode', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(
      doc(collection(ctx.firestore(), 'roadSpeedSamples', SEGMENT_ID, 'samples')),
      roadSpeedSampleData()
    );
  });
  const db = dbFor(STRANGER);
  const snap = await getDocs(roadSpeedSamplesCollection(db));
  assert.equal(snap.empty, false);
});

test('a sample carrying a uid (identifying the rider) is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(
      doc(roadSpeedSamplesCollection(db)),
      roadSpeedSampleData({ uid: ALICE })
    )
  );
});

test('speedKmh above the plausibility ceiling is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(
      doc(roadSpeedSamplesCollection(db)),
      roadSpeedSampleData({ speedKmh: 500 })
    )
  );
});

test('a negative speedKmh is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(
      doc(roadSpeedSamplesCollection(db)),
      roadSpeedSampleData({ speedKmh: -1 })
    )
  );
});

test('weekday outside 1-7 is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(
      doc(roadSpeedSamplesCollection(db)),
      roadSpeedSampleData({ weekday: 8 })
    )
  );
});

test('hour outside 0-23 is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(
      doc(roadSpeedSamplesCollection(db)),
      roadSpeedSampleData({ hour: 24 })
    )
  );
});

test('a non-integer weatherCode is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(
      doc(roadSpeedSamplesCollection(db)),
      roadSpeedSampleData({ weatherCode: 'sunny' })
    )
  );
});

test('a sample with an exact timestamp is denied, server or client clock', async () => {
  const db = dbFor(ALICE);
  for (const createdAt of [serverTimestamp(), new Date()]) {
    await assertFails(
      setDoc(doc(roadSpeedSamplesCollection(db)), roadSpeedSampleData({ createdAt }))
    );
  }
  // Nor can an exact time ride in the day field itself.
  await assertFails(
    setDoc(doc(roadSpeedSamplesCollection(db)), roadSpeedSampleData({ day: serverTimestamp() }))
  );
});

test('a sample from yesterday (UTC) is allowed, so a ride over midnight still counts', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(doc(roadSpeedSamplesCollection(db)), roadSpeedSampleData({ day: todayUtc() - 1 }))
  );
});

test('a sample without a day, or dated in the future or the past, is denied', async () => {
  const db = dbFor(ALICE);
  const { day, ...noDay } = roadSpeedSampleData();
  await assertFails(setDoc(doc(roadSpeedSamplesCollection(db)), noDay));
  for (const bad of [todayUtc() + 1, todayUtc() - 2, todayUtc() + 0.5, String(todayUtc())]) {
    await assertFails(
      setDoc(doc(roadSpeedSamplesCollection(db)), roadSpeedSampleData({ day: bad }))
    );
  }
});

test('a sample can never be updated or deleted, even by its own contributor', async () => {
  let sampleRef;
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    sampleRef = doc(
      collection(ctx.firestore(), 'roadSpeedSamples', SEGMENT_ID, 'samples')
    );
    await setDoc(sampleRef, roadSpeedSampleData());
  });

  const db = dbFor(ALICE);
  await assertFails(updateDoc(doc(db, sampleRef.path), { speedKmh: 999 }));
  await assertFails(deleteDoc(doc(db, sampleRef.path)));
});

// ---------------------------------------------------------------------------
// groupRideJoinCodes/{code} + the code-join door on groupRides — a stranger
// joining an active ride via a shared 6-character code instead of an invite
// (GroupRideRepository.joinByCode).
// ---------------------------------------------------------------------------

test('any signed-in rider can resolve a known join code', async () => {
  const db = dbFor(STRANGER);
  const snap = await getDoc(doc(db, 'groupRideJoinCodes', JOIN_CODE));
  assert.equal(snap.exists(), true);
  assert.equal(snap.data().groupRideId, GROUP_RIDE_ID);
});

test('join codes cannot be listed/enumerated', async () => {
  const db = dbFor(STRANGER);
  await assertFails(getDocs(collection(db, 'groupRideJoinCodes')));
});

test('a standalone join code mapping pointing at a missing ride is denied (§101.S3)', async () => {
  // This used to succeed: the rule only pinned the shape, so any rider could
  // squat an unused code with a bogus groupRideId.
  const db = dbFor(STRANGER);
  await assertFails(
    setDoc(doc(db, 'groupRideJoinCodes', 'ZZ99ZZ'), {
      groupRideId: 'some-other-ride',
      createdAt: serverTimestamp(),
    })
  );
});

test('a join code mapping with an extra field is denied', async () => {
  const db = dbFor(STRANGER);
  await assertFails(
    setDoc(doc(db, 'groupRideJoinCodes', 'ZZ99ZZ'), {
      groupRideId: 'some-other-ride',
      createdAt: serverTimestamp(),
      extra: 'nope',
    })
  );
});

test('a join code mapping stamped with a client clock is denied', async () => {
  const db = dbFor(STRANGER);
  await assertFails(
    setDoc(doc(db, 'groupRideJoinCodes', 'ZZ99ZZ'), {
      groupRideId: 'some-other-ride',
      createdAt: new Date(),
    })
  );
});

test('an existing join code mapping cannot be overwritten or deleted', async () => {
  const db = dbFor(STRANGER);
  await assertFails(
    setDoc(doc(db, 'groupRideJoinCodes', JOIN_CODE), {
      groupRideId: 'hijacked-ride',
      createdAt: serverTimestamp(),
    })
  );
  await assertFails(deleteDoc(doc(db, 'groupRideJoinCodes', JOIN_CODE)));
});

test('a rider with no relationship to an ACTIVE ride can still get() it by id', async () => {
  // This is what lets the "confirm join" screen preview a ride resolved from
  // a join code, before the rider has any membership relationship to it.
  const db = dbFor(STRANGER);
  await assertSucceeds(getDoc(doc(db, 'groupRides', GROUP_RIDE_ID)));
});

test('a member can list active group rides filtered to their own memberIds', async () => {
  // The Social feed's "Riding Now" strip: watchActiveGroupRidesForUser.
  const db = dbFor(ALICE);
  const q = query(
    collection(db, 'groupRides'),
    where('memberIds', 'array-contains', ALICE),
    where('status', '==', 'active')
  );
  const snap = await assertSucceeds(getDocs(q));
  assert.equal(snap.size, 1);
  assert.equal(snap.docs[0].id, GROUP_RIDE_ID);
});

test('a rider cannot list active group rides by someone else\'s memberIds', async () => {
  // Mallory is merely invited, not a member — she can get() the ride directly
  // (it's active) but may not query the collection filtered to Alice's uid.
  const db = dbFor(MALLORY);
  const q = query(
    collection(db, 'groupRides'),
    where('memberIds', 'array-contains', ALICE),
    where('status', '==', 'active')
  );
  await assertFails(getDocs(q));
});

test('an unfiltered list of group rides is still denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(getDocs(collection(db, 'groupRides')));
});

test('a stranger cannot get() a ride that is not active', async () => {
  const PLANNED_RIDE_ID = 'group-ride-planned';
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'groupRides', PLANNED_RIDE_ID), {
      creatorId: ALICE,
      creatorName: 'Alice',
      name: "Alice's planned ride",
      startTime: new Date(),
      status: 'planned',
      memberIds: [ALICE],
      invitedIds: [],
      createdAt: new Date(),
      maxParticipants: 20,
    });
  });
  const db = dbFor(STRANGER);
  await assertFails(getDoc(doc(db, 'groupRides', PLANNED_RIDE_ID)));
});

test('a stranger can join an active ride by adding exactly themselves to memberIds', async () => {
  const db = dbFor(STRANGER);
  await assertSucceeds(
    updateDoc(doc(db, 'groupRides', GROUP_RIDE_ID), {
      memberIds: [ALICE, STRANGER],
    })
  );
});

test('joining cannot add anyone other than the caller', async () => {
  const db = dbFor(STRANGER);
  await assertFails(
    updateDoc(doc(db, 'groupRides', GROUP_RIDE_ID), {
      memberIds: [ALICE, STRANGER, MALLORY],
    })
  );
});

test('joining cannot touch any field besides memberIds', async () => {
  const db = dbFor(STRANGER);
  await assertFails(
    updateDoc(doc(db, 'groupRides', GROUP_RIDE_ID), {
      memberIds: [ALICE, STRANGER],
      name: 'Renamed by a stranger',
    })
  );
});

test('joining a non-active ride via the code door is denied', async () => {
  const ENDED_RIDE_ID = 'group-ride-ended';
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'groupRides', ENDED_RIDE_ID), {
      creatorId: ALICE,
      creatorName: 'Alice',
      name: "Alice's ended ride",
      startTime: new Date(),
      status: 'completed',
      memberIds: [ALICE],
      invitedIds: [],
      createdAt: new Date(),
      maxParticipants: 20,
    });
  });
  const db = dbFor(STRANGER);
  await assertFails(
    updateDoc(doc(db, 'groupRides', ENDED_RIDE_ID), {
      memberIds: [ALICE, STRANGER],
    })
  );
});

test('joining a full ride via the code door is denied', async () => {
  const FULL_RIDE_ID = 'group-ride-full';
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'groupRides', FULL_RIDE_ID), {
      creatorId: ALICE,
      creatorName: 'Alice',
      name: "Alice's full ride",
      startTime: new Date(),
      status: 'active',
      memberIds: [ALICE],
      invitedIds: [],
      createdAt: new Date(),
      maxParticipants: 1,
    });
  });
  const db = dbFor(STRANGER);
  await assertFails(
    updateDoc(doc(db, 'groupRides', FULL_RIDE_ID), {
      memberIds: [ALICE, STRANGER],
    })
  );
});

test('a stranger can write their own roster row while joining an active ride', async () => {
  const db = dbFor(STRANGER);
  await assertSucceeds(
    setDoc(doc(db, 'groupRides', GROUP_RIDE_ID, 'members', STRANGER), {
      userId: STRANGER,
      userName: 'Stranger',
      userPhotoUrl: '',
      joinedAt: new Date(),
      status: 'joined',
    })
  );
});

test('a stranger cannot write someone else\'s roster row via the code door', async () => {
  const db = dbFor(STRANGER);
  await assertFails(
    setDoc(doc(db, 'groupRides', GROUP_RIDE_ID, 'members', MALLORY), {
      userId: MALLORY,
      userName: 'Mallory',
      userPhotoUrl: '',
      joinedAt: new Date(),
      status: 'joined',
    })
  );
});

test('a rider can delete their own users/{uid} document', async () => {
  await testEnv.withSecurityRulesDisabled(async (admin) => {
    await setDoc(doc(admin.firestore(), 'users', ALICE), {
      displayName: 'Alice',
      email: 'alice@example.com',
      visibility: 'public',
    });
  });
  const db = dbFor(ALICE);
  await assertSucceeds(deleteDoc(doc(db, 'users', ALICE)));
});

test('a stranger cannot delete another rider\'s users/{uid} document', async () => {
  await testEnv.withSecurityRulesDisabled(async (admin) => {
    await setDoc(doc(admin.firestore(), 'users', ALICE), {
      displayName: 'Alice',
      email: 'alice@example.com',
      visibility: 'public',
    });
  });
  const db = dbFor(MALLORY);
  await assertFails(deleteDoc(doc(db, 'users', ALICE)));
});

test('a rider can delete their own livePointers/{uid} document', async () => {
  await testEnv.withSecurityRulesDisabled(async (admin) => {
    await setDoc(doc(admin.firestore(), 'livePointers', ALICE), {
      uid: ALICE,
      token: 'tok-1',
      active: true,
    });
  });
  const db = dbFor(ALICE);
  await assertSucceeds(deleteDoc(doc(db, 'livePointers', ALICE)));
});

// §90.D7: the uid-keyed pointer is no longer public; the password link is.
test('a stranger cannot read livePointers/{uid}', async () => {
  await testEnv.withSecurityRulesDisabled(async (admin) => {
    await setDoc(doc(admin.firestore(), 'livePointers', ALICE), {
      uid: ALICE, token: 'tok-1', active: true,
    });
  });
  const anon = testEnv.unauthenticatedContext().firestore();
  await assertFails(getDoc(doc(anon, 'livePointers', ALICE)));
  await assertSucceeds(getDoc(doc(dbFor(ALICE), 'livePointers', ALICE)));
});

const LINK_KEY = 'a'.repeat(64);

test('anyone holding the key can get a handleLinks doc, nobody can list', async () => {
  await testEnv.withSecurityRulesDisabled(async (admin) => {
    await setDoc(doc(admin.firestore(), 'handleLinks', LINK_KEY), {
      uid: ALICE, token: 'tok-1', active: true,
    });
  });
  const anon = testEnv.unauthenticatedContext().firestore();
  await assertSucceeds(getDoc(doc(anon, 'handleLinks', LINK_KEY)));
  await assertFails(getDocs(collection(anon, 'handleLinks')));
});

test('a rider can create, update and delete only their own handleLinks doc', async () => {
  const alice = dbFor(ALICE);
  const ref = doc(alice, 'handleLinks', LINK_KEY);
  await assertFails(setDoc(doc(alice, 'handleLinks', 'not-a-hash'), { uid: ALICE }));
  await assertFails(setDoc(ref, { uid: MALLORY, token: 'b'.repeat(32), active: true }));
  await assertFails(setDoc(ref, { uid: ALICE, password: 'x' }));
  await assertSucceeds(setDoc(ref, { uid: ALICE, token: 'b'.repeat(32), active: true }));
  await assertSucceeds(updateDoc(ref, { active: false, lastLat: 23.7, lastLng: 90.4 }));

  const mallory = doc(dbFor(MALLORY), 'handleLinks', LINK_KEY);
  await assertFails(setDoc(mallory, { uid: MALLORY, token: 'b'.repeat(32), active: true }));
  await assertFails(deleteDoc(mallory));
  await assertSucceeds(deleteDoc(ref));
});

// Security sweep B9 (pairs with C4): account erasure deletes live_shares/{token}
// for the token on these docs, so a token of '/' would wipe every rider's.
test('B9: a live-share pointer token must be 32 alphanumerics or null', async () => {
  const alice = dbFor(ALICE);
  const pointer = doc(alice, 'livePointers', ALICE);
  const link = doc(alice, 'handleLinks', LINK_KEY);
  const TOKEN = 'Ab3'.repeat(10) + 'xY';
  for (const bad of ['/', '../x', 'a'.repeat(31), 'a'.repeat(33), 'a/'.repeat(16)]) {
    await assertFails(setDoc(pointer, { uid: ALICE, token: bad, active: true }));
    await assertFails(setDoc(link, { uid: ALICE, token: bad, active: true }));
  }
  // _maybePublishLivePointer, then the outbox teardown's merge.
  await assertSucceeds(setDoc(link, { uid: ALICE, token: TOKEN, active: true, updatedAt: serverTimestamp() },
    { merge: true }));
  await assertFails(updateDoc(link, { token: '/' }));
  await assertSucceeds(setDoc(link, { uid: ALICE, token: null, active: false, lastLat: 23.7, lastLng: 90.4,
    lastSeenAt: new Date(), updatedAt: serverTimestamp() }, { merge: true }));
  // Build 29's uid-keyed pointer: publish, then clear.
  await assertSucceeds(setDoc(pointer, { uid: ALICE, token: TOKEN, active: true }));
  await assertFails(updateDoc(pointer, { token: '/' }));
  await assertSucceeds(setDoc(pointer, { uid: ALICE, token: null, active: false }));
});

// §78.14: new chats live at the deterministic DM id `<uidA>_<uidB>` (sorted),
// created in a transaction by ChatRepository.getOrCreateChat. The
// `chat-alice-mallory` docs seeded below stand in for legacy random-id chats,
// which must keep working for read/update/messages.
const DM_ID = `${ALICE}_${MALLORY}`; // ALICE < MALLORY

test('a rider can create a chat at the deterministic DM id', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(doc(db, 'chats', DM_ID), {
      participants: [ALICE, MALLORY],
      updatedAt: serverTimestamp(),
    })
  );
});

test('the getOrCreateChat transaction (read missing DM, then create) succeeds', async () => {
  const db = dbFor(MALLORY);
  await assertSucceeds(
    runTransaction(db, async (tx) => {
      const ref = doc(db, 'chats', DM_ID);
      const snap = await tx.get(ref);
      if (!snap.exists()) {
        tx.set(ref, { participants: [ALICE, MALLORY], updatedAt: serverTimestamp() });
      }
    })
  );
});

test('creating a chat at a random (legacy-style) id is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(doc(db, 'chats', 'chat-alice-mallory'), {
      participants: [ALICE, MALLORY],
      updatedAt: serverTimestamp(),
    })
  );
});

test('creating a DM with participants out of sorted order is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(doc(db, 'chats', DM_ID), {
      participants: [MALLORY, ALICE],
      updatedAt: serverTimestamp(),
    })
  );
});

test('a stranger cannot create a DM between two other riders', async () => {
  const db = dbFor(STRANGER);
  await assertFails(
    setDoc(doc(db, 'chats', DM_ID), {
      participants: [ALICE, MALLORY],
      updatedAt: serverTimestamp(),
    })
  );
});

test('a DM created with an extra field (e.g. a forged lastMessage) is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(doc(db, 'chats', DM_ID), {
      participants: [ALICE, MALLORY],
      updatedAt: serverTimestamp(),
      lastMessage: { senderId: MALLORY, text: 'forged' },
    })
  );
});

test('a rider cannot DM themselves', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(doc(db, 'chats', `${ALICE}_${ALICE}`), {
      participants: [ALICE, ALICE],
      updatedAt: serverTimestamp(),
    })
  );
});

test('a rider can probe their own not-yet-created DM, but not two other riders\'', async () => {
  await assertSucceeds(getDoc(doc(dbFor(ALICE), 'chats', DM_ID)));
  await assertFails(getDoc(doc(dbFor(STRANGER), 'chats', DM_ID)));
});

test('a stranger still cannot read an existing DM', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'chats', DM_ID), {
      participants: [ALICE, MALLORY],
      updatedAt: new Date(),
    });
  });
  await assertSucceeds(getDoc(doc(dbFor(MALLORY), 'chats', DM_ID)));
  await assertFails(getDoc(doc(dbFor(STRANGER), 'chats', DM_ID)));
});

test('a blocked rider can get() the one block doc naming them, but not list or read others', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    const adminDb = ctx.firestore();
    await setDoc(doc(adminDb, 'users', MALLORY, 'blocks', ALICE), { blockedAt: new Date() });
    await setDoc(doc(adminDb, 'users', MALLORY, 'blocks', STRANGER), { blockedAt: new Date() });
  });
  const alice = dbFor(ALICE);
  await assertSucceeds(getDoc(doc(alice, 'users', MALLORY, 'blocks', ALICE)));
  await assertFails(getDoc(doc(alice, 'users', MALLORY, 'blocks', STRANGER)));
  await assertFails(getDocs(collection(alice, 'users', MALLORY, 'blocks')));
  await assertFails(setDoc(doc(alice, 'users', MALLORY, 'blocks', ALICE), { blockedAt: new Date() }));
});

test('a legacy random-id chat is still readable by its participants', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'chats', 'chat-alice-mallory'), {
      participants: [MALLORY, ALICE], // legacy docs were never sorted
      updatedAt: new Date(),
    });
  });
  await assertSucceeds(getDoc(doc(dbFor(ALICE), 'chats', 'chat-alice-mallory')));
});

test('a stranger cannot read a chat they are not participant of', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    const adminDb = ctx.firestore();
    await setDoc(doc(adminDb, 'chats', 'chat-alice-mallory'), {
      participants: [ALICE, MALLORY],
      updatedAt: new Date(),
    });
  });
  const db = dbFor(STRANGER);
  await assertFails(getDoc(doc(db, 'chats', 'chat-alice-mallory')));
});

test('a participant can send a message to the chat', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    const adminDb = ctx.firestore();
    await setDoc(doc(adminDb, 'chats', 'chat-alice-mallory'), {
      participants: [ALICE, MALLORY],
      updatedAt: new Date(),
    });
  });
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(doc(db, 'chats', 'chat-alice-mallory', 'messages', 'msg-1'), {
      senderId: ALICE,
      text: 'Hello Mallory!',
      createdAt: serverTimestamp(),
      isRead: false,
    })
  );
});

test('a blocked sender cannot send a message to the recipient', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    const adminDb = ctx.firestore();
    await setDoc(doc(adminDb, 'chats', 'chat-alice-mallory'), {
      participants: [ALICE, MALLORY],
      updatedAt: new Date(),
    });
    // Mallory blocks Alice
    await setDoc(doc(adminDb, 'users', MALLORY, 'blocks', ALICE), {
      blockedAt: new Date(),
    });
  });
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(doc(db, 'chats', 'chat-alice-mallory', 'messages', 'msg-2'), {
      senderId: ALICE,
      text: 'Trying to reach you...',
      createdAt: serverTimestamp(),
      isRead: false,
    })
  );
});

// docs/Issues.md §62.4: a chat participant used to be able to rewrite ANY
// field on the chat doc or a message, including `participants` itself (an
// unconsented third party added to a DM) or another rider's message text.
test('a participant cannot add a third party to a 1:1 chat via update', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'chats', 'chat-alice-mallory'), {
      participants: [ALICE, MALLORY],
      updatedAt: new Date(),
    });
  });
  const db = dbFor(ALICE);
  await assertFails(
    updateDoc(doc(db, 'chats', 'chat-alice-mallory'), {
      participants: [ALICE, MALLORY, STRANGER],
    })
  );
});

test('a participant CAN update lastMessage/updatedAt only', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'chats', 'chat-alice-mallory'), {
      participants: [ALICE, MALLORY],
      updatedAt: new Date(),
    });
  });
  const db = dbFor(ALICE);
  await assertSucceeds(
    updateDoc(doc(db, 'chats', 'chat-alice-mallory'), {
      lastMessage: { senderId: ALICE, text: 'hi', createdAt: serverTimestamp() },
      updatedAt: serverTimestamp(),
    })
  );
});

test('a recipient can no longer update a message at all (isRead or text)', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    const adminDb = ctx.firestore();
    await setDoc(doc(adminDb, 'chats', 'chat-alice-mallory'), {
      participants: [ALICE, MALLORY],
      updatedAt: new Date(),
    });
    await setDoc(doc(adminDb, 'chats', 'chat-alice-mallory', 'messages', 'msg-3'), {
      senderId: ALICE,
      text: 'Hello Mallory!',
      createdAt: new Date(),
      isRead: false,
    });
  });
  const mallory = dbFor(MALLORY);
  // markMessagesAsRead was removed (§90.A12) and so was its update rule.
  await assertFails(
    updateDoc(doc(mallory, 'chats', 'chat-alice-mallory', 'messages', 'msg-3'), {
      isRead: true,
    })
  );
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'chats', 'chat-alice-mallory', 'messages', 'msg-4'), {
      senderId: ALICE,
      text: 'Another one',
      createdAt: new Date(),
      isRead: false,
    });
  });
  await assertFails(
    updateDoc(doc(mallory, 'chats', 'chat-alice-mallory', 'messages', 'msg-4'), {
      text: 'tampered',
    })
  );
});

test('the sender cannot mark their own message as read (undoing an isToxic hide)', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    const adminDb = ctx.firestore();
    await setDoc(doc(adminDb, 'chats', 'chat-alice-mallory'), {
      participants: [ALICE, MALLORY],
      updatedAt: new Date(),
    });
    await setDoc(doc(adminDb, 'chats', 'chat-alice-mallory', 'messages', 'msg-5'), {
      senderId: ALICE,
      text: '*** This message was hidden by automated moderation ***',
      isToxic: true,
      createdAt: new Date(),
      isRead: false,
    });
  });
  const alice = dbFor(ALICE);
  await assertFails(
    updateDoc(doc(alice, 'chats', 'chat-alice-mallory', 'messages', 'msg-5'), {
      isToxic: false,
      text: 'unhidden text',
    })
  );
});

// docs/Issues.md §62.1: the shared-ride owner's own create/update branch used
// to accept any distance/speed/counter values with no plausibility check.
function sharedRideData(overrides = {}) {
  return {
    userId: ALICE,
    userName: 'Alice',
    userPhotoUrl: '',
    bikeId: 'bike-1',
    bikeName: 'Bike',
    bikeType: 'sport',
    rideDate: new Date(),
    distanceKm: 50,
    durationSeconds: 3600,
    maxSpeedKmh: 90,
    polyline: [],
    createdAt: new Date(),
    audience: 'public',
    allowedUserIds: [],
    comments: 0,
    upvotes: 0,
    downvotes: 0,
    ...overrides,
  };
}

test('sharing a ride with plausible stats succeeds', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(setDoc(doc(db, 'rides', 'ride-new-1'), sharedRideData()));
});

// Riding-score event counts: RideShareModel.toMap() writes them as explicit
// nulls when unknown (e.g. an outbox share queued before score-sharing
// existed). `data.get(key, default)` doesn't substitute for a present null,
// so the rule has to accept null itself.
test('sharing a ride with null riding-score counts succeeds', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(
      doc(db, 'rides', 'ride-new-score-null'),
      sharedRideData({ hardBrakeCount: null, rapidAccelCount: null, highJerkCount: null })
    )
  );
});

test('sharing a ride with plausible riding-score counts succeeds', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(
      doc(db, 'rides', 'ride-new-score-ok'),
      sharedRideData({ hardBrakeCount: 2, rapidAccelCount: 1, highJerkCount: 7 })
    )
  );
});

test('sharing a ride with negative riding-score counts is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(
      doc(db, 'rides', 'ride-new-score-neg'),
      sharedRideData({ hardBrakeCount: -50, rapidAccelCount: 0, highJerkCount: 0 })
    )
  );
});

test('a share may carry its moving time, on create and on re-share', async () => {
  const ref = doc(dbFor(ALICE), 'rides', 'ride-moving-ok');
  await assertSucceeds(setDoc(ref, sharedRideData()));
  await assertSucceeds(setDoc(ref, { movingSeconds: 1800 }, { merge: true }));
  await assertSucceeds(
    setDoc(doc(dbFor(ALICE), 'rides', 'ride-moving-new'), sharedRideData({ movingSeconds: 3600 }))
  );
});

test('a moving time that is no int, negative or over the duration is denied', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(setDoc(doc(db, 'rides', 'ride-moving-old'), sharedRideData()));
  for (const movingSeconds of ['1800', 1800.5, -1, 3601]) {
    await assertFails(
      setDoc(doc(db, 'rides', 'ride-moving-bad'), sharedRideData({ movingSeconds }))
    );
    await assertFails(
      setDoc(doc(db, 'rides', 'ride-moving-old'), { movingSeconds }, { merge: true })
    );
  }
});

test('sharing a ride with a fabricated 9999 km/h top speed is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(doc(db, 'rides', 'ride-new-2'), sharedRideData({ maxSpeedKmh: 9999 }))
  );
});

test('sharing a ride pre-loaded with fake upvotes is denied', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(doc(db, 'rides', 'ride-new-3'), sharedRideData({ upvotes: 50000 }))
  );
});

test('the owner cannot inflate their own ride upvotes/maxSpeed via a plain update', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'rides', 'ride-existing-1'), sharedRideData());
  });
  const db = dbFor(ALICE);
  await assertFails(
    updateDoc(doc(db, 'rides', 'ride-existing-1'), { maxSpeedKmh: 500 })
  );
  await assertFails(
    updateDoc(doc(db, 'rides', 'ride-existing-1'), { upvotes: 999 })
  );
});

test('the owner CAN edit a caption on an existing share without touching stats', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'rides', 'ride-existing-2'), sharedRideData());
  });
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(doc(db, 'rides', 'ride-existing-2'), sharedRideData({ caption: 'great ride' }), { merge: true })
  );
});

// docs/Issues.md §62.2: users/{uid}.publicStats used to accept any value with
// no server-side validation at all.
test('a rider cannot fabricate an absurd lifetime distance on their public stats', async () => {
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(
      doc(db, 'users', ALICE),
      { publicStats: { totalDistanceKm: 999999, totalRides: 1, badgeIds: [] } },
      { merge: true }
    )
  );
});

test('a rider CAN post a plausible first public-stats snapshot', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(
      doc(db, 'users', ALICE),
      { publicStats: { totalDistanceKm: 120, totalRides: 3, badgeIds: ['first_ride'] } },
      { merge: true }
    )
  );
});

test('public stats cannot go backwards or drop an already-earned badge', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'users', ALICE), {
      publicStats: { totalDistanceKm: 500, totalRides: 10, badgeIds: ['first_ride', 'km_100'] },
    });
  });
  const db = dbFor(ALICE);
  await assertFails(
    setDoc(
      doc(db, 'users', ALICE),
      { publicStats: { totalDistanceKm: 100, totalRides: 10, badgeIds: ['first_ride', 'km_100'] } },
      { merge: true }
    )
  );
  await assertFails(
    setDoc(
      doc(db, 'users', ALICE),
      { publicStats: { totalDistanceKm: 600, totalRides: 11, badgeIds: ['first_ride'] } },
      { merge: true }
    )
  );
});

// 2026-10-25: the profile shows longest ride and best streak, and up to 5
// pinned rides (kMaxPinnedRides in profile_rides.dart).
test('public stats accept a plausible longest ride and streak, not absurd ones', async () => {
  const db = dbFor(ALICE);
  const stats = (extra) => ({
    publicStats: { totalDistanceKm: 120, totalRides: 3, badgeIds: [], ...extra },
  });
  await assertSucceeds(
    setDoc(doc(db, 'users', ALICE), stats({ longestRideKm: 64.5, longestDayStreak: 4 }), { merge: true })
  );
  await assertFails(
    setDoc(doc(db, 'users', ALICE), stats({ longestRideKm: 99999 }), { merge: true })
  );
  await assertFails(
    setDoc(doc(db, 'users', ALICE), stats({ longestDayStreak: 'forever' }), { merge: true })
  );
});

test('a rider can pin up to 5 rides to their own profile, not 6, and not on someone else\'s', async () => {
  const db = dbFor(ALICE);
  await assertSucceeds(
    setDoc(doc(db, 'users', ALICE), { pinnedRideIds: ['r1', 'r2', 'r3', 'r4', 'r5'] }, { merge: true })
  );
  await assertFails(
    setDoc(doc(db, 'users', ALICE), { pinnedRideIds: ['r1', 'r2', 'r3', 'r4', 'r5', 'r6'] }, { merge: true })
  );
  await assertFails(
    setDoc(doc(db, 'users', ALICE), { pinnedRideIds: 'r1' }, { merge: true })
  );
  await assertFails(
    setDoc(doc(dbFor(MALLORY), 'users', ALICE), { pinnedRideIds: ['r1'] }, { merge: true })
  );
});

// docs/Issues.md §62.5: reports used to validate only reporterId, so a client
// could fabricate a report already marked 'actioned' against anyone.
test('a fabricated pre-actioned report is denied', async () => {
  const db = dbFor(MALLORY);
  await assertFails(
    setDoc(doc(db, 'reports', 'report-1'), {
      reporterId: MALLORY,
      reportedId: ALICE,
      contentType: 'chat',
      contentId: 'msg-1',
      reason: 'spam',
      status: 'actioned',
    })
  );
});

test('a well-formed pending report from the real reporter succeeds', async () => {
  const db = dbFor(MALLORY);
  await assertSucceeds(
    setDoc(doc(db, 'reports', 'report-2'), {
      reporterId: MALLORY,
      reportedId: ALICE,
      contentType: 'chat',
      contentId: 'msg-1',
      reason: 'spam',
      createdAt: serverTimestamp(),
      status: 'pending',
    })
  );
});



// ---------------------------------------------------------------------------
// S1-15 blocked riders and the code-join door; S1-3 the 10-friend group ride.
// ---------------------------------------------------------------------------

test('S1-15: a rider the creator blocked cannot join by code', async () => {
  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'users', ALICE, 'blocks', STRANGER), {
      blockedAt: Timestamp.now(),
    });
  });
  const db = dbFor(STRANGER);
  const ride = doc(db, 'groupRides', GROUP_RIDE_ID);
  const row = doc(db, 'groupRides', GROUP_RIDE_ID, 'members', STRANGER);
  const member = { userId: STRANGER, userName: 'S', userPhotoUrl: '', joinedAt: new Date(), status: 'joined' };
  await assertFails(updateDoc(ride, { memberIds: [ALICE, STRANGER] }));
  await assertFails(setDoc(row, member));

  await testEnv.withSecurityRulesDisabled(async (ctx) => {
    await deleteDoc(doc(ctx.firestore(), 'users', ALICE, 'blocks', STRANGER));
  });
  const batch = writeBatch(db);
  batch.update(ride, { memberIds: [ALICE, STRANGER] });
  batch.set(row, member);
  await assertSucceeds(batch.commit());
});

test('S1-3: a group ride with 10 invitees is created the way the app writes it', async () => {
  const db = dbFor(ALICE);
  const rideId = 'group-ride-ten';
  const ride = doc(db, 'groupRides', rideId);
  const row = (uid) => doc(db, 'groupRides', rideId, 'members', uid);
  const member = (uid, status) => ({ userId: uid, userName: 'R', userPhotoUrl: '', joinedAt: new Date(), status });

  // createGroupRide: the ride, the creator's row and the join code.
  const create = writeBatch(db);
  create.set(ride, {
    id: rideId, creatorId: ALICE, creatorName: 'Alice', name: 'Ten', startTime: new Date(),
    status: 'active', memberIds: [ALICE], invitedIds: [], createdAt: new Date(),
    maxParticipants: 20, joinCode: 'TEN123',
  });
  create.set(row(ALICE), member(ALICE, 'joined'));
  create.set(doc(db, 'groupRideJoinCodes', 'TEN123'), { groupRideId: rideId, createdAt: serverTimestamp() });
  await assertSucceeds(create.commit());

  // inviteUsers: batches of 8, so each stays under the rules' 20 lookups.
  const invitees = Array.from({ length: 10 }, (_, i) => `friend-${i}`);
  for (let i = 0; i < invitees.length; i += 8) {
    const chunk = invitees.slice(i, i + 8);
    const batch = writeBatch(db);
    for (const uid of chunk) {
      batch.set(doc(db, 'groupRides', rideId, 'invitations', uid), {
        userId: uid, status: 'pending', invitedAt: serverTimestamp(),
      });
      batch.set(row(uid), member(uid, 'pending'), { merge: true });
    }
    batch.update(ride, { invitedIds: arrayUnion(...chunk) });
    await assertSucceeds(batch.commit());
  }
});
