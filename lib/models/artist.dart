/// Represents an artist whose works are featured in the gallery.
class Artist {
  final String id;
  final String name;
  final String avatarUrl;
  final String bio;
  final String location;
  final int worksCount;

  const Artist({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.bio,
    required this.location,
    required this.worksCount,
  });
}
