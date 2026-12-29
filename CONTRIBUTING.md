# Contributing to ThrottleIQ

Thanks for helping. ThrottleIQ is a motorcycle ride tracker built in
Bangladesh, in English, বাংলা and 16 more languages. Real riders test it every week, so
small, careful fixes help a lot.

## Before you start

- **License.** ThrottleIQ is under the [Business Source License 1.1](LICENSE).
  You can fork, change, run and share the code. You can't use it to ship a
  competing ride, motorcycle or car app, and each version becomes Apache 2.0
  two years after it is published. The name and logo are covered by
  [TRADEMARKS.md](TRADEMARKS.md).
- **CLA.** Before we can merge your first pull request, you sign the
  [Contributor License Agreement](CLA.md). A bot comments on the PR with
  the sentence to post. It takes a minute and covers all your later PRs.
  You keep the copyright in your work.
- **Code of conduct.** Be kind: [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
- **Security bugs** go by email, never in a public issue: see [SECURITY.md](SECURITY.md).

## What to work on

- Issues labelled [`good first issue`](https://github.com/blankframe-tech/ThrottleIQ/labels/good%20first%20issue)
  are small and self-contained.
- [`help wanted`](https://github.com/blankframe-tech/ThrottleIQ/labels/help%20wanted)
  issues are bigger.
- **Speak another language?** Checking machine-drafted text is one of the most
  useful things you can do, and it needs no coding. See
  [Add or fix a language](#add-or-fix-a-language).
- Got an idea or a question? Start a [Discussion](https://github.com/blankframe-tech/ThrottleIQ/discussions)
  before you write a big change, so we can agree on the approach first.

Comment on an issue to claim it, so two people don't build the same thing.

### Working with a coding agent

Claude Code, Codex and other coding agents are welcome. Start with issues labelled
[`agent-friendly`](https://github.com/blankframe-tech/ThrottleIQ/labels/agent-friendly)
and point your agent at [AGENTS.md](AGENTS.md). You are the author: read the diff,
say which agent you used, and don't claim a check you didn't do.

Some problems need a person on a bike:
[`needs real riders`](https://github.com/blankframe-tech/ThrottleIQ/labels/needs%20real%20riders).

## Set up

You need Flutter 3.44.9 (the version CI uses), and for the full gate
also Node 22 and Java 21.

```bash
git clone https://github.com/<you>/ThrottleIQ.git
cd ThrottleIQ/app
flutter pub get
flutter test
```

The tests need no Firebase account. To run the app on a phone, create
your **own** Firebase project and Cloudinary account and follow
[SETUP.md](DOCS/For%20Devs%20and%20Contributors/guides/SETUP.md). Don't
point a dev build at the production project, and don't commit your
Firebase or Cloudinary config.

Useful reading: [architecture overview](DOCS/For%20Devs%20and%20Contributors/architecture/arch.md)
and [CODING_STANDARDS.md](CODING_STANDARDS.md).

## Making a change

1. Branch from `main` in your fork.
2. Keep the change focused: one fix or feature per pull request.
3. Add or update tests for any new logic.
4. Every user-facing string goes in `app/lib/l10n/app_en.arb`
   **and** in every other `app_*.arb` there. If you can't write one, copy the English and say
   so in the PR; we'll translate it.
5. Run the quality gate from the repo root:

   ```bash
   scripts/check.sh
   ```

   It runs formatting, analysis, the app tests, the Firestore rules tests
   and the Cloud Functions build. If you only touched the app, `cd app &&
   flutter analyze && flutter test` is enough locally; CI runs everything.
6. Open a pull request against `main` and fill in the template. Include
   screenshots for anything visible.

## Add or fix a language

**To fix a language the app already has,** comment on its
[`translation` issue](https://github.com/blankframe-tech/ThrottleIQ/labels/translation)
with "English → your text". No coding needed. Or edit `app/lib/l10n/app_<code>.arb`
in a pull request.

**To ask for a new language,** comment on the "Add ThrottleIQ in your language"
issue. If you ride and can check the text, say so: we can draft it for you to correct.

**To add one yourself** (`xx` is the [ISO 639-1 code](https://en.wikipedia.org/wiki/List_of_ISO_639_language_codes)):

1. Create `app/lib/l10n/app_xx.arb` with `"@@locale": "xx"` and every key from
   `app_en.arb`. Leave out the `@key` entries; they are notes that say where each
   text is shown.
2. Translate the way riders talk, not word for word. Keep `{placeholders}`, digits
   as 0-9 and the ৳ sign. Never drop a "not": the app does not detect crashes or
   contact anyone, and the text must say so.
3. Copy `app/android/app/src/main/res/values/strings.xml` to `values-xx/` and
   translate it (home-screen widgets).
4. Add one line to `AppLocale` in `app/lib/core/i18n/locale_provider.dart`: the
   code, the language's own name and its voice tag.
5. Add the ambulance number riders should call to `emergencyNumberFor` in
   `app/lib/features/simple/presentation/widgets/simple_home_help_sheet.dart`, with
   a link to an official source in the PR.
6. Add its Google Play tag to `PLAY_TAGS` in `scripts/release_notes.js`.
7. Run `cd app && flutter gen-l10n && flutter test`. The tests say what is missing,
   including the word for "not" and the emergency number they should expect.

Say in the PR whether you speak the language natively, and add a screenshot or two.

## Review

A maintainer reviews pull requests, usually within a week. CI must be
green and the CLA signed before merge. We may ask for changes, or
decline a change that doesn't fit the product; that is about the
change, not about you.
