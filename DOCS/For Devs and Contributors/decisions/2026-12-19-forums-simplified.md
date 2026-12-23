# 2026-12-19: Forums simplified (feed first, fewer boards)

**Status:** in force. Owner decision, issue #298. The owner chose "hide in app, keep data" so each part can be re-added or deleted fully later.

## What changed in the app

- The Forums page opens on every rider's recent posts (the All Riders `collectionGroup('posts')` feed). No Pulse | Hubs switcher.
- A little way down (after 3 posts): compact **Your garage** chips, **Topic boards** chips and **Saved**.
- A floating **Post** button opens the new-post screen.
- New **Brands** board (`/forums/brands`): posts from the brand and model forums of the `kBrandPaddocks` brands, each tagged in its brand colour. It replaces the Brand paddocks section.
- New post: an **Others** type (stored as `general`, because `firestore.rules` only allows `troubleshoot` / `diyGuide` / `gearReview` / `general`), a searchable topic field, and keyword suggestion chips (`forum_topic_suggester.dart`). The "Share to groups" sheet is gone: topics are picked on the page.

## What was removed or hidden (app UI only)

- **Pulse**: the lens, its filter chips (All / My bikes / Help & fixes / DIY guides / Most voted), its empty state, and the source/feed providers (`forum_pulse.dart`, `pulseSourcesProvider`, `forumsPulseFeedProvider`, `pulseFeedNotifierProvider`). Saved posts moved to a chip.
- **Hubs**: `forums_hubs_view.dart` as a whole: the search shortcut (the Social AppBar search stays), the All Riders and Notice Board cards, the garage hero cards (now small chips), the Brand paddocks row with its stats (`brandPaddockStatsProvider`, `aggregateBrandPaddockStats`, `directoryForumStatsProvider`, `directoryForumIds`), the topic bento and Rider clubs (`customForumsProvider`).
- **ThrottleIQ Notice Board**: its Hubs card and the pinned notice above Pulse (`pinnedNoticeProvider`, `PinnedNoticeCard`).
- **Create a forum**: `create_forum_screen.dart` and the `/forums/create` route.
- **Topic boards** hidden in presentation: Two-Stroke Smoke (`Two-Strokes`), Engine Rebuild (`Engine Rebuild`) and Dirt & Trails (`Dirt Bikes`). They stay in the `TopicBoard` enum with their `topic` strings unchanged; only `kShownTopicBoards` is on screen.
- Tests for the removed parts: `forums_hubs_view_test.dart`, `forum_pulse_test.dart`, `brand_paddock_stats_test.dart`; `forums_pulse_view_test.dart` became `forums_feed_view_test.dart`.
- Onboarding: the Forums-only slide's pointers now describe the feed and the Post button (manifest v7). The slide screenshot `assets/images/tour_social.jpg` still shows the old layout and needs a recapture.

## Why

The owner found the forum too complex: two lenses, a notice board, clubs with chat ads, a brand row and a garage block pushed the posts out of view. Riders get the most from seeing posts first and posting in one tap.

## Last commit that still had it

`a82f54e893c3d1bd7b7d8fe28c7e37302fff59fa` (origin/main, 2026-12-19). Restore with

```
git checkout a82f54e8 -- \
  app/lib/features/forums/presentation/screens/forums_hubs_view.dart \
  app/lib/features/forums/presentation/screens/forums_pulse_view.dart \
  app/lib/features/forums/presentation/screens/create_forum_screen.dart \
  app/lib/features/forums/domain/forum_pulse.dart \
  app/test/features/forums/forums_hubs_view_test.dart \
  app/test/features/forums/forums_pulse_view_test.dart \
  app/test/features/forums/forum_pulse_test.dart \
  app/test/features/forums/brand_paddock_stats_test.dart
```

then re-add from that commit: the lens switcher in `forums_home_screen.dart` (and its `onOpenSearch` from `social_screen.dart`), the `/forums/create` route in `app_router.dart`, the Pulse/stats/clubs providers at the end of `forum_providers.dart`, `directoryForumIds` / `BrandPaddockStats` / `aggregateBrandPaddockStats` in `forum_directory.dart`, the `pulseFeedNotifierProvider` patches in `forum_post_detail_screen.dart`, and the share sheet in `new_forum_post_screen.dart`. To show a hidden board again, add it to `kShownTopicBoards`.

## Left in place on purpose (live data and backend)

Nothing on the backend changed or was deleted:

- Firestore data: every `forums/{id}` doc (notice board, rider clubs `c-*`, brand and model forums, all topic boards) and every `posts` / `replies` / `votes` doc under them, and `forum_follows`. All posts still show in the main feed; club and board threads still open from a post's origin chip or a deep link.
- `firestore.rules`: the forum blocks, including `forumWritable()` (admin-only notice board) and custom-forum creation and maintainer rules, with their tests in `scripts/test/rules/`.
- `firestore.indexes.json`: unchanged (the `alsoIn` and `posts` collection-group indexes are still used).
- `ForumRepository` methods with no caller now: `createCustomForum`, `getCustomForums`, `getLatestPost`. (`addMaintainer` / `removeMaintainer` are still used by the thread screen for existing clubs.)
- About 40 now-unused l10n keys: `forumPulse`, `forumHubs`, `pulse*` (except `pulseFilterSaved` and `pulseNoSaved`, reused), `noticeBoard*`, `pinnedNotice`, `brandPaddocks`, `openPaddock`, `paddockPosts`, `communityClubs`, `createRiderClub`, `noRiderMadeForums`, `clubMaintainerBadge`, `searchForumsHint`, `allRidersGroup`, `allRidersGroupSubtitle`, `startDiscussion`, `openGarage`, `browseModelBoard`, `garageHubEmpty`, `forumShareToGroupsTitle`, `forumShareAllRidersNote`, `forumShareYourGroups`, `forumShareCount`, the create-forum screen strings and the hidden boards' blurbs. Kept so a restore needs no translation work.

## Deleting fully later

Only if the owner decides these are gone for good, and after a Firestore export:

1. Rider clubs: delete `forums/c-*` docs with their `posts` (and each post's `replies` and `votes`) subcollections, and their `forum_follows`; then remove the custom-forum create and maintainer rules (and tests) and the repository methods above.
2. Notice board: delete `forums/throttleiq_notice_board` and its subcollections; then drop `forumWritable()`'s notice-board clause and `kNoticeBoardForumId`.
3. Hidden boards: delete `forums/two_strokes`, `forums/engine_rebuild`, `forums/dirt_bikes` (check the slugs with `generalForumSlug`) and their subcollections, then remove the enum values and their l10n keys.
4. Remove the unused l10n keys listed above from both ARBs and run `flutter gen-l10n`.
