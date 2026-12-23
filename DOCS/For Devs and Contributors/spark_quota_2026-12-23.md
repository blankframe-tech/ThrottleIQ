# Spark quota before promotion, 2026-12-23

Firebase Spark gives the **whole app** 50,000 reads, 20,000 writes and 20,000 deletes a day, and 1 GB of Firestore storage in total. The daily counters reset at midnight Pacific (14:00 in Dhaka in winter).

**Every number below is an estimate from the code** plus the place counts in [`load_test/load-test-2026-10-15.md`](load_test/load-test-2026-10-15.md). Nothing was measured, neither on the emulator nor on production. Replace them with console numbers after the first week.

## Ceilings

| Limit reached by | Before today's fixes | Now | Now, with road speed samples switched on |
|---|---|---|---|
| Daily active riders, reads (app alive about 2 h) | about 105 | about 160 | about 160 |
| Daily active riders, reads (process alive all day, auto tracking) | about 28 | about 95 | about 95 |
| Daily active riders, writes | about 115 | about 1,500 | about 115 |
| New installs a day, reads, with no other users | about 65 | about 70 | about 70 |
| New installs a day, writes | about 200 | about 900 | about 200 |

Daily riders and installs share the same quota: roughly `310 x daily riders + 690 x new installs <= 50,000` reads. For example, 100 daily riders and 25 new installs a day.

**Reads now run out first**, at about 160 daily riders. Road speed samples are **off**: the app publishes and reads the pool only while `config/app.roadSpeedSamples` is `true`. To switch them back on, add the boolean field `roadSpeedSamples` = `true` to `config/app` in the Firebase console (no release needed; only builds that have this switch obey it, older ones keep publishing).

**Storage runs out too, and it never resets.** An hour of riding stores about 150 KB (GPS track), plus about 350 KB of road speed samples and their indexes when they are on. 1 GB is about 6,500 ride-hours in total (2,000 with samples on): 50 riders riding an hour a day fill it in about 130 days (40 with samples on).

## A new install's first day

Assumes Dhaka, sign-up, one bike, one 10 km ride, the app open about 1 h, two looks at the feed, one at forums and People, following nobody.

| Reads | Before | After | Where (`app/lib/`) |
|---|---|---|---|
| First places load: every place in the cells around the rider | 520 | 520 | `features/poi_directory/data/ride_places_cache.dart:232`, `.../repositories/place_repository.dart:172` |
| Sync pulls, 5 queries a pass | 60 | 15 | `core/cloud/sync_manager.dart:351` |
| Feed, 2 views | 60 | 40 | `features/social/presentation/providers/ride_feed_provider.dart:19` (10 per source) |
| People tab suggestions | 40 | 40 | `features/social/presentation/providers/follow_providers.dart` |
| Forums, 1 view (25 posts, cross-posts, votes) | 30 | 30 | `features/forums/data/repositories/forum_repository.dart:625` |
| Sign-up, profile, `config/app`, blocks, notifications, quota probe | 20 | 20 | `core/services/app_update_gate.dart`, `sync_manager.dart:290` |
| Place page, ride summary, ride upload, badges | 20 | 18 | |
| **Total** | **about 750** | **about 680** | |

Writes: about 20 (sign-up and bike about 8, ride, track chunks, public stats and badges about 10); road speed samples, when on, add about 80. One "Scan OpenStreetMap" tap adds up to 100 more.

## A daily active rider

Assumes two 10 km rides, three app opens, two feed views following 10 riders, one forums view.

| Reads | Before | After | Where (`app/lib/`) |
|---|---|---|---|
| Feed, 2 views | 170 | 100 | `ride_feed_provider.dart:19`, `.../repositories/ride_share_repository.dart`; more if the rider scrolls to the end, which loads the next page |
| Sync pulls, app alive 2 h | 120 | 30 | `sync_manager.dart:351` (all day: 1,440, now about 260) |
| Each app open: config, profile, blocks, follow list, notifications, probe | 75 | 75 | a full inbox cost 50 per open, now 20: `notification_repository.dart:115` |
| Places: changes since last pull, plus the 14-day re-read spread over 14 days | 45 | 45 | `ride_places_cache.dart:232` |
| Forums, 1 view | 30 | 30 | `forum_repository.dart:709` |
| Badge check on the Stats tab | 25 | 0 | `features/stats/data/badge_stats_counter.dart:174` |
| Road speed check (off) and ride upload | 7 | 3 | `fetchRoadSpeedSamples`, `uploadRides` in `core/cloud/cloud_repository.dart` |
| **Total** | **about 470** | **about 290** | |

Writes: about 10; road speed samples, when on, add about 160 (`publishSegmentBaselines` in `features/ride/presentation/providers/helpers/ride_persistence_coordinator.dart`).

## Costs that depend on what riders do

| Activity | Cost |
|---|---|
| Live share | 240 writes an hour at riding speed (every 15 s), 180 below about 36 km/h or stopped (every 20 s; `live_session_coordinator.dart`), and as many reads per open viewer. About 85 to 110 rider-hours spend the day's writes (was 55 to 110). |
| Group ride, 10 riders, 1 h | about 2,000 writes and 4,000 reads, counting rules lookups. |
| OpenStreetMap import | up to 100 writes a tap. Every other rider then reads each new place once: the delta query is not limited to their area (`place_repository.dart:197`). |
| Place page | 1 read plus 1 per review, newest 50 at most (`review_repository.dart:226`). |
| Forum search | up to 200 reads, kept 10 minutes (`forum_repository.dart:351`). |

## Fixed today (no rules or index deploy)

1. Sync downloads run at most every 30 min (5 min after returning to the app, and on every app start). Uploads still run every 5 min. While the app is on screen, bikes are also pulled on every pass (1 read when nothing changed, about 12 an hour; counted in the ceilings, not the two tables), so one phone can't overwrite another's distance. A failed pull, or one answered from the offline cache, is retried on the next pass. Trade-off: an edit made on a second phone can take up to 30 min to appear.
2. Places: after a long absence, the change query goes back 15 days at most, not to the last visit.
3. Places: a rider's own review now updates the cached rating at once, from the review transaction, with no extra read.
4. Badges: once all are counted, the ids are kept on the phone instead of being re-read after each app start and ride.
5. Road speed samples are kept for the app session. The old cache was lost with each new repository, so every reopened ride summary read them again.
6. Notifications listener: newest 20, was 50. Older ones are no longer listed.
7. Reviews on a place page: newest 50, was all.
8. Road speed samples are off unless `config/app.roadSpeedSamples` is `true`: nothing is published and the pool is not read, so the ride summary shows no "faster than usual on this stretch" card. A missing field, or a phone that only has the cached `config/app` (offline), counts as off.
9. Feed page: 10 rides per source, was 20. A rider's profile still lists 20.
10. Live share: a moving rider is written every 15 s, was 10 s; a slow or stopped one every 20 s as before. The viewer warns after 30 s, and its badge now says "Updates every 15s" (needs a Hosting deploy).

Items 8 to 10, like the other app changes, reach a rider only with the next app release.

## Not fixed, biggest saving first

These are in files outside this task or need a deploy or a new feature.

1. **First places load** (about 500 reads, most of an install's cost). A places snapshot served as a static file would remove it. New feature.
2. **Forums**: skip the group doc read for the All Riders feed (`forum_repository.dart:625`), and fetch post votes with one query, as rides do, not one `get()` per post (`:784`).
3. **Places change query** limited to the rider's area. Needs a composite index.
4. **Live share**: writing every 20 s at any speed would save up to a quarter, but leaves only 1.5x margin under the viewer's 30 s warning.

## Realtime Database and Hosting

- **Realtime Database: not used.** `database.rules.json` denies everything and builds have no `RTDB_URL`. If enabled, Spark allows 100 simultaneous connections, 1 GB stored and 10 GB downloaded a month.
- **Hosting: not a constraint.** Spark allows 10 GB stored and 360 MB transferred a day; `public/` is about 190 KB. The live viewer's Firestore reads count against the 50,000 above.
- Photos go to Cloudinary, which has its own free plan. Not checked here.

## What the owner should watch

Firebase console, every day during a promotion:

| Where | Act when |
|---|---|
| Firestore > Usage > Reads | above 25,000 a day |
| Firestore > Usage > Writes | above 10,000 a day |
| Firestore > Usage > Storage | above 500 MB (cumulative) |
| Authentication > Users | new sign-ups above 30 a day: check the two rows above |
| Hosting > Usage | above 180 MB a day |

- The quota alert policy in `scripts/monitoring/firestore-quota-alert.yaml` was tested on a lab project. Check that it also exists on `throttleiqfb` (80% of reads and writes).
- When reads or writes run out, sync pauses and uploads, comments, votes and joins fail until the reset. Ride data stays on the phone ([`load_test/quota-rehearsal-2026-10-21.md`](load_test/quota-rehearsal-2026-10-21.md)).
- The way past these limits is the Blaze plan with a budget alert ([`backend_firebase_ornot.md`](backend_firebase_ornot.md)). Decide before a promotion, not during it.
