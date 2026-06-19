# Anglr → Flutter

A starting point for building the Anglr app in Flutter. The web design system stays the **visual source of truth**; these Dart files port its tokens so your Flutter UI matches exactly.

## What's here
- **`anglr_theme.dart`** — the full token system as Dart: `AnglrPalette` (raw ramps), `AnglrColors` (semantic aliases), `AnglrSpacing`, `AnglrRadii`, `AnglrShadows`, `AnglrText`, and an assembled `anglrTheme` (`ThemeData`).
- **`example_main.dart`** — a tiny screen showing the tokens in use.

## Setup
1. Create your app: `flutter create anglr_app`
2. Copy both `.dart` files into `lib/`.
3. Add fonts to `pubspec.yaml`:
   ```yaml
   dependencies:
     google_fonts: ^6.2.1
   ```
   (Plus Jakarta Sans + Geist Mono load automatically via `google_fonts` — no font files to bundle. For offline/production, download the `.ttf`s and register them under `flutter.fonts` instead.)
4. `flutter pub get`, then set `theme: anglrTheme` on your `MaterialApp`. Run `example_main.dart` to see it.

## How to translate the rest
There is **no automatic HTML→Flutter conversion** — you rebuild the UI as widgets, using the design system as the spec:

| Design system | Flutter equivalent |
|---|---|
| Color tokens (`tokens/colors.css`) | `AnglrColors.*` (done) |
| Type scale | `AnglrText.*` (done — **numbers use `AnglrText.mono`**) |
| Spacing / radii / shadows | `AnglrSpacing` / `AnglrRadii` / `AnglrShadows` (done) |
| `Button`, `IconButton` | `ElevatedButton` (themed) / `IconButton` |
| `Card` | `Container` w/ `surfaceCard` + `AnglrShadows.sm` + `AnglrRadii.lgB` |
| `Badge` / `Tag` | small `Container` pill (see example) |
| `SegmentedControl` | `SegmentedButton` or a custom pill row |
| `Switch` | `Switch` (themed) |
| `ListRow` | `ListTile` or a custom `Row` |
| `Avatar` / `RankBadge` | `CircleAvatar` + ring decoration |
| Screens (Map / Leaderboard / Profile) | rebuild as `Scaffold` + `BottomNavigationBar`; the `.jsx`/HTML files are your layout reference |

## Icons
The web uses **Lucide**. In Flutter, use the [`lucide_icons`](https://pub.dev/packages/lucide_icons) package to keep the same icon set and stroke style:
```yaml
dependencies:
  lucide_icons: ^0.257.0
```
`Icon(LucideIcons.fish)`, `LucideIcons.navigation`, `LucideIcons.trophy`, etc.

## Maps
The kit fakes the map with CSS. For Flutter use `google_maps_flutter` or `flutter_map` (OpenStreetMap), and style the spot pins with `AnglrColors.primary` (selected) / `AnglrColors.accent` (active).

## Tip
Keep `anglr_theme.dart` as the single token file. If the web design system's colors change, update the hex values here in one place and the whole app follows.
