#!/usr/bin/env node
'use strict';
// Prints the Play release-notes block for every language the app ships.
// Usage: node scripts/release_notes.js <versionCode> [--paste | --held]
// --paste: only the blocks to paste into Play. --held: only the blocks of the
// languages with no store listing yet (empty when there are none).
// Text comes from play_listing_v1/release_notes_build<versionCode>.md, one
// <tag>...</tag> per language. Without that file every language is a TODO.
// With it, a missing language or one over Play's 500 characters fails.
// Languages whose store listing isn't on Play yet get their own block.

const fs = require('node:fs');
const path = require('node:path');

const ROOT = path.join(__dirname, '..');
const PACK = path.join(ROOT, 'DOCS', 'General', 'Files for Stores',
  'store_listing', 'play_listing_v1');
const LIMIT = 500;

// App language -> Play language tags. The first tag holds the text; the
// others get a copy.
const PLAY_TAGS = {
  en: ['en-US'], bn: ['bn-BD'], es: ['es-ES', 'es-419'], hi: ['hi-IN'],
  id: ['id'], ja: ['ja-JP'], de: ['de-DE'], fr: ['fr-FR'], it: ['it-IT'],
  ne: ['ne-NP'], nl: ['nl-NL'], pt: ['pt-BR'], sv: ['sv-SE'], ta: ['ta-IN'],
  te: ['te-IN'], th: ['th'], ur: ['ur'], vi: ['vi'],
};

function appLanguages() {
  const found = fs.readdirSync(path.join(ROOT, 'app', 'lib', 'l10n'))
    .map((f) => /^app_(\w+)\.arb$/.exec(f)?.[1]).filter(Boolean);
  const first = ['en', 'bn'];
  return [...first, ...found.filter((l) => !first.includes(l)).sort()];
}

/** draft: the notes file's text, or null. waiting: languages not on Play yet. */
function build(languages, draft, waiting = new Set()) {
  const problems = [];
  const blocks = { ready: [], waiting: [] };
  for (const lang of languages) {
    const tags = PLAY_TAGS[lang];
    if (!tags) { problems.push(`${lang}: add its Play tag to PLAY_TAGS in scripts/release_notes.js`); continue; }
    const m = draft?.match(new RegExp(`<${tags[0]}>\\n([\\s\\S]*?)\\n</${tags[0]}>`));
    const text = m?.[1].trim();
    if (draft !== null && !text) problems.push(`${tags[0]}: no notes`);
    if (text && /\bTODO\b/.test(text)) problems.push(`${tags[0]}: still a TODO`);
    if (text && [...text].length > LIMIT) problems.push(`${tags[0]}: ${[...text].length} chars, limit ${LIMIT}`);
    for (const tag of tags) {
      blocks[waiting.has(lang) ? 'waiting' : 'ready']
        .push(`<${tag}>\n${text || 'TODO: write the notes in this language'}\n</${tag}>`);
    }
  }
  const fence = (b) => '```\n' + b.join('\n') + '\n```';
  let output = fence(blocks.ready);
  if (blocks.waiting.length) {
    output += '\n\nThese languages have no store listing on Play yet. Add them once their listing is there:\n\n'
      + fence(blocks.waiting);
  }
  const paste = blocks.ready.join('\n');
  const held = blocks.waiting.join('\n');
  return { problems, output, paste, held };
}

function main(code, flag) {
  if (!/^\d+$/.test(code ?? '')) { console.error('Usage: release_notes.js <versionCode>'); return 2; }
  const read = (f) => (fs.existsSync(f) ? fs.readFileSync(f, 'utf8') : null);
  const languages = appLanguages();
  const waiting = new Set(languages.filter((l) =>
    /Not on Play yet/.test(read(path.join(PACK, `${l}.md`)) ?? 'Not on Play yet')));
  const { problems, output, paste, held } = build(languages, read(path.join(PACK, `release_notes_build${code}.md`)), waiting);
  if (problems.length) { problems.forEach((p) => console.error(`FAIL ${p}`)); return 1; }
  const text = { '--paste': paste, '--held': held }[flag] ?? output;
  if (text) console.log(text);
  return 0;
}

module.exports = { PLAY_TAGS, appLanguages, build };
if (require.main === module) process.exitCode = main(process.argv[2], process.argv[3]);
