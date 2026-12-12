// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/campus_event.dart';
import '../state/campus_hub_state.dart';
import '../theme/app_theme.dart';
import '../widgets/event_card.dart';
import '../widgets/responsive_container.dart';
import 'event_details_screen.dart';

/// Explore tab: live search + category, Online/Offline, and Upcoming filters.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.state,
  });

  final CampusHubState state;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.state.searchQuery);
    widget.state.addListener(_syncSearchText);
  }

  @override
  void dispose() {
    widget.state.removeListener(_syncSearchText);
    _searchController.dispose();
    super.dispose();
  }

  void _syncSearchText() {
    if (_searchController.text != widget.state.searchQuery) {
      _searchController.text = widget.state.searchQuery;
      _searchController.selection = TextSelection.collapsed(
        offset: _searchController.text.length,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, _) {
        final results = widget.state.filteredEvents;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: ResponsiveContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Explore Events',
                          style: theme.textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Filter by category, mode, and upcoming schedule',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          controller: _searchController,
                          onChanged: widget.state.setSearchQuery,
                          decoration: InputDecoration(
                            hintText: 'Search by event name, college, or city',
                            prefixIcon: const Icon(
                              Icons.search_rounded,
                              color: AppColors.inkMuted,
                            ),
                            suffixIcon: widget.state.searchQuery.isNotEmpty
                                ? IconButton(
                                    tooltip: 'Clear search',
                                    onPressed: () {
                                      _searchController.clear();
                                      widget.state.setSearchQuery('');
                                    },
                                    icon: const Icon(Icons.close_rounded),
                                  )
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Category chips
                  SizedBox(
                    height: 42,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        _FilterChipButton(
                          label: 'All Categories',
                          selected: widget.state.selectedCategory == null,
                          onTap: () => widget.state.setCategoryFilter(null),
                        ),
                        const SizedBox(width: 8),
                        for (final category in EventCategory.values) ...[
                          _FilterChipButton(
                            label: category.label,
                            icon: category.icon,
                            selected: widget.state.selectedCategory == category,
                            onTap: () => widget.state.setCategoryFilter(
                              widget.state.selectedCategory == category
                                  ? null
                                  : category,
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Mode + Upcoming filters
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _FilterChipButton(
                            label: 'All Modes',
                            selected: widget.state.selectedMode == null,
                            onTap: () => widget.state.setModeFilter(null),
                          ),
                          const SizedBox(width: 8),
                          _FilterChipButton(
                            label: 'Online',
                            icon: Icons.wifi_tethering_rounded,
                            selected:
                                widget.state.selectedMode == EventMode.online,
                            onTap: () => widget.state.setModeFilter(
                              widget.state.selectedMode == EventMode.online
                                  ? null
                                  : EventMode.online,
                            ),
                          ),
                          const SizedBox(width: 8),
                          _FilterChipButton(
                            label: 'Offline',
                            icon: Icons.location_on_outlined,
                            selected:
                                widget.state.selectedMode == EventMode.offline,
                            onTap: () => widget.state.setModeFilter(
                              widget.state.selectedMode == EventMode.offline
                                  ? null
                                  : EventMode.offline,
                            ),
                          ),
                          const SizedBox(width: 8),
                          _FilterChipButton(
                            label: 'Upcoming Only',
                            icon: Icons.event_available_rounded,
                            selected: widget.state.upcomingOnly,
                            onTap: () => widget.state.setUpcomingOnly(
                              !widget.state.upcomingOnly,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          results.length == 1
                              ? '1 opportunity found'
                              : '${results.length} opportunities found',
                          style: theme.textTheme.labelMedium,
                        ),
                        if (widget.state.hasActiveFilters)
                          TextButton(
                            onPressed: () {
                              _searchController.clear();
                              widget.state.resetFilters();
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.indigo,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text('Reset filters'),
                          ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: results.isEmpty
                        ? _EmptyExploreState(
                            onReset: () {
                              _searchController.clear();
                              widget.state.resetFilters();
                            },
                          )
                        : RefreshIndicator(
                            color: AppColors.indigo,
                            onRefresh: widget.state.refreshEvents,
                            child: ListView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                              children: [
                                ResponsiveEventGrid(
                                  children: results
                                      .map(
                                        (event) => EventCard(
                                          event: event,
                                          isBookmarked: widget.state
                                              .isBookmarked(event.id),
                                          onToggleBookmark: () => widget.state
                                              .toggleBookmark(event.id),
                                          onTap: () =>
                                              Navigator.of(context).push(
                                                MaterialPageRoute<void>(
                                                  builder: (_) =>
                                                      EventDetailsScreen(
                                                        event: event,
                                                        state: widget.state,
                                                      ),
                                                ),
                                              ),
                                        ),
                                      )
                                      .toList(),
                                ),
                              ],
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.indigo : AppColors.surface,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: selected ? AppColors.indigo : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 14,
                  color: selected ? Colors.white : AppColors.inkSecondary,
                ),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : AppColors.inkPrimary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyExploreState extends StatelessWidget {
  const _EmptyExploreState({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: AppColors.indigoSoft,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.search_off_rounded,
                color: AppColors.indigo,
                size: 28,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'No matching events',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 6),
            Text(
              'Try clearing your search query or switching category and mode filters.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onReset,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.indigo,
              ),
              child: const Text('Reset All Filters'),
            ),
          ],
        ),
      ),
    );
  }
}
