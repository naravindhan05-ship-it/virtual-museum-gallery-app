import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../models/artwork.dart';
import '../theme/app_theme.dart';

/// A circular heart toggle that favorites / unfavorites an artwork.
class FavoriteButton extends StatelessWidget {
  final Artwork artwork;
  final double size;

  const FavoriteButton({
    super.key,
    required this.artwork,
    this.size = 40,
  });

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    return Material(
      color: AppColors.surface,
      shape: const CircleBorder(),
      elevation: 1,
      shadowColor: Colors.black12,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => state.toggleFavorite(artwork),
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(
            artwork.isFavorite ? Icons.favorite : Icons.favorite_border,
            color: artwork.isFavorite ? Colors.redAccent : AppColors.textPrimary,
            size: size * 0.5,
          ),
        ),
      ),
    );
  }
}
