# Theme Directory

This directory contains components related to `theme`.

## Files

The following files are present in this directory:

- `app_shape_profile.dart`: Shape tokens (`AppShapeProfile` theme extension: `sport`, `curvy`, `retro`).
- `app_theme.dart`: Dart source code.
- `app_theme_context.dart`: `context.palette` / `context.shape` / `context.typeSet` accessors for the active design tokens.
- `app_theme_style.dart`: `AppThemeFamily` (the five themes a rider can pick) and their palettes as the `AppColorPalette` theme extension.
- `app_typography.dart`: `AppTypeSet` (each theme's faces by role), `AppTypography.display` and the live-ride cockpit type styles.
- `theme_style_provider.dart`: Persists the rider's theme and System / Dark / Light choice, and migrates picks of removed themes.

