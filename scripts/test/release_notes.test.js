'use strict';
const test = require('node:test');
const assert = require('node:assert');
const { PLAY_TAGS, appLanguages, build } = require('../release_notes.js');

test('every language the app ships has a Play tag', () => {
  assert.deepStrictEqual(appLanguages().filter((l) => !PLAY_TAGS[l]), []);
});

test('no draft: a TODO for each language, no failure', () => {
  const { problems, output } = build(['en', 'bn'], null);
  assert.deepStrictEqual(problems, []);
  assert.match(output, /<en-US>\nTODO/);
  assert.match(output, /<bn-BD>\nTODO/);
});

test('a draft must cover every language, within 500 characters', () => {
  const draft = `<en-US>\nHi\n</en-US>\n<ja-JP>\n${'あ'.repeat(501)}\n</ja-JP>`;
  assert.deepStrictEqual(build(['en', 'bn', 'ja'], draft).problems,
    ['bn-BD: no notes', 'ja-JP: 501 chars, limit 500']);
});

test('languages with no listing go in a second block; Spanish is copied to es-419', () => {
  const { output } = build(['en', 'es'], '<en-US>\nHi\n</en-US>\n<es-ES>\nHola\n</es-ES>', new Set(['es']));
  const [ready, waiting] = output.split('no store listing');
  assert.match(ready, /<en-US>\nHi/);
  assert.doesNotMatch(ready, /Hola/);
  assert.match(waiting, /<es-ES>\nHola\n<\/es-ES>\n<es-419>\nHola/);
});

test('paste text is only the language blocks; waiting languages are held back', () => {
  const draft = '<en-US>\nhi\n</en-US>\n<bn-BD>\nyo\n</bn-BD>';
  const { paste, held } = build(['en', 'bn'], draft, new Set(['bn']));
  assert.equal(paste, '<en-US>\nhi\n</en-US>');
  assert.equal(held, '<bn-BD>\nyo\n</bn-BD>');
});
