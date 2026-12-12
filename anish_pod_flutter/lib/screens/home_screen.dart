// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/campus_event.dart';
import '../state/campus_hub_state.dart';
import '../theme/app_theme.dart';
import '../widgets/campus_hub_brand.dart';
import '../widgets/category_pill.dart';
import '../widgets/event_card.dart';
import '../widgets/responsive_container.dart';
import 'event_details_screen.dart';

/// Home tab: CampusHub branding, greeting, search entry, featured events,
/// popular categories, trending hackathons, and upcoming events.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.state,
  });

  final CampusHubState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final featured = state.featuredEvents;
        final hackathons = state.trendingHackathons;
        final upcoming = state.upcomingEvents;
        final firstName = state.profile.fullName.split(' ').first;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: ResponsiveContainer(
              child: RefreshIndicator(
                color: AppColors.indigo,
                onRefresh: state.refreshEvents,
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const CampusHubBrand(),
                                IconButton.outlined(
                                  tooltip: 'Saved events',
                                  onPressed: () => state.setActiveTab(2),
                                  style: IconButton.styleFrom(
                                    side: const BorderSide(
                                      color: AppColors.border,
                                    ),
                                    backgroundColor: AppColors.surface,
                                  ),
                                  icon: Badge(
                                    isLabelVisible:
                                        state.savedEvents.isNotEmpty,
                                    label: Text('${state.savedEvents.length}'),
                                    backgroundColor: AppColors.indigo,
                                    child: const Icon(
                                      Icons.bookmark_outline_rounded,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            Text(
                              'Hey $firstName, ready for your next campus win?',
                              style: theme.textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Discover hackathons, fests, coding contests & workshops across colleges in one clean feed.',
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 16),
                            _SearchBarTrigger(
                              onTap: () => state.setActiveTab(1),
                              onSubmitted: (query) => state.openExploreWith(
                                query: query,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Featured Events
                    if (featured.isNotEmpty) ...[
                      SliverToBoxAdapter(
                        child: _SectionHeader(
                          title: 'Featured Events',
                          subtitle: 'Highlighted inter-college opportunities',
                          actionLabel: 'See all',
                          onAction: () => state.openExploreWith(),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: 332,
                          child: ListView.separated(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            scrollDirection: Axis.horizontal,
                            itemCount: featured.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: 14),
                            itemBuilder: (context, index) {
                              final event = featured[index];
                              return SizedBox(
                                width: 312,
                                child: EventCard(
                                  event: event,
                                  compact: true,
                                  isBookmarked: state.isBookmarked(event.id),
                                  onToggleBookmark: () =>
                                      state.toggleBookmark(event.id),
                                  onTap: () => _openDetails(context, event),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],

                    // Popular Categories (all 8 categories)
                    SliverToBoxAdapter(
                      child: _SectionHeader(
                        title: 'Popular Categories',
                        subtitle: 'Jump straight into your domain',
                        actionLabel: 'Explore',
                        onAction: () => state.openExploreWith(),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final crossAxisCount = constraints.maxWidth >= 720
                                ? 4
                                : 2;
                            return GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: EventCategory.values.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: crossAxisCount,
                                    crossAxisSpacing: 10,
                                    mainAxisSpacing: 10,
                                    mainAxisExtent: 64,
                                  ),
                              itemBuilder: (context, index) {
                                final category = EventCategory.values[index];
                                final count = state.allEvents
                                    .where((e) => e.category == category)
                                    .length;
                                return CategoryTile(
                                  category: category,
                                  eventCount: count,
                                  onTap: () => state.openExploreWith(
                                    category: category,
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),

                    // Trending Hackathons
                    if (hackathons.isNotEmpty) ...[
                      SliverToBoxAdapter(
                        child: _SectionHeader(
                          title: 'Trending Hackathons',
                          subtitle: 'High-signal sprints closing soon',
                          actionLabel: 'All hackathons',
                          onAction: () => state.openExploreWith(
                            category: EventCategory.hackathons,
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: ResponsiveEventGrid(
                            children: hackathons
                                .map(
                                  (event) => EventCard(
                                    event: event,
                                    isBookmarked: state.isBookmarked(event.id),
                                    onToggleBookmark: () =>
                                        state.toggleBookmark(event.id),
                                    onTap: () => _openDetails(context, event),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ],

                    // Upcoming Events
                    SliverToBoxAdapter(
                      child: _SectionHeader(
                        title: 'Upcoming Events',
                        subtitle: 'Sorted by nearest event date',
                        actionLabel: 'Filter',
                        onAction: () => state.openExploreWith(),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                        child: ResponsiveEventGrid(
                          children: upcoming
                              .take(4)
                              .map(
                                (event) => EventCard(
                                  event: event,
                                  isBookmarked: state.isBookmarked(event.id),
                                  onToggleBookmark: () =>
                                      state.toggleBookmark(event.id),
                                  onTap: () => _openDetails(context, event),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _openDetails(BuildContext context, CampusEvent event) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EventDetailsScreen(event: event, state: state),
      ),
    );
  }
}

class _SearchBarTrigger extends StatefulWidget {
  const _SearchBarTrigger({
    required this.onTap,
    required this.onSubmitted,
  });

  final VoidCallback onTap;
  final ValueChanged<String> onSubmitted;

  @override
  State<_SearchBarTrigger> createState() => _SearchBarTriggerState();
}

class _SearchBarTriggerState extends State<_SearchBarTrigger> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.inkPrimary.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 14),
          const Icon(Icons.search_rounded, color: AppColors.inkMuted, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _controller,
              onSubmitted: widget.onSubmitted,
              textInputAction: TextInputAction.search,
              decoration: const InputDecoration(
                hintText: 'Search hackathons, fests, colleges...',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: TextButton.icon(
              onPressed: () {
                if (_controller.text.trim().isNotEmpty) {
                  widget.onSubmitted(_controller.text.trim());
                } else {
                  widget.onTap();
                }
              },
              style: TextButton.styleFrom(
                backgroundColor: AppColors.indigoSoft,
                foregroundColor: AppColors.indigo,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(Icons.tune_rounded, size: 16),
              label: const Text(
                'Filters',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 2),
                Text(subtitle, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.indigo,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  actionLabel,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 2),
                const Icon(Icons.arrow_forward_rounded, size: 15),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
