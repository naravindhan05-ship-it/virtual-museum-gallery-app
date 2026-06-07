# Virtual Museum — Art Gallery Marketplace

A beautiful Flutter mobile app inspired by a modern art-gallery marketplace.
Browse curated art collections, discover artists, view rich artwork details,
favorite pieces, search and filter the catalogue, and make an offer — all
wrapped in a minimal luxury aesthetic.

## About

**Virtual Museum** is a fully responsive Flutter app built with **Material 3**
and a clean, organized architecture. It uses local dummy data (no backend
required) and network placeholder imagery to deliver a polished, end-to-end
experience.

### Features

- **Home** — "Welcome to Arts Gallery" header, search bar, notifications &
  profile avatar, a "For You" horizontal carousel, and browsable categories.
- **Artwork Detail** — large hero image, artist, title, year, dual-currency
  price range (USD + INR), authenticity tags, medium & dimensions, favorite
  toggle, and a "Make an Offer" call to action.
- **Search** — search by title, artist or category with filter chips
  (Painting, Digital Art, Photography, Sculpture, Abstract).
- **Offer** — artwork preview, offer amount & message fields, and a
  confirmation snackbar on submit.
- **Profile** — avatar, name, saved artworks grid, and a settings list.
- **Bottom navigation** — Home, Search, Inbox, Sell, Profile.
- **State management** — lightweight, provider-style `ChangeNotifier` exposed
  via an `InheritedNotifier` (no external packages).

## Tech Stack

- **Flutter** (Material 3) · **Dart**
- Clean folder structure: `models/`, `data/`, `screens/`, `widgets/`, `theme/`
- Network placeholder images (requires internet at runtime)

## Project Structure

```
lib/
  main.dart
  models/      # Artwork, Artist, Category
  data/        # dummy_data.dart, app_state.dart
  screens/     # home, detail, search, offer, profile, navigation
  widgets/     # reusable cards, buttons, images
  theme/       # colors, typography, Material 3 theme
```

## Getting Started

```bash
flutter pub get
flutter run
```

Run the tests and analyzer:

```bash
flutter analyze
flutter test
```

## License

This project is provided for learning and demonstration purposes.
