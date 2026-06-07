/// Core domain model representing a single piece of art in the gallery.
class Artwork {
  final String id;
  final String title;
  final String artistName;
  final int year;
  final String imageUrl;
  final double price;
  final String priceRange;
  final String priceRangeInr;
  final String medium;
  final String dimensions;
  final String category;
  final String description;
  final List<String> tags;
  bool isFavorite;

  Artwork({
    required this.id,
    required this.title,
    required this.artistName,
    required this.year,
    required this.imageUrl,
    required this.price,
    required this.priceRange,
    required this.priceRangeInr,
    required this.medium,
    required this.dimensions,
    required this.category,
    required this.description,
    this.tags = const [],
    this.isFavorite = false,
  });
}
