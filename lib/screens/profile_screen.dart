import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/artwork_card.dart';

/// Shows the user's avatar, name, saved artworks and a settings list.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = AppStateScope.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: AnimatedBuilder(
          animation: state,
          builder: (context, _) {
            final favorites = state.favorites;
            return ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                // Profile header
                Column(
                  children: [
                    const CircleAvatar(
                      radius: 46,
                      backgroundColor: AppColors.border,
                      backgroundImage: NetworkImage(
                        'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=300&q=80',
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text('Amelia Hart', style: theme.textTheme.headlineSmall),
                    const SizedBox(height: 4),
                    Text('Art collector · New York',
                        style: theme.textTheme.bodyMedium),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                _StatsRow(
                  saved: favorites.length,
                  offers: state.offers.length,
                ),
                const SizedBox(height: AppSpacing.xl),
                Text('Saved Artworks', style: theme.textTheme.titleLarge),
                const SizedBox(height: AppSpacing.md),
                if (favorites.isEmpty)
                  _EmptySaved(theme: theme)
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 240,
                      crossAxisSpacing: AppSpacing.md,
                      mainAxisSpacing: AppSpacing.md,
                      childAspectRatio: 0.62,
                    ),
                    itemCount: favorites.length,
                    itemBuilder: (context, index) =>
                        ArtworkGridTile(artwork: favorites[index]),
                  ),
                const SizedBox(height: AppSpacing.xl),
                Text('Settings', style: theme.textTheme.titleLarge),
                const SizedBox(height: AppSpacing.sm),
                _SettingsTile(
                    icon: Icons.person_outline, title: 'Account details'),
                _SettingsTile(
                    icon: Icons.notifications_none, title: 'Notifications'),
                _SettingsTile(
                    icon: Icons.payment_outlined, title: 'Payment methods'),
                _SettingsTile(
                    icon: Icons.lock_outline, title: 'Privacy & security'),
                _SettingsTile(
                    icon: Icons.help_outline, title: 'Help & support'),
                _SettingsTile(
                    icon: Icons.logout, title: 'Log out', isLast: true),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  final int saved;
  final int offers;
  const _StatsRow({required this.saved, required this.offers});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          _StatItem(value: '$saved', label: 'Saved'),
          _divider(),
          _StatItem(value: '$offers', label: 'Offers'),
          _divider(),
          const _StatItem(value: '12', label: 'Following'),
        ],
      ),
    );
  }

  Widget _divider() =>
      Container(width: 1, height: 32, color: AppColors.border);
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: theme.textTheme.titleLarge?.copyWith(fontSize: 20)),
          const SizedBox(height: 2),
          Text(label, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _EmptySaved extends StatelessWidget {
  final ThemeData theme;
  const _EmptySaved({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          const Icon(Icons.favorite_border, size: 40, color: AppColors.muted),
          const SizedBox(height: AppSpacing.sm),
          Text('No saved artworks yet', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text('Tap the heart on any artwork to save it here',
              textAlign: TextAlign.center, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isLast;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(icon, color: AppColors.textPrimary),
          title: Text(title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontSize: 15)),
          trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
          onTap: () {},
        ),
        if (!isLast) const Divider(height: 1),
      ],
    );
  }
}
