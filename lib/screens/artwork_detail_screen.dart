import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../models/artwork.dart';
import '../theme/app_theme.dart';
import '../widgets/gallery_image.dart';
import 'offer_screen.dart';

/// Full-screen view of a single artwork with all metadata, tags, a favorite
/// toggle and a primary "Make an Offer" call to action.
class ArtworkDetailScreen extends StatelessWidget {
  final Artwork artwork;

  const ArtworkDetailScreen({super.key, required this.artwork});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = AppStateScope.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 420,
            backgroundColor: AppColors.background,
            leading: _circleButton(
              context,
              icon: Icons.arrow_back,
              onTap: () => Navigator.of(context).pop(),
            ),
            actions: [
              // Favorite toggle reflects live state.
              AnimatedBuilder(
                animation: state,
                builder: (context, _) => _circleButton(
                  context,
                  icon: artwork.isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: artwork.isFavorite ? Colors.redAccent : null,
                  onTap: () => state.toggleFavorite(artwork),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'art-${artwork.id}',
                child: GalleryImage(
                  url: artwork.imageUrl,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(28)),
              ),
              transform: Matrix4.translationValues(0, -24, 0),
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(artwork.artistName,
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(letterSpacing: 0.4)),
                  const SizedBox(height: 4),
                  Text(
                    artwork.title,
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 6),
                  Text('${artwork.year}  ·  ${artwork.category}',
                      style: theme.textTheme.bodyMedium),
                  const SizedBox(height: AppSpacing.md),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        artwork.priceRange,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontFamily: null,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        artwork.priceRangeInr,
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final tag in artwork.tags) _Tag(label: tag),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text('About this work',
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  Text(artwork.description, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: AppSpacing.lg),
                  _DetailRow(label: 'Medium', value: artwork.medium),
                  const Divider(height: AppSpacing.lg),
                  _DetailRow(label: 'Dimensions', value: artwork.dimensions),
                  const Divider(height: AppSpacing.lg),
                  _DetailRow(label: 'Year', value: '${artwork.year}'),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BottomBar(artwork: artwork),
    );
  }

  Widget _circleButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Material(
        color: AppColors.surface,
        shape: const CircleBorder(),
        elevation: 1,
        shadowColor: Colors.black12,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 40,
            height: 40,
            child: Icon(icon, size: 20, color: color ?? AppColors.textPrimary),
          ),
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final Artwork artwork;
  const _BottomBar({required this.artwork});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, AppSpacing.md),
        child: ElevatedButton.icon(
          icon: const Icon(Icons.local_offer_outlined, size: 20),
          label: const Text('Make an Offer'),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => OfferScreen(artwork: artwork),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  const _Tag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified_outlined,
              size: 16, color: AppColors.accent),
          const SizedBox(width: 6),
          Text(label,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.textPrimary, fontSize: 13)),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: theme.textTheme.bodyMedium),
        Text(value,
            style: theme.textTheme.titleMedium?.copyWith(fontSize: 15)),
      ],
    );
  }
}
