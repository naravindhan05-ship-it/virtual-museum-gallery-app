import 'package:flutter/material.dart';

import '../models/artist.dart';
import '../models/artwork.dart';
import '../models/category.dart';
import 'dummy_data.dart';

/// A lightweight, provider-style store for the whole app.
///
/// It extends [ChangeNotifier] and is exposed to the widget tree via
/// [AppStateScope] (an [InheritedNotifier]). Widgets read it with
/// `AppStateScope.of(context)` and rebuild automatically when it changes.
class AppState extends ChangeNotifier {
  final List<Artwork> _artworks = DummyData.artworks;
  final List<Artist> artists = DummyData.artists;
  final List<Category> categories = DummyData.categories;

  /// Records of offers the user has submitted locally.
  final List<Offer> offers = [];

  List<Artwork> get artworks => List.unmodifiable(_artworks);

  /// Artworks the user has marked as favorite.
  List<Artwork> get favorites =>
      _artworks.where((a) => a.isFavorite).toList(growable: false);

  /// Toggle favorite status for the given artwork and notify listeners.
  void toggleFavorite(Artwork artwork) {
    artwork.isFavorite = !artwork.isFavorite;
    notifyListeners();
  }

  /// Search by title, artist or category, optionally constrained to a
  /// selected set of category names.
  List<Artwork> search(String query, {Set<String> categories = const {}}) {
    final q = query.trim().toLowerCase();
    return _artworks.where((a) {
      final matchesQuery = q.isEmpty ||
          a.title.toLowerCase().contains(q) ||
          a.artistName.toLowerCase().contains(q) ||
          a.category.toLowerCase().contains(q);
      final matchesCategory =
          categories.isEmpty || categories.contains(a.category);
      return matchesQuery && matchesCategory;
    }).toList(growable: false);
  }

  /// Persist an offer locally (in memory) for the given artwork.
  void submitOffer(Artwork artwork, double amount, String message) {
    offers.add(Offer(
      artwork: artwork,
      amount: amount,
      message: message,
      createdAt: DateTime.now(),
    ));
    notifyListeners();
  }
}

/// Simple value object describing a submitted offer.
class Offer {
  final Artwork artwork;
  final double amount;
  final String message;
  final DateTime createdAt;

  const Offer({
    required this.artwork,
    required this.amount,
    required this.message,
    required this.createdAt,
  });
}

/// Makes [AppState] available to descendants and rebuilds them on change.
class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState super.notifier,
    required super.child,
  });

  static AppState of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope was not found in the widget tree');
    return scope!.notifier!;
  }
}
