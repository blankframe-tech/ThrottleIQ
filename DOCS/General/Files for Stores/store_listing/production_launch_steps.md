# Production launch: next steps (written 2026-12-19)

The owner applies these by hand in Play Console. Tick each item off as it's done.

## Where things stand (2026-12-19)

- Google Play **granted production access**. Open testing is now available too.
- **In review:** a country change that adds 40 countries to production (Australia, Austria and 38 more). Open testing gets "rest of world" along with it, because the two tracks share country targeting. This change is only a setting: no users get anything from it yet.
- **Production: live** (updated 2026-12-24). The app is public on Google Play; the listing was updated on 2026-12-23. When this page was written on 2026-12-19, no release was live yet.

## Before going wider: GDPR and data deletion

Some of the 40 countries are in the EU (Austria, for example), which puts the app under GDPR. Cloud Functions were never deployed (the project is on Spark), so `onUserAccountDeleted` and `purgeOldGpsTracks` (12-month GPS purge) don't run. Account deletion is manual (`DOCS/For Devs and Contributors/guides/account_deletion_runbook.md`), and GPS tracks are kept forever.

- [ ] If going wide on purpose: move to Blaze and deploy functions soon, so deletion and track purging run automatically.
- [ ] If the 40 countries weren't intended: Production → Countries / regions → remove them (the open-testing change goes away with them).

## EU Geo-blocking Regulation (EU) 2018/302

An EU law since December 2018. A seller can't treat EU customers differently based on their nationality, where they live, or where their company is based:

1. No blocking or redirecting people from another EU country away from the store or app page.
2. Anyone in the EU who wants to buy on your terms gets the same price and conditions.
3. No refusing a type of card because it was issued in another EU country.

It doesn't force selling in every EU country. Copyrighted content is exempt from rule 2. It only covers business-to-consumer sales inside the EU. ThrottleIQ is free with no in-app purchases, so there's little for it to bite on.

- [ ] Safe move: if any EU country is listed, list **all** EU countries, with the same features and terms everywhere. Check the 40 countries for any that are missing.

(General summary, not legal advice.)

## Put a build into production

- [ ] **Fastest:** promote an existing tested build. Test and release → Testing → current track → **Promote release → Production**. Nothing new to upload, and the build keeps its versionCode.
- [ ] **Or, for changes since beta-v4.19.0:** run the `deploy` skill (builds the AAB with EN/BN release notes), then upload it by hand.

## Before you hit Send for review on production

- [ ] Store listing: screenshots, description, and no "beta" wording left over from testing (text in `play_listing_v1/en.md` and `bn.md`, screenshots in `play_listing_v2/`).
- [ ] Data safety form says account deletion is available. It is, even though it's done by hand today (`data_safety_and_permissions.md`).
- [ ] Use a **staged rollout** (start at 10–20%) so a bad build reaches fewer people.
- [ ] Review takes from a few hours to several days.

Not checked when this was written: which track or versionCode is the latest upload, and the Data safety form as currently submitted in Play Console.
