# ThrottleIQ post-launch growth plan (Wed 23 Dec 2026 to Tue 16 Mar 2027)

Zero money except a few prints. Solo founder. Week 1: about 10 hours. After that: 5 hours a week.
All install numbers are **guesses from stated assumptions**, not data. Replace them with your own numbers from week 2.

## 0. Stop: fix these before any post (checked live 2026-12-23)

**Status, 23 Dec evening:** rows 0a, 0b, 2, 3, 4, 5 and 7 are done. Row 1 is submitted (English only) and waits for Play review. Row 6 (places) is still your call. Don't post until the new listing text shows on the store page. Routes was removed from the app: don't use `8_saved-routes`, `08_routes`, `13_share_ride` or `a5_flyer_back`. Working kit: `~/Everything/dev/housekeeping/critiques/2026-12-22/launch/index.html`.

| # | What is wrong now | Fix | Time |
|---|---|---|---|
| 0a | **Deploy the stricter Firestore rules that ship with build +50** (build +49 works with them). | `firebase deploy --only firestore:rules --project throttleiqfb`, then open the app signed in: Settings → Sync issues should be empty. | 10 min |
| 0b | **Ship build +50** with the 23 Dec fixes: report and block for user content, privacy-policy link in the app, account deletion that removes cloud data, the growth loops in section 6 and the free-tier savings. | Commit, build, install on your own phone, then upload to Play (release notes: `DOCS/General/Files for Stores/store_listing/play_listing_v1/release_notes_build50.md`). | 1 to 2 h + Play review |
| 1 | **Update the Play listing** so it describes the app as shipped. | Play Console → Main store listing. Paste title, short and full text from `DOCS/General/Files for Stores/store_listing/play_listing_v1/en.md` and `bn.md` (read the Bangla yourself first). **Not `store_listing.md`: it is stale** (fatigue alerts, auto recording). In the places line delete "added and rated by riders" / "রাইডারদের যোগ করা ও রেটিং দেওয়া" (most places are imported). Check screenshots and feature graphic for crash or leaderboard claims. | 30 min |
| 2 | **Every `?c=` link is a dead end.** The live `blankframe.tech/throttle-iq/install/` says "isn't public on Google Play yet" and has no Play button. | The fixed page (Play button, per-channel counting) is written, uncommitted, in `systems/landing-page` under `throttle-iq/`. The local checkout is behind the live site, so apply `~/Everything/dev/housekeeping/critiques/2026-12-22/landing-page-throttle-iq.patch` on a fresh branch from `main` and push. | 45 min |
| 3 | `throttleiqfb.web.app/install` (badge and ride-code shares) is still a closed-beta form. | Fixed in `public/install/index.html`, not deployed. Read `git diff public/`, then `firebase deploy --only hosting`. | 20 min |
| 4 | Live viewer says "Currently in closed beta". | Fixed in `public/live-viewer.js`; same deploy as 3. | 0 |
| 5 | The live blankframe `/throttle-iq/` page says "Join the beta", "Android beta" and "1,200+ places". | Fixed in the same uncommitted `throttle-iq/` edits; ships with fix 2. | 0 |
| 6 | 717 places copied from Google Maps are in production (open decision in `decision.md`). | Delete them (option B) before you ever promote Places. Until then, no post or poster mentions Places. | your call |
| 7 | **Fake riders in the live app.** 30 seeded QA accounts with rides and forum posts were live on 27 Aug (`scripts/README.md`; not rechecked). New users would see them. | Follow the `cleanup_qa_test_riders.js` steps in that README (dry run first) before post 1. | 20 min |

Your ride GPX/CSV files in `DOCS/Handoffs for Non Coding Agents/thisweek/` are now ignored by git, so they cannot reach the public repo by accident. GoatCounter counting of `?c=` codes and Play taps (`play-<code>`) is built into the new install page.

**Gate:** post nothing until the new listing text is visible on the store page and your own test of `?c=selftest` shows up in GoatCounter.

## 1. North star, funnel, measurement

**North star: weekly riding riders (WRR)** = users with at least one `ride_ended` in the last 7 days.
Day-90 target (23 Mar): **WRR 20** (stretch 100). The funnel below gives about that from 250 installs, the upper end of the base case (250 × 70% × 45% × 25%).

| Step | Where to read it (free) | Healthy (guess) |
|---|---|---|
| Install page visit | GoatCounter, path `/throttle-iq/install/?c=X` | n/a |
| Tap on Play | GoatCounter event `play-X` | 50% of visits |
| Install | Play Console → Grow users (totals) and Store listing performance, filter UTM source | 50% of taps |
| Account (login is required) | Firebase event `sign_up` (returning: `login`) | 70% of installs |
| Bike added | `bike_added` | 60% of sign-ups |
| First ride | `ride_started`, `ride_ended` | 45% of sign-ups |
| Still riding in week 4 | Firebase → Explore → Cohort exploration, include and return on `ride_ended` (the Retention card counts app opens) | 25% of first riders |
| Sharing | `ride_shared` (in-app feed only), `ride_image_shared` (build +50), `year_in_review_shared` (param `slide`) | n/a |

Seven custom events are sent (`core/analytics/analytics_service.dart`; `route_saved` is declared but never logged), plus screen views. There is no event for live share, group ride or badge share. Auto-recorded rides may send no ride event, so WRR can undercount. Debug builds and opted-out riders send nothing. In GA4 set data retention to 14 months now, or cohorts lose history.
Play hides UTM rows at very low volume, so GoatCounter is your main per-channel count. Firebase "First user source" may also show the channel. Self-test on a phone that does not have the app yet. GoatCounter never sees `live` (straight to Play) or `ride_code` (the Firebase page).

**Channel codes:** `badge`, `pdf`, `ride` (built into build +50), `testers`, `me`, `yir`, `grp_yamaha`, `grp_<name>`, `club_<name>`, `vl_<name>`, `garage_<area>`, `poster_<area>`, `campus`, `reels`, `github`, `reddit`, plus the kit's fixed QR codes (section 4). The app's own links use `yir`, `live`, `follow`, `follow_qr`, `ride_code`.

**Free-tier ceiling (check daily during a push).** Firebase's free plan caps the whole app: by estimate about 160 daily riders, or about 70 new installs a day with no one else, before reads run out (`DOCS/For Devs and Contributors/spark_quota_2026-12-23.md`). In the Firebase console act at 25,000 reads a day, 10,000 writes a day or 500 MB stored. Past that, switch to Blaze with a budget alert before the next push, not during it.

**Sunday, 20 minutes, one row:** week, visits, Play taps, installs, sign-ups, first rides, WRR, best channel, one thing to change.

## 2. Year in Review window (now to about 15 January)

The **Year in review** button on the Rides tab opens the 2026 review in December and January (it defaults to 2026 until 31 Jan). Cards and video carry a QR and link to `?c=yir` (dead until fix 2).

Be honest with yourself: only people with 2026 rides have something to show, and that is you and a few testers. **Expect under 10 shares and 0 to 10 installs**, not a viral moment.

1. 24 Dec: test the card and video share on a real Android phone.
2. 25 Dec: message every tester. "Open Rides, tap Year in review, share it." Riders with GPX files from another app can import them (Garage → bike → rides → GPX import).
3. 28 Dec: post your own real review (Post 4). Do not post the sample video in `throttle_iq_assets/private/`: test data with a 132 km/h top speed.
4. 31 Dec: "last ride of 2026" reminder. 1 Jan: "first ride of 2027".
5. Mid-January: stop promoting it. Lead with maintenance and live share.

Show distance, rides and months. Do not post a card showing top speed, or a route map that reveals your home.

## 3. Week 1, day by day

| Day | Do | Time | Installs (assumption) |
|---|---|---|---|
| Wed 23 | Fix 0a, then 1, 2 and 7. Submit the listing for review. Build +50, install it on your phone, upload it (0b). | 3 h | 0 |
| Thu 24 | Fixes 3, 4, 5. Full self-test: link → Play → sign up → bike → ride → events in Firebase Realtime. Ask 3 group admins for permission to post (O4 below); if none has answered by Sun, post 3 moves. | 2 h | 0 |
| Fri 25 | Post 1 to testers and riding friends, one by one. Ask for an honest Play review (anyone still in a test track must leave it first, or their review stays private). | 1 h | 8 to 15 (40 people without the app, 25 to 35% install) |
| Sat 26 | Post 2 on your profile and page. Answer every comment the same day. | 1 h | 5 to 15 (500 views, 3% tap, half install, plus friends) |
| Sun 27 | Post 3 in one brand group that said yes. | 1 h | 5 to 15 (1,000 to 3,000 views) |
| Mon 28 | Post 4 (Year in Review). Send O1 to 5 small vloggers (5k to 50k subscribers). | 1 h | 3 to 8 |
| Tue 29 | Visit 2 garages near you (O2). Fill the first weekly row. | 2 h | 1 to 4 (2 garages, a few scans) |

**Week 1: 20 to 55 installs.** Every number here is a guess; none is calibrated. If the listing is not approved by Fri 25, shift everything; do not post around it.

## 4. Weeks 2 to 12

Every week also has: 30 min answering comments, reviews and bug reports, plus the Sunday row. Included in the time.

| Wk | Dates | Do | Time | Installs (assumption) |
|---|---|---|---|---|
| 2 | 30 Dec–5 Jan | New Year rides (Year in Review). Post 5 in a touring group. Message 3 riding clubs (O3). | 5 h | 10 to 30 (2 posts at 5 to 15) |
| 3 | 6–12 Jan | Seed 2 or 3 honest questions in the in-app brand forums (only app users see them; drafts in `forum_starter_posts.DRAFT.md`). Post 6. Follow up vloggers once. | 5 h | 5 to 15 (1 group post) |
| 4 | 13–19 Jan | Join one club ride; show the group map and join code. Post 7. **Week-4 review (section 7).** | 7 h | 10 to 25 (15 riders, 5 to 10 install, plus post) |
| 5 | 20–26 Jan | Message 5 riders you know who stopped. Fix the biggest complaint. Post 8. Shab-e-Barat 24 Jan: no promo that day. | 5 h | 5 to 15 (1 post) |
| 6 | 27 Jan–2 Feb | Print 30 QR cards from the kit (below); 4 garages or helmet shops, with permission. | 5 h | 8 to 20 (4 shops, 2 to 5 each) |
| 7 | 3–9 Feb | Ramadan starts about 8 Feb (check moon date). Post 9 (SafeQR). One campus bike club. | 5 h | 5 to 15 (1 club of 50, 10 to 30% install) |
| 8 | 10–16 Feb | Second round in the best group so far, with new content. Ramadan: post after iftar. | 4 h | 5 to 15 (1 post) |
| 9 | 17–23 Feb | Post 10 (service record for resale) in a used-bike community if rules allow. 21 Feb: greeting only, no promo. | 4 h | 5 to 15 (1 post) |
| 10 | 24 Feb–2 Mar | Second vlogger and club round, now with real numbers and real reviews. | 5 h | 10 to 30 (2 posts; vloggers not counted) |
| 11 | 3–9 Mar | **Eid homeward rides** (Eid about 10 Mar): maintenance checklist + live share post (rewrite of 6 and 8). Your best moment after New Year. | 5 h | 10 to 45 (2 to 3 posts) |
| 12 | 10–16 Mar | No promo on Eid days. Then day-90 review. | 3 h | 5 to 15 |

**Totals by 16 March, honest** (the rows add to about 100 to 300): poor under 100; **base 100 to 300**; stretch 600+, only if one mid-size vlogger or one shared post takes off. Do not plan on the stretch.
Outreach assumption: 10 vloggers messaged → 2 or 3 reply → 0 to 2 mention it (20 to 200 installs each, not in the rows).

### Also free, inside the same weekly hours
- **One 20 to 30 second Reel a week**, same file to Facebook, YouTube Shorts and TikTok: a screen recording of one feature with Bangla text (`reels`).
- WhatsApp status and your LinkedIn (`me`).
- A Play link in the public GitHub README (`github`), 5 minutes.
- One "I built this, tell me what breaks" post on a Bangladesh subreddit, if its rules allow (`reddit`).

### Art and print (in `products/live/throttle_iq_assets`)
- **Use only** `*_launch` files in `posters/batch_three/` and `General/marketing_kit/`. Fill the date and meeting point on `07_meetup` first.
- **Hold** `4_garages-nearby`, `07_places` (place data), `05_contributors` (promises a tee).
- **Do not use** `batch_one`, `batch_two`, `batch_four`, originals that have a `_launch` copy, posts 17 and 22 to 26, stories 05 and 08, poster 06, or the `ghibli`, `90s_anime` and `v2` videos.
- Kit QRs carry fixed codes (`card`, `sticker`, `flyer`, `rollup`, `poster_campus`, `poster_workshop`, `poster_pump`, `poster_helmet`...), not per-area ones. For a per-shop count make your own QR. Scan one proof with a phone before printing the batch.

### Where riders are
- **Brand owner clubs and Facebook groups.** Yamaha Riders Club is a large organised network with branches nationwide (run with the Yamaha distributor; go through admins). Search Facebook for each brand + "riders club / owners Bangladesh" and district names; write down admin, size, rules. I did not verify group member counts.
- **YouTube:** BikeBD has its own channel and site (ask about a review or news item). For vloggers, search "বাইক রিভিউ", "motovlog BD"; prefer small active ones who answer.
- **Ride-share riders:** reported about 120,000 motorcycles in Dhaka with about 60,000 registered for ride-sharing (BSS, via search summary; treat as rough). Talk at waiting spots. Pitch service-by-km reminders only.
- **Garages, helmet and parts shops, fuel stations, campuses, touring clubs.** Winter (now to Feb) is touring season.
- National context: about 4.87 million registered motorcycles (BRTA data as reported).

### Play Store search (ASO)
- Title: `ThrottleIQ: Bike Service Book` (as in `play_listing_v1/en.md`).
- Keep the Bangla listing. Use these words naturally in both texts: বাইক, মোটরসাইকেল, রাইড ট্র্যাকার, সার্ভিস রিমাইন্ডার, মবিল পরিবর্তন; bike service, mileage, engine oil, GPS tracker. No crash, SOS or "safety alert" words.
- Screenshots: use the caption table in `play_listing_v1/en.md` and `bn.md` (not the older shot list in `marketing_kit.md`), real UI.
- After 100 listing visitors, try one Store listing experiment (first screenshot). Before that it is noise.
- Ratings matter most now. Ask each real user once, honestly.

## 5. Posts and messages

Replace `LINK(x)` with `https://www.blankframe.tech/throttle-iq/install/?c=x`. Post from your own name and always say you built it. Android only. Have one Bangla-native rider read the Bangla first.

**Post 1, testers and friends**
EN: ThrottleIQ is now on Google Play. I built it. If you ride, please install it, add your bike, record one ride and tell me what annoyed you. If it is useful, an honest review on Play helps a lot. LINK(testers)
BN: ThrottleIQ এখন Google Play-তে। অ্যাপটা আমি বানিয়েছি। বাইক চালালে ইনস্টল করে বাইক যোগ করুন, একটা রাইড রেকর্ড করুন, আর কোথায় বিরক্ত লাগল আমাকে জানান। কাজে লাগলে Play-তে আপনার সৎ রিভিউ অনেক সাহায্য করবে। LINK(testers)

**Post 2, launch**
EN: I ride, and I kept forgetting when I last changed the engine oil. So I built ThrottleIQ: it records rides even without signal and reminds you of service by the kilometres you ride. Free, English and Bangla, on Android. It is new, so tell me what breaks. LINK(me)
BN: বাইক চালাই, কিন্তু শেষবার কবে মবিল বদলেছি সেটা মনে থাকত না। তাই বানালাম ThrottleIQ: সিগন্যাল না থাকলেও রাইড রেকর্ড হয়, আর কিলোমিটার হিসাব করে সার্ভিসের কথা মনে করিয়ে দেয়। ফ্রি, বাংলা ও ইংরেজিতে, অ্যান্ড্রয়েডে। একদম নতুন, কোথায় সমস্যা হয় জানাবেন। LINK(me)

**Post 3, brand group (question first)**
EN: [Model] owners: after how many km do you change engine oil, and what does a service cost you? Mine: [your real numbers]. (I built a free app, ThrottleIQ, that reminds you by km. Link in the first comment.) LINK(grp_yamaha)
BN: [মডেল] রাইডাররা, কত কিলোমিটার পর মবিল বদলান, আর একটা সার্ভিসে কত খরচ হয়? আমারটা: [আসল সংখ্যা]। (কত কিলোমিটার পর সার্ভিস, সেটা মনে করিয়ে দেয় এমন একটা ফ্রি অ্যাপ বানিয়েছি, ThrottleIQ। লিংক প্রথম কমেন্টে।) LINK(grp_yamaha)

**Post 4, Year in Review** (attach your real card or video)
EN: My 2026 on two wheels: [X] km, [Y] rides. ThrottleIQ makes this from your recorded rides. Too late for this year? Start now and 2027 will be ready. LINK(yir)
BN: দুই চাকায় আমার ২০২৬: [X] কিমি, [Y]টা রাইড। আপনার রেকর্ড করা রাইড থেকে ThrottleIQ এটা বানিয়ে দেয়। এ বছরেরটা মিস হয়েছে? এখন থেকে রেকর্ড করুন, ২০২৭-এরটা তৈরি থাকবে। LINK(yir)

**Post 5, touring**
EN: Many hill roads have no signal. ThrottleIQ keeps recording your route anyway and you can export it as GPX. Free, built in Bangladesh by me. LINK(grp_touring)
BN: পাহাড়ি অনেক রাস্তায় সিগন্যাল থাকে না। ThrottleIQ তবুও রুট রেকর্ড করে যায়, পরে GPX ফাইলও বের করা যায়। ফ্রি, বাংলাদেশে আমার নিজের বানানো। LINK(grp_touring)

**Post 6, family and live share**
EN: "Where are you now?" Start Live Share before the ride and send the link. Family sees your location, speed and battery in a browser, no app needed. You start it and stop it; it ends after 24 hours. It needs mobile data and it is not an accident alarm. LINK(me)
BN: "এখন কোথায়?" রাইডে বের হওয়ার আগে লাইভ শেয়ার চালু করে লিংকটা পাঠান। পরিবার ব্রাউজারেই আপনার লোকেশন, স্পিড আর ব্যাটারি দেখতে পাবে, অ্যাপ লাগবে না। চালু-বন্ধ আপনার হাতে, ২৪ ঘণ্টা পর বন্ধ হয়ে যায়। মোবাইল ডেটা লাগবে, আর এটা দুর্ঘটনার অ্যালার্ম নয়। LINK(me)

**Post 7, group rides**
EN: Riding as a group and losing each other? One rider creates a group ride and shares the join code; riders who open the group map and allow location sharing see each other (needs data; mount the phone, don't hold it). LINK(club_name)
BN: গ্রুপ রাইডে একে অপরকে হারিয়ে ফেলেন? একজন গ্রুপ রাইড খুলে জয়েন কোড দিন, যারা গ্রুপ ম্যাপ খুলে লোকেশন শেয়ার চালু রাখবেন, তারা একে অপরকে দেখতে পাবেন (ডেটা লাগবে; ফোন হাতে নয়, মাউন্টে রাখুন)। LINK(club_name)

**Post 8, paperwork**
EN: Tax token or insurance date forgotten? Put the dates in ThrottleIQ once and it reminds you before they expire. Service reminders by km too. LINK(me)
BN: ট্যাক্স টোকেন বা ইন্স্যুরেন্সের তারিখ ভুলে যান? ThrottleIQ-তে একবার তারিখ দিন, মেয়াদ শেষের আগেই মনে করিয়ে দেবে। কিলোমিটার ধরে সার্ভিস রিমাইন্ডারও আছে। LINK(me)

**Post 9, SafeQR**
EN: Put a QR on your helmet with your name, blood group and an emergency contact (ask that person first). Any phone camera can read it, even offline. It does not call anyone, and anyone who scans it can read it, so add only what you are happy to show. Print it from ThrottleIQ. LINK(me)
BN: হেলমেটে একটা QR লাগান, তাতে থাকুক আপনার নাম, রক্তের গ্রুপ আর জরুরি যোগাযোগের নম্বর (যাঁর নম্বর দিচ্ছেন তাঁকে আগে জানান)। যেকোনো ফোনের ক্যামেরায় পড়া যায়, ইন্টারনেট ছাড়াও। এটা নিজে কাউকে ফোন করে না, আর যে স্ক্যান করবে সে-ই পড়তে পারবে, তাই যা দেখাতে আপত্তি নেই শুধু তাই দিন। ThrottleIQ থেকে প্রিন্ট করুন। LINK(me)

**Post 10, resale**
EN: Selling your bike? "It was serviced regularly" is just words. Log services in ThrottleIQ and export a service record PDF for the buyer. LINK(grp_used)
BN: বাইক বিক্রি করবেন? "নিয়মিত সার্ভিস করাতাম" শুধু মুখের কথা। ThrottleIQ-তে সার্ভিসগুলো লিখে রাখুন, ক্রেতাকে দেওয়ার জন্য সার্ভিস রেকর্ড PDF বের করুন। LINK(grp_used)

**O1, moto vlogger**
EN: Assalamu alaikum [name], I watched your video on [specific thing]. I built a free Android app for riders here: offline ride recording and service reminders by km. No payment from my side, and no obligation. Would you try it on one ride and tell me honestly what is wrong with it? If you mention it, please say what you really think. LINK(vl_name)
BN: আসসালামু আলাইকুম [নাম] ভাই, আপনার [নির্দিষ্ট ভিডিও] দেখেছি। বাংলাদেশের রাইডারদের জন্য একটা ফ্রি অ্যান্ড্রয়েড অ্যাপ বানিয়েছি: অফলাইনে রাইড রেকর্ড আর কিলোমিটার ধরে সার্ভিস রিমাইন্ডার। টাকা দিতে পারব না, কোনো বাধ্যবাধকতাও নেই। একটা রাইডে চালিয়ে দেখে কী কী খারাপ লাগল, সোজাসুজি বলবেন? কোথাও অ্যাপটার কথা বললে আপনার আসল মতামতটাই বলবেন। LINK(vl_name)

**O2, garage**
EN: Bhai, I built a free app that reminds riders when service is due, so they come back to their mechanic on time. May I put this small QR card on your counter? It costs you nothing. Which service jobs do riders forget most? LINK(garage_area)
BN: ভাই, আমি একটা ফ্রি অ্যাপ বানিয়েছি যেটা রাইডারকে সার্ভিসের সময় মনে করিয়ে দেয়, ফলে সময়মতো মিস্ত্রির কাছে আসে। আপনার কাউন্টারে এই ছোট QR কার্ডটা রাখতে পারি? আপনার কোনো খরচ নেই। রাইডাররা কোন কাজটা করাতে সবচেয়ে বেশি ভুলে যান? LINK(garage_area)

**O3, riding club**
EN: Hello [admin], I am a rider and built ThrottleIQ (free, Android). It has a group ride map with a join code. Could I join your next ride and help the group try it? If it fails, you lose nothing and I learn what to fix. LINK(club_name)
BN: আসসালামু আলাইকুম [নাম], আমি নিজেও রাইডার, ThrottleIQ অ্যাপটা বানিয়েছি (ফ্রি, অ্যান্ড্রয়েড)। এতে জয়েন কোড দিয়ে গ্রুপ রাইড ম্যাপ আছে। আপনাদের পরের রাইডে যোগ দিয়ে সবাইকে অ্যাপটা দেখাতে পারি? কাজ না করলেও আপনাদের ক্ষতি নেই, আমি জানব কী ঠিক করতে হবে। LINK(club_name)

**O4, group admin permission**
EN: I built a free rider app and would like to post once in [group]. I will answer every comment. Is that allowed, and are there rules I should follow?
BN: রাইডারদের জন্য একটা ফ্রি অ্যাপ বানিয়েছি। [গ্রুপ]-এ একটা পোস্ট দিতে চাই, সব কমেন্টের উত্তর দেব। অনুমতি আছে কি? কোনো নিয়ম মানতে হবে?

## 6. Product loops, ranked

| Rank | Loop | Ships today | Small build that would help |
|---|---|---|---|
| 1 | Live Share link → non-user watches → install | Yes, viewer links to Play | Deploy fix 4 only |
| 2 | Group ride join code → organiser brings the group | Yes, share adds the install link (`ride_code`); joiners need an account | Link that opens the app with the code filled |
| 3 | Year in Review card/video with QR | Yes (seasonal) | Fix 2 only |
| 4 | Follow link / follow QR | Yes (`follow`, `follow_qr`) | none |
| 5 | SafeQR helmet sticker, seen by many | In build +50: a small "ThrottleIQ · blankframe.tech/throttle-iq" line | none |
| 6 | Service record PDF handed to a bike buyer | In build +50: footer link (`?c=pdf`) | none |
| 7 | Badge share | In build +50: link with `?c=badge` | none |
| 8 | **Share a finished ride as an image** (likely the strongest loop for a Facebook audience) | In build +50: "Share ride" on the ride summary makes a card (distance, time, score, trimmed route line, QR `?c=ride`; no map, no place names, no top speed) | none |
| 9 | Share a place or forum post | No | Later, and only after the Places data question is settled |

Build +50 carries loops 5 to 8 (growth-loop fixes). The feature freeze was lifted on 2026-12-23: features riders ask for are now in scope. Build +50 also asks Play's own in-app review card after a rider's third ride, at most once every 120 days, with no question of its own first (allowed by Play policy).

After +50 is live, post your own ride image (`?c=ride`) once a week: it is the cheapest content you have.

## 7. Kill or continue

**Per channel** (after 2 tries or 50 Play taps): under 3 installs total → stop it. Best two channels get the next month's time.

**Week 4 (19 Jan):**
- Sign-up below 50% of installs: fix login friction before more posts.
- First ride below 30% of sign-ups: watch 3 riders use it; fix onboarding.
- Week-2 return of first riders below 15%: pause acquisition, message 5 riders you know who stopped, fix one thing.

**Day 90 (23 Mar):**
- Continue and grow: 200+ installs, WRR 20+, rating 4.2+ (10+ reviews).
- Continue small (2 h a week): 100 to 200 installs or WRR 10 to 20.
- Stop promoting, maintenance mode: under 100 installs and under 10 WRR. Record it in `products/extras/decision.md`.
- Immediately stop all promotion: crash rate spike in Android vitals, any location-privacy bug, or a policy warning from Play.

## 8. Do not

- Say or imply crash detection, SOS, automatic alerts, "stay safe, we will know". This includes hashtags, thumbnails and vlogger scripts.
- Offer anything for a review, rating or install (no giveaway, no badge prize). Google prohibits it. No draws or lotteries (Penal Code s.294A; ask a lawyer first). No fake or second accounts, no review swaps, no "give 5 stars".
- Scrape group members, or bulk message by SMS, WhatsApp or Messenger. Bangladesh's personal data law requires consent (enforcement dates reported differently; check).
- Paste posters or write on walls (Wall Writing and Poster Posting Control Act 2012, from background knowledge: confirm). Cards inside shops, with permission.
- Use Yamaha, ride-share or BRTA logos, or imply partnership or approval.
- Post speed, stunt or riding-with-phone-in-hand content. Do not film while riding without a mount.
- Show a real person's live link, home area or plate without consent.
- Claim "first", "best", iPhone availability, battery figures, a places count, or full offline maps (recording is offline; live share and group map need data).
- Spam: one post per group per month unless admins invite more. Never post and leave.
- Buy installs or boost posts.

## Sources (web, 23 Dec 2026)
- Ride-share policy and fleet figures: https://www.bssnews.net/news/456981
- Motorcycle registrations: https://en.bonikbarta.com/business/CRly3SEjM0ozuf6V
- Yamaha Riders Club: https://www.thedailystar.net/supplements/long-ride/news/yamaha-riders-club-how-riding-network-became-national-community-4068981
- 2027 holidays (Eid 10 Mar, Shab-e-Barat 24 Jan): https://en.prothomalo.com/bangladesh/dv8n7bn17x
- Play UTM reporting: https://support.google.com/googleplay/android-developer/answer/9859173
- GoatCounter campaign parameters: https://www.goatcounter.com/help/campaigns
- Play ratings and metadata policy: https://support.google.com/googleplay/android-developer/answer/9898684
- Personal data law: https://www.thedailystar.net/tech-startup/news/bangladeshs-personal-data-protection-ordinance-2025-key-takeaways-4015401
