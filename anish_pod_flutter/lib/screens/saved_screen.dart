// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../state/campus_hub_state.dart';
import '../theme/app_theme.dart';
import '../widgets/event_card.dart';
import '../widgets/responsive_container.dart';
import 'event_details_screen.dart';

/// Saved tab: lists all bookmarked events with instant unbookmark support.
class SavedScreen extends StatelessWidget {
  const SavedScreen({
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
        final saved = state.savedEvents;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: ResponsiveContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Saved Events',
                                style: theme.textTheme.headlineMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                saved.isEmpty
                                    ? 'Bookmark events to track deadlines in one place'
                                    : '${saved.length} bookmarked ${saved.length == 1 ? 'opportunity' : 'opportunities'}',
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: saved.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(28),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 60,
                                    height: 60,
                                    decoration: BoxDecoration(
                                      color: AppColors.indigoSoft,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: const Icon(
                                      Icons.bookmark_border_rounded,
                                      size: 30,
                                      color: AppColors.indigo,
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Text(
                                    'No saved events yet',
                                    style: theme.textTheme.headlineSmall,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Tap the bookmark icon on any hackathon, fest, or workshop to save it here.',
                                    textAlign: TextAlign.center,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 18),
                                  FilledButton.icon(
                                    onPressed: () => state.setActiveTab(1),
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.indigo,
                                    ),
                                    icon: const Icon(Icons.explore_outlined),
                                    label: const Text('Browse Events'),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : ListView(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                            children: [
                              ResponsiveEventGrid(
                                children: saved
                                    .map(
                                      (event) => EventCard(
                                        event: event,
                                        isBookmarked: true,
                                        onToggleBookmark: () =>
                                            state.toggleBookmark(event.id),
                                        onTap: () => Navigator.of(context).push(
                                          MaterialPageRoute<void>(
                                            builder: (_) => EventDetailsScreen(
                                              event: event,
                                              state: state,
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
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
