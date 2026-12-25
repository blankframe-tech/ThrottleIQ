'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const { nameSearchKeys, needsBackfill } = require('../oneoff/backfill_name_search.js');
const cases = require('./fixtures/name_search.json');

test('same keys as the app (rider_names_test.dart reads the same fixture)', () => {
  for (const c of cases) assert.deepEqual(nameSearchKeys(c.displayName, c.nickname), c.keys);
});

test('only missing or outdated profiles are written', () => {
  const keys = nameSearchKeys('Abrar Shifa', null);
  assert.equal(needsBackfill({ displayName: 'Abrar Shifa' }), true);
  assert.equal(needsBackfill({ displayName: 'Abrar Shifa', nameSearch: keys }), false);
  assert.equal(needsBackfill({ displayName: 'Rahim', nameSearch: keys }), true);
});
