'use strict';

/**
 * The live viewer's languages and speed unit. Runs the real page script
 * against a stub document; no emulator needed.
 *
 * Run with:  node --test test/live_viewer_i18n.test.js   (from scripts/)
 */

const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');

const ROOT = path.join(__dirname, '..', '..');
const read = (rel) => fs.readFileSync(path.join(ROOT, rel), 'utf8');
const i18n = require(path.join(ROOT, 'public', 'live-viewer-i18n.js'));
const { LANGUAGES, STRINGS } = i18n;

test('has every app language', () => {
  const app = fs.readdirSync(path.join(ROOT, 'app', 'lib', 'l10n'))
    .map((f) => (f.match(/^app_(\w+)\.arb$/) || [])[1])
    .filter((l) => l && l !== 'en');
  assert.deepEqual([...LANGUAGES].sort(), app.sort());
});

test('every text is translated, keeps its placeholders and holds no markup', () => {
  for (const [en, byLang] of Object.entries(STRINGS)) {
    assert.deepEqual(Object.keys(byLang), LANGUAGES, en);
    for (const [lang, text] of Object.entries(byLang)) {
      assert.ok(text.trim(), `${lang}: ${en}`);
      assert.doesNotMatch(text, /[<>&"`]/, `${lang}: ${en}`);
      assert.deepEqual(text.match(/\{\w+\}/g), en.match(/\{\w+\}/g), `${lang}: ${en}`);
      if (lang !== 'bn') assert.doesNotMatch(text, /[^\P{Nd}0-9]/u, `${lang}: ${en}`);
    }
  }
});

test('every text the page shows is in the table, and nothing else is', () => {
  const js = read('public/live-viewer.js') + read('public/ride.js');
  const used = new Set(['RIDING', 'PAUSED', 'CRASH', 'COMPLETED',
    'Live · 1s', 'Updates every 15s', 'Waiting for signal']);
  for (const [, , text] of js.matchAll(/\btr\(\s*(['"])(.*?)\1[,)]/g)) used.add(text);
  for (const [, text] of (read('public/live-viewer.html') + read('public/ride.html')).matchAll(/ data-tr>([^<]+)</g)) used.add(text.trim());
  assert.deepEqual([...used].sort(), Object.keys(STRINGS).sort());
});

test('pickLanguage and usesMph', () => {
  assert.equal(i18n.pickLanguage('bn-BD'), 'bn');
  assert.equal(i18n.pickLanguage('pt'), 'pt');
  assert.equal(i18n.pickLanguage('fil-PH'), 'en');
  assert.equal(i18n.pickLanguage(undefined), 'en');
  for (const [tag, zone] of [['en-US', 'America/Chicago'], ['en-US', 'Pacific/Honolulu'], ['en-gb', 'Europe/London']]) assert.equal(i18n.usesMph(tag, zone), true, tag);
  for (const zone of ['Asia/Dhaka', 'Europe/Berlin', undefined]) assert.equal(i18n.usesMph('en-US', zone), false, zone);
  for (const tag of ['en', 'en-IN', 'es-US', 'bn-BD', undefined]) assert.equal(i18n.usesMph(tag, 'America/Chicago'), false, tag);
});

// The page opened with no link in its address, which ends in showError().
function openPage(language, { withI18n = true, timeZone = 'Asia/Dhaka' } = {}) {
  const elements = {};
  const element = (textContent = '') => ({
    textContent, style: {}, classList: { add() {}, remove() {}, toggle() {} }, addEventListener() {},
  });
  const label = element('\n  Speed ');
  const window = { location: { search: '', pathname: '/live-viewer.html' } };
  if (withI18n) window.LiveViewerI18n = i18n;
  const page = vm.createContext({
    window,
    navigator: { language },
    Intl: { DateTimeFormat: () => ({ resolvedOptions: () => ({ timeZone }) }) },
    URLSearchParams,
    console,
    document: {
      documentElement: { lang: 'en' },
      getElementById: (id) => (elements[id] ??= element()),
      querySelectorAll: () => [label],
    },
  });
  vm.runInContext(read('public/live-viewer.js'), page);
  return { page, elements, label, html: page.document.documentElement };
}

const BAD_LINK = 'Invalid or missing share link. Please check the link and try again.';

test('the page speaks the browser language; Urdu runs right to left', () => {
  const ur = openPage('ur-PK');
  assert.equal(ur.html.lang, 'ur');
  assert.equal(ur.html.dir, 'rtl');
  assert.equal(ur.label.textContent, STRINGS.Speed.ur);
  assert.equal(ur.elements.error.textContent, STRINGS[BAD_LINK].ur);
  assert.ok(ur.elements.installCtaError.innerHTML.includes(STRINGS['▶ Get it on Google Play'].ur));

  const de = openPage('de-AT');
  assert.equal(de.html.lang, 'de');
  assert.equal(de.html.dir, undefined);
});

test('English when the language is unknown or the words did not load', () => {
  assert.equal(openPage('fil-PH').elements.error.textContent, BAD_LINK);
  assert.equal(openPage('bn-BD', { withI18n: false }).elements.error.textContent, BAD_LINK);
});

test('speed is in mph for en-US and en-GB at home, km/h elsewhere', () => {
  const show = (language, timeZone) => {
    const { page, elements } = openPage(language, { timeZone });
    page.updateUI({ speedMs: 10, status: 'riding' }, null, null);
    return [elements.speed.textContent, elements.speedUnit?.textContent];
  };
  assert.deepEqual(show('en-US', 'America/New_York'), ['22.4', 'mph']);
  assert.deepEqual(show('en-GB', 'Europe/London'), ['22.4', 'mph']);
  assert.deepEqual(show('en-US', 'Asia/Dhaka'), ['36.0', undefined]);
  // The unit in the HTML, km/h, is left alone.
  assert.deepEqual(show('bn-BD'), ['36.0', undefined]);
  assert.deepEqual(show('en-IN'), ['36.0', undefined]);
});

test('ages and dates use Western digits, except in Bangla', () => {
  const seen = (language) => {
    const { page, elements } = openPage(language);
    page.showIdle({
      lastLat: 1.5, lastLng: -2.5, lastSeenAt: { toDate: () => new Date(2026, 11, 26, 9, 30) },
    });
    return elements;
  };
  for (const language of ['ne-NP', 'ur-PK', 'hi-IN']) {
    assert.doesNotMatch(seen(language).idleTitle.textContent, /[^\P{Nd}0-9]/u, language);
  }
  assert.match(seen('bn-BD').idleTitle.textContent, /২০২৬/);
  assert.ok(seen('es-ES').idleSubtitle.textContent.includes('1.50000, -2.50000'));
});
