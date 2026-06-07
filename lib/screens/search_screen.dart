import 'package:flutter/material.dart';

import '../data/app_state.dart';
import '../models/artwork.dart';
import '../theme/app_theme.dart';
import '../widgets/artwork_card.dart';

/// Search and filter artworks by title, artist or category.
class SearchScreen extends StatefulWidget {
  /// Optionally pre-select a category filter when navigated to from Home.
  final String? initialCategory;

  const SearchScreen({super.key, this.initialCategory});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  final Set<String> _selectedCategories = {};
  String _query = '';

  static const List<String> _filters = [
    'Painting',
    'Digital Art',
    'Photography',
    'Sculpture',
    'Abstract',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.initialCategory != null) {
      _selectedCategories.add(widget.initialCategory!);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
            final List<Artwork> results =
                state.search(_query, categories: _selectedCategories);
            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.lg,
                        AppSpacing.lg, AppSpacing.lg, AppSpacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Discover', style: theme.textTheme.headlineMedium),
                        const SizedBox(height: AppSpacing.md),
                        TextField(
                          controller: _controller,
                          onChanged: (value) => setState(() => _query = value),
                          decoration: InputDecoration(
                            hintText: 'Search artworks, artists, categories',
                            prefixIcon: const Icon(Icons.search,
                                color: AppColors.muted),
                            suffixIcon: _query.isEmpty
                                ? null
                                : IconButton(
                                    icon: const Icon(Icons.close,
                                        color: AppColors.muted),
                                    onPressed: () {
                                      _controller.clear();
                                      setState(() => _query = '');
                                    },
                                  ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              for (final filter in _filters)
                                Padding(
                                  padding:
                                      const EdgeInsets.only(right: AppSpacing.sm),
                                  child: FilterChip(
                                    label: Text(filter),
                                    selected:
                                        _selectedCategories.contains(filter),
                                    showCheckmark: false,
                                    labelStyle: TextStyle(
                                      color: _selectedCategories.contains(filter)
                                          ? AppColors.onPrimary
                                          : AppColors.textPrimary,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    onSelected: (selected) {
                                      setState(() {
                                        if (selected) {
                                          _selectedCategories.add(filter);
                                        } else {
                                          _selectedCategories.remove(filter);
                                        }
                                      });
                                    },
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text('${results.length} results',
                            style: theme.textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ),
                if (results.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: _EmptyResults(),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0,
                        AppSpacing.lg, AppSpacing.lg),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 240,
                        crossAxisSpacing: AppSpacing.md,
                        mainAxisSpacing: AppSpacing.md,
                        childAspectRatio: 0.62,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) =>
                            ArtworkGridTile(artwork: results[index]),
                        childCount: results.length,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _EmptyResults extends StatelessWidget {
  const _EmptyResults();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 56, color: AppColors.muted),
          const SizedBox(height: AppSpacing.md),
          Text('No artworks found',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text('Try a different search or filter',
              style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
