import 'package:flutter/material.dart';

import '../models/artwork.dart';
import '../screens/artwork_detail_screen.dart';
import '../theme/app_theme.dart';
import 'favorite_button.dart';
import 'gallery_image.dart';

void _openDetail(BuildContext context, Artwork artwork) {
  Navigator.of(context).push(
    MaterialPageRoute(builder: (_) => ArtworkDetailScreen(artwork: artwork)),
  );
}

/// Large featured card used in the horizontal "For You" carousel.
class FeaturedArtworkCard extends StatelessWidget {
  final Artwork artwork;
  final double width;

  const FeaturedArtworkCard({
    super.key,
    required this.artwork,
    this.width = 260,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => _openDetail(context, artwork),
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppSpacing.radius),
                  ),
                  child: Hero(
                    tag: 'art-${artwork.id}',
                    child: GalleryImage(
                      url: artwork.imageUrl,
                      width: width,
                      height: 260,
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: FavoriteButton(artwork: artwork, size: 38),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    artwork.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    artwork.artistName,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    artwork.priceRange,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    artwork.priceRangeInr,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Compact tile used in grids (search results, saved artworks).
class ArtworkGridTile extends StatelessWidget {
  final Artwork artwork;

  const ArtworkGridTile({super.key, required this.artwork});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => _openDetail(context, artwork),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.radius),
                  child: Hero(
                    tag: 'art-${artwork.id}',
                    child: GalleryImage(
                      url: artwork.imageUrl,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: FavoriteButton(artwork: artwork, size: 34),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            artwork.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium?.copyWith(fontSize: 15),
          ),
          Text(
            artwork.artistName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
          ),
          const SizedBox(height: 2),
          Text(
            artwork.priceRange,
            style: theme.textTheme.titleMedium?.copyWith(fontSize: 14),
          ),
          Text(
            artwork.priceRangeInr,
            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
