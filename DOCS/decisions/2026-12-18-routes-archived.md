# 2026-12-18: Routes section archived

**Status:** in force. Owner decision, issue #285. Bringing it back is unlikely.

## What was removed (app UI only)

- The Places / Routes / Saved switcher at the top of the Places tab. Saved is now a chip right after "All" in the category chips (`places-chip-saved`).
- The whole `app/lib/features/routes/` module: routes list and Discover (`routes_list_screen.dart`, `RoutesBrowser`), route detail, save-route form, turn-by-turn navigation screen, the navigation session and banner, the turn/progress domain code, and `route_providers.dart`.
- The `/routes`, `/routes/save/:rideId`, `/routes/:routeId` and `/routes/:routeId/navigate` GoRoutes, and their guards in `app_modules.dart`.
- Every "Save as route" entry point: ride summary (map FAB and full-screen map), ride share screen, shared ride detail (map FAB and full-screen map), and the `onSaveRoute` hook on `FullScreenRouteMapScreen`.
- On the active ride screen: the followed-route polyline, the `NavigationBanner`, and the "ridden N×" counter bump (`_recordRouteRidden`).
- Tests for all of the above under `app/test/features/routes/` (the GPX helper and its fixture stay; `fix_kinematics_test.dart` uses them).
- Onboarding: the Places slide's "Routes and saved places" pointer became "Saved places" (manifest v6).

## Why

Nobody used Routes and it added no value, while the Places page was cramped: three top buttons over the search box, the chips and the map.

## Last commit that still had it

`d27a567b9b86284b4c4de14a159bd5902f703873` (origin/main, 2026-12-18). Restore with
`git checkout d27a567b -- app/lib/features/routes app/test/features/routes`, then re-add the router entries, entry points and Places tab from that commit's `app_router.dart`, `app_modules.dart`, `places_list_screen.dart`, `active_ride_screen.dart`, `ride_summary_screen.dart`, `ride_share_screen.dart`, `shared_ride_detail_screen.dart` and `full_screen_route_map_screen.dart`.

## Left in place on purpose (live data and backend)

Nothing on the backend was deleted. These now have no caller in the app:

- Firestore data: `users/{uid}/routes/{routeId}` docs, and the `collectionGroup('routes')` index in `firestore.indexes.json`.
- `firestore.rules`: the `match /routes/{routeId}` block under `users/{uid}` and the `match /{path=**}/routes/{routeId}` collection-group read rule (plus their tests in `scripts/test/rules/`).
- `app/lib/features/social/data/repositories/route_repository.dart` and `route_entity` (with their tests).
- Ride data: `RideEntity.routeId` / `routeName`, the local `route_id` column (schema v17 migration), the outbox `routeId` field and the `routeId` key allowed on shared rides in the rules. `startRide(routeId:)` still accepts it; nothing passes it.
- `scripts/oneoff/reclip_shared_routes.js`.
- About 40 now-unused l10n keys described as "Text in routes_list_screen / route_detail_screen / save_route_screen / route_navigation_screen / navigation_banner / turn_instruction", plus `placesHubTabPlaces` and `placesHubTabRoutes`. Kept so a restore needs no translation work; delete them in a later l10n cleanup if Routes stays gone.
- No Cloud Function served Routes.
