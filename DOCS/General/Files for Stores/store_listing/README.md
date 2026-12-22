# Store_listing Directory

Everything needed to fill in the Google Play Console listing for **Throttle IQ**
(`com.bft.throttleiq`).

## Privacy policy URL — required by Play

Play Console → App content → **Privacy policy**:

```
https://www.blankframe.tech/throttle-iq/privacy/
```

This URL is **mandatory** for this app, not optional: the app declares
`ACCESS_BACKGROUND_LOCATION`, which is a restricted permission, and Play blocks
the listing without a reachable, public privacy policy that specifically
explains the background-location use.

The page's source of truth is **`public/privacy.html`** at the repo root — it is
served by Firebase Hosting (`firebase.json` → `hosting.public: "public"`, project
`throttleiqfb`). Commit and push the change to `main`, then publish it with:

```bash
bash scripts/deploy_hosting.sh
```

The script refuses a dirty `public/` or `firebase.json`, or a HEAD that is not on
`origin/main`, so the live page always matches the repo.

Verify it loads publicly (no sign-in, no redirect chain) before pasting the URL
into Play Console — Play's reviewers fetch it anonymously.

`public/privacy-policy.html` is the old path, kept only as a redirect to
`/privacy.html` so any link already handed out still resolves. Do not paste the
old path into Play Console.

> There used to be a duplicate `store_listing/privacy-policy.html` here. It has
> been removed: it had drifted (different publisher name and contact address
> than the app actually uses) and having two policy files invited uploading the
> wrong one. Edit `public/privacy.html` only.

## Files

- `play_listing_v1/` — the production listing pack (2026-11-01): `en.md`, `bn.md`, content rating, `checklist.md`. Supersedes the two drafts below; `node scripts/check_listing_lengths.js` checks the limits.
- `store_listing.md` — app name, short/full description, category, tags.
- `store_listing_bn_addendum.md` — Bangla listing draft (Translations → Bengali); needs a native-speaker read before it goes live.
- `data_safety_and_permissions.md` — Data Safety form answers and the
  background-location declaration.
- `throttleiq_playstore_icon_512.png` — 512×512 store icon.
- `throttleiq_feature_graphic_1024x500.png` — 1024×500 feature graphic.

## Production launch

Next steps after production access (2026-12-19), GDPR and EU geo-blocking notes: `production_launch_steps.md`.
