'use strict';
// Run with:  node --test test/play_store.test.js   (from scripts/)
const test = require('node:test');
const assert = require('node:assert/strict');
const { parseListing, client } = require('../play_store');

const page = (title) => 'Play language: es-ES and es-419. Same claims as `en.md`.\n' +
  `<!-- title -->\n${title}\n<!-- /title -->\n<!-- short -->\nb\n<!-- /short -->\n<!-- full -->\nc\n\nd\n<!-- /full -->\n`;

test('one page per Play language; text over the limit is refused', () => {
  assert.deepEqual(parseListing('es', page('a')).map((l) => [l.language, l.title, l.fullDescription]),
    [['es-ES', 'a', 'c\n\nd'], ['es-419', 'a', 'c\n\nd']]);
  assert.throws(() => parseListing('es', page('a'.repeat(31))), /title is over 30/);
});

test('a dropped connection is retried, a commit never is', async () => {
  let calls = 0;
  const fetchFn = async () => {
    if (++calls === 1) throw new Error('reset');
    return new Response('{"id":"e"}');
  };
  const call = client('t', { fetchFn, waitMs: 0 });
  assert.deepEqual(await call('POST', 'edits'), { id: 'e' });
  assert.equal(calls, 2);
  calls = 0;
  await assert.rejects(call('POST', 'edits/e:commit'), /may have gone through/);
  assert.equal(calls, 1);
});
