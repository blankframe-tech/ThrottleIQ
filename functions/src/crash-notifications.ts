import { onDocumentCreated } from 'firebase-functions/v2/firestore';
import { onSchedule } from 'firebase-functions/v2/scheduler';
import { initializeApp } from 'firebase-admin/app';
import { getFirestore } from 'firebase-admin/firestore';
import * as logger from 'firebase-functions/logger';
import { handleCrashNotification, runEscalationSweep } from './crash-core';

initializeApp();

const db = getFirestore();

const MAX_RETRY_AGE_MS = 60 * 60 * 1000;

/**
 * Triggered when a crash notification is created
 * Sends SMS/email to emergency contacts
 * Escalates if no ACK in 15 minutes
 *
 * The body, including the idempotency claim (issues §101.S5), is
 * `handleCrashNotification` in crash-core.ts.
 */
export const onCrashNotification = onDocumentCreated(
  // retry: a failed send throws, and nothing else picks the alert up again.
  { document: 'crashNotifications/{notificationId}', retry: true },
  async (event) => {
    const snap = event.data;
    if (!snap) return;
    // Retries go on for a day; stop once an alert is too old to act on.
    if (Date.now() - Date.parse(event.time) > MAX_RETRY_AGE_MS) {
      logger.error(`onCrashNotification: gave up on ${snap.ref.id}, event too old`);
      return;
    }
    await handleCrashNotification(db, snap.ref);
  }
);

/**
 * Escalation check: sends follow-up if no ACK after 15 min
 * Triggered by Pub/Sub scheduler
 *
 * Throws when any escalation (or the query) fails, so the scheduler records
 * a failed run; see `runEscalationSweep` in crash-core.ts.
 */
export const escalateCrashAlert = onSchedule(
  'every 15 minutes',
  async () => {
    await runEscalationSweep(db);
  }
);
