import 'package:flutter/material.dart';

/// A browsable art category shown on the home screen and used as a
/// search filter (e.g. Painting, Digital Art, Photography).
class Category {
  final String id;
  final String name;
  final IconData icon;
  final String imageUrl;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.imageUrl,
  });
}
