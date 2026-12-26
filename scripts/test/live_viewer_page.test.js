'use strict';

/**
 * Runs public/live-viewer.js against a stub page: what the /r/ password link
 * shows when the rider's phone goes silent. No emulator needed.
 */

const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');

const JS = fs.readFileSync(path.join(__dirname, '..', '..', 'public', 'live-viewer.js'), 'utf8');

function openPage() {
  const elements = {};
  const element = () => {
    const classes = new Set();
    return {
      textContent: '', innerHTML: '', href: '', style: {}, dataset: {},
      classList: {
        add: (c) => classes.add(c),
        remove: (c) => classes.delete(c),
        contains: (c) => classes.has(c),
        toggle: (c, on) => (on ? classes.add(c) : classes.delete(c)),
      },
      addEventListener() {},
    };
  };
  const el = (id) => (elements[id] ||= element());
  const context = vm.createContext({
    navigator: { language: 'en' },
    window: { location: { pathname: '/', search: '', hostname: 'x' } },
    document: {
      documentElement: {}, getElementById: el, querySelector: element, querySelectorAll: () => [],
    },
    URLSearchParams, console, setInterval: () => 0, clearInterval() {},
  });
  vm.runInContext(JS, context);
  const listeners = {};
  context.stubDb = {
    collection: (c) => ({
      doc: (id) => ({
        onSnapshot: (next, error) => { listeners[c] = { id, next, error }; return () => {}; },
      }),
    }),
  };
  vm.runInContext("db = stubDb; watchHandleLink('k');", context);
  return { el, listeners };
}

const ts = (ms) => ({ toDate: () => new Date(ms) });
const snap = (data) => ({ exists: true, data: () => data });
const HOUR = 3600 * 1000;
const POINTER = { active: true, token: 't', lastLat: 1.5, lastLng: 2.5, lastSeenAt: ts(Date.now() - 48 * HOUR) };

function openLink(session, pointer = POINTER) {
  const page = openPage();
  page.listeners.handleLinks.next(snap(pointer));
  assert.equal(page.listeners.liveSessions.id, 't');
  if (session) page.listeners.liveSessions.next(snap(session));
  return page;
}

test('a phone silent mid-ride: the page shows where it was last seen, not "Not riding"', () => {
  const at = Date.now() - HOUR;
  const { el } = openLink({
    active: true, status: 'riding', lastLat: 23.81, lastLng: 90.41, updatedAt: ts(at),
    expiresAt: ts(at + 24 * HOUR),
  });
  assert.ok(!el('idle').classList.contains('hidden'));
  assert.ok(el('viewer').classList.contains('hidden'));
  assert.equal(el('idleTitle').textContent, `Last seen ${new Date(at).toLocaleString()}`);
  assert.match(el('idleSubtitle').textContent, /23\.81000, 90\.41000/);
  assert.doesNotMatch(el('idleSubtitle').textContent, /last ride ended/);
  assert.match(el('lastSeenLink').href, /query=23\.81,90\.41$/);
});

test('silent before its first fix, or no longer readable: the last ride\'s end stays', () => {
  const at = Date.now() - HOUR;
  const noFix = openLink({ active: true, status: 'riding', updatedAt: ts(at), expiresAt: ts(at + 24 * HOUR) });
  assert.match(noFix.el('idleSubtitle').textContent, /1\.50000, 2\.50000, when their last ride ended/);

  const expired = openLink(null);
  expired.listeners.liveSessions.error({ code: 'permission-denied' });
  assert.match(expired.el('idleSubtitle').textContent, /1\.50000, 2\.50000, when their last ride ended/);
});

test('no position anywhere: "Not riding right now"', () => {
  const { el, listeners } = openLink(null, { active: true, token: 't' });
  listeners.liveSessions.error({ code: 'permission-denied' });
  assert.equal(el('idleTitle').textContent, 'Not riding right now');
  assert.ok(el('lastSeenLink').classList.contains('hidden'));
});
