import 'package:flutter/material.dart';

import '../models/artist.dart';
import '../models/artwork.dart';
import '../models/category.dart';

/// Static, in-memory sample data. No backend is required — this powers the
/// entire app experience with network placeholder images.
class DummyData {
  DummyData._();

  static const List<Category> categories = [
    Category(
      id: 'c1',
      name: 'Painting',
      icon: Icons.brush_outlined,
      imageUrl:
          'https://images.unsplash.com/photo-1578321272176-b7bbc0679853?w=600&q=80',
    ),
    Category(
      id: 'c2',
      name: 'Digital Art',
      icon: Icons.devices_other_outlined,
      imageUrl:
          'https://images.unsplash.com/photo-1620421680010-0766ff230392?w=600&q=80',
    ),
    Category(
      id: 'c3',
      name: 'Photography',
      icon: Icons.camera_alt_outlined,
      imageUrl:
          'https://images.unsplash.com/photo-1452587925148-ce544e77e70d?w=600&q=80',
    ),
    Category(
      id: 'c4',
      name: 'Sculpture',
      icon: Icons.architecture_outlined,
      imageUrl:
          'https://images.unsplash.com/photo-1554907984-15263bfd63bd?w=600&q=80',
    ),
    Category(
      id: 'c5',
      name: 'Abstract',
      icon: Icons.gesture_outlined,
      imageUrl:
          'https://images.unsplash.com/photo-1541961017774-22349e4a1262?w=600&q=80',
    ),
  ];

  static const List<Artist> artists = [
    Artist(
      id: 'a1',
      name: 'Elena Voss',
      avatarUrl:
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=300&q=80',
      bio: 'Contemporary painter exploring light and memory.',
      location: 'Berlin, Germany',
      worksCount: 42,
    ),
    Artist(
      id: 'a2',
      name: 'Marcus Lin',
      avatarUrl:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=300&q=80',
      bio: 'Digital artist blending nature and geometry.',
      location: 'Singapore',
      worksCount: 28,
    ),
    Artist(
      id: 'a3',
      name: 'Sofia Marin',
      avatarUrl:
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=300&q=80',
      bio: 'Fine-art photographer capturing quiet moments.',
      location: 'Lisbon, Portugal',
      worksCount: 35,
    ),
    Artist(
      id: 'a4',
      name: 'Theo Almeida',
      avatarUrl:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300&q=80',
      bio: 'Sculptor working with reclaimed bronze and stone.',
      location: 'São Paulo, Brazil',
      worksCount: 19,
    ),
  ];

  static final List<Artwork> artworks = [
    Artwork(
      id: 'w1',
      title: 'Whispers of Dawn',
      artistName: 'Elena Voss',
      year: 2023,
      imageUrl:
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80',
      price: 4200,
      priceRange: '\$4,000 – \$4,500',
      priceRangeInr: '₹3.3L – ₹3.7L',
      medium: 'Oil on canvas',
      dimensions: '90 × 120 cm',
      category: 'Painting',
      description:
          'A meditative study of morning light spilling across an open field, '
          'rendered in soft layered glazes that glow from within.',
      tags: ['Unique work', 'Includes a Certificate of Authenticity'],
      isFavorite: true,
    ),
    Artwork(
      id: 'w2',
      title: 'Fragments of Tomorrow',
      artistName: 'Marcus Lin',
      year: 2024,
      imageUrl:
          'https://images.unsplash.com/photo-1634017839464-5c339ebe3cb4?w=800&q=80',
      price: 1800,
      priceRange: '\$1,500 – \$2,000',
      priceRangeInr: '₹1.2L – ₹1.6L',
      medium: 'Digital print, edition of 25',
      dimensions: '60 × 60 cm',
      category: 'Digital Art',
      description:
          'Geometric forms dissolve into organic patterns, exploring the '
          'tension between the built world and the natural one.',
      tags: ['Limited edition', 'Includes a Certificate of Authenticity'],
    ),
    Artwork(
      id: 'w3',
      title: 'Silent Tide',
      artistName: 'Sofia Marin',
      year: 2022,
      imageUrl:
          'https://images.unsplash.com/photo-1500964757637-c85e8a162699?w=800&q=80',
      price: 950,
      priceRange: '\$800 – \$1,100',
      priceRangeInr: '₹65K – ₹90K',
      medium: 'Archival pigment photograph',
      dimensions: '50 × 70 cm',
      category: 'Photography',
      description:
          'A long-exposure seascape where the horizon melts into mist, '
          'inviting stillness and reflection.',
      tags: ['Limited edition', 'Includes a Certificate of Authenticity'],
    ),
    Artwork(
      id: 'w4',
      title: 'Form in Repose',
      artistName: 'Theo Almeida',
      year: 2021,
      imageUrl:
          'https://images.unsplash.com/photo-1577083552431-6e5fd01aa342?w=800&q=80',
      price: 7600,
      priceRange: '\$7,000 – \$8,000',
      priceRangeInr: '₹5.8L – ₹6.7L',
      medium: 'Cast bronze',
      dimensions: '45 × 30 × 30 cm',
      category: 'Sculpture',
      description:
          'A flowing bronze figure that captures movement frozen in a single '
          'graceful gesture.',
      tags: ['Unique work', 'Includes a Certificate of Authenticity'],
      isFavorite: true,
    ),
    Artwork(
      id: 'w5',
      title: 'Chromatic Drift',
      artistName: 'Elena Voss',
      year: 2024,
      imageUrl:
          'https://images.unsplash.com/photo-1536924940846-227afb31e2a5?w=800&q=80',
      price: 3100,
      priceRange: '\$2,800 – \$3,300',
      priceRangeInr: '₹2.3L – ₹2.7L',
      medium: 'Acrylic on canvas',
      dimensions: '100 × 100 cm',
      category: 'Abstract',
      description:
          'Bold fields of colour collide and blend, an energetic exploration '
          'of emotion through pure pigment.',
      tags: ['Unique work', 'Includes a Certificate of Authenticity'],
    ),
    Artwork(
      id: 'w6',
      title: 'Neon Reverie',
      artistName: 'Marcus Lin',
      year: 2023,
      imageUrl:
          'https://images.unsplash.com/photo-1558865869-c93f6f8482af?w=800&q=80',
      price: 2200,
      priceRange: '\$2,000 – \$2,500',
      priceRangeInr: '₹1.6L – ₹2.1L',
      medium: 'Digital painting, edition of 15',
      dimensions: '70 × 90 cm',
      category: 'Digital Art',
      description:
          'A luminous cityscape rendered in electric hues, balancing nostalgia '
          'and futurism.',
      tags: ['Limited edition', 'Includes a Certificate of Authenticity'],
    ),
    Artwork(
      id: 'w7',
      title: 'Quiet Geometry',
      artistName: 'Sofia Marin',
      year: 2023,
      imageUrl:
          'https://images.unsplash.com/photo-1437419764061-2473afe69fc2?auto=format&fit=crop&w=1200&q=80',
      price: 1250,
      priceRange: '\$1,100 – \$1,400',
      priceRangeInr: '₹90K – ₹1.1L',
      medium: 'Archival pigment photograph',
      dimensions: '60 × 60 cm',
      category: 'Photography',
      description:
          'Architectural lines and shadow play create an abstract composition '
          'from everyday structures.',
      tags: ['Limited edition', 'Includes a Certificate of Authenticity'],
    ),
    Artwork(
      id: 'w8',
      title: 'Earthbound',
      artistName: 'Theo Almeida',
      year: 2022,
      imageUrl:
          'https://images.unsplash.com/photo-1523906834658-6e24ef2386f9?auto=format&fit=crop&w=1200&q=80',
      price: 5400,
      priceRange: '\$5,000 – \$6,000',
      priceRangeInr: '₹4.1L – ₹4.9L',
      medium: 'Carved limestone',
      dimensions: '55 × 40 × 35 cm',
      category: 'Sculpture',
      description:
          'A grounded, tactile form that celebrates the raw beauty of natural '
          'stone.',
      tags: ['Unique work', 'Includes a Certificate of Authenticity'],
    ),
  ];
}
