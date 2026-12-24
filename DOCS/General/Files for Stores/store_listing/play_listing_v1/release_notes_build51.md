# Play release notes, build 1.0.0+51 (draft, 2026-12-24)

Paste into Play Console → Release notes. Each language is under the 500-character limit.
The Bangla is a machine draft: a Bangla speaker must read it before it is pasted.

```
<en-US>
• Riding score now counts hard braking and quick acceleration per 10 km, so long rides are judged fairly. Scores of past rides over 10 km can go up
• Follow a rider from their QR code even when their profile is limited to mutual followers
• Clearer steps for the location permission that automatic ride detection needs
• Fix: a ride you unshare and share again starts with fresh votes
</en-US>
<bn-BD>
• রাইডিং স্কোরে হার্ড ব্রেক ও হঠাৎ গতি এখন প্রতি ১০ কিমি হিসেবে ধরা হয়, তাই লম্বা রাইডের বিচার ন্যায্য হয়। ১০ কিমির বেশি পুরোনো রাইডের স্কোর বাড়তে পারে
• প্রোফাইল শুধু মিউচুয়াল ফলোয়ারদের জন্য হলেও রাইডারের QR কোড থেকে ফলো করা যায়
• স্বয়ংক্রিয়ভাবে রাইড শনাক্ত করতে যে লোকেশন অনুমতি লাগে, তার ধাপগুলো আরও পরিষ্কার
• ঠিক করা হয়েছে: শেয়ার বন্ধ করে আবার শেয়ার করলে রাইডের ভোট নতুন করে শুরু হয়
</bn-BD>
```

## What changed since `v1.0.0-build50`

In the app (PR #333):

- Riding score deductions are per 10 km; rides under 10 km count as 10 km. It is worked out from the stored counts, so past rides, averages, charts and badges change too.
- Scanning the QR of a rider whose profile you cannot read asks "this rider" and lets you follow. An unreadable profile keeps its row in the Following list, so it can be unfollowed.
- Unsharing a ride deletes its votes. This needs the `firestore.rules` from the same PR to be live.
- The background-location message names the exact setting to choose and stays on screen for 10 seconds.

Not in the AAB: Firestore rules and Cloud Functions hardening (PR #333), a `hono` bump in `scripts/` (PR #332), docs moves (PR #334).

## Before the Play upload

- [ ] `firestore.rules` from PR #333 deployed (build 51 deletes a ride's votes on unshare; older rules refuse that)
- [ ] Installed and tried on the owner's own phone
- [ ] Bangla notes read by a Bangla speaker
