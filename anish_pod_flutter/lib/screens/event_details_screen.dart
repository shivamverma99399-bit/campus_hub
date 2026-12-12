// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/campus_event.dart';
import '../state/campus_hub_state.dart';
import '../theme/app_theme.dart';
import '../utils/date_formatters.dart';
import '../widgets/category_pill.dart';
import '../widgets/event_banner.dart';
import '../widgets/responsive_container.dart';

/// Detailed view for a single CampusHub event.
class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({
    super.key,
    required this.event,
    required this.state,
  });

  final CampusEvent event;
  final CampusHubState state;

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  late CampusEvent _event = widget.event;

  @override
  void initState() {
    super.initState();
    _refreshDetails();
  }

  Future<void> _refreshDetails() async {
    final fresh = await widget.state.loadEventDetails(widget.event);
    if (!mounted) return;
    if (!identical(fresh, _event)) {
      setState(() {
        _event = fresh;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final event = _event;
    final state = widget.state;

    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final isBookmarked = state.isBookmarked(event.id);

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            title: const Text('Event Details'),
            actions: [
              IconButton(
                tooltip: isBookmarked ? 'Remove bookmark' : 'Save event',
                onPressed: () {
                  state.toggleBookmark(event.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isBookmarked
                            ? 'Removed from Saved events'
                            : 'Saved to your bookmarks',
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                icon: Icon(
                  isBookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: isBookmarked ? AppColors.indigo : AppColors.inkPrimary,
                ),
              ),
              const SizedBox(width: 6),
            ],
          ),
          body: ResponsiveContainer(
            maxWidth: 820,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 112),
              children: [
                EventBanner(
                  category: event.category,
                  mode: event.mode,
                  seed: event.bannerSeed,
                  collegeLabel: event.organizingCollege,
                  height: 180,
                  borderRadius: BorderRadius.circular(18),
                  isSampleData: event.isSampleData,
                ),
                if (event.isSampleData) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.sampleBadgeBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.info_outline_rounded,
                          size: 17,
                          color: AppColors.sampleBadgeInk,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Sample Event (MVP Preview): Seeded demo listing for testing CampusHub discovery flows.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 12.5,
                              color: AppColors.sampleBadgeInk,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    CategoryBadge(category: event.category),
                    _ModeBadge(mode: event.mode),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  event.title,
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  event.shortTagline,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppColors.inkSecondary,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Icon(
                      Icons.school_outlined,
                      size: 16,
                      color: AppColors.indigo,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Organized by ${event.organizingCollege} • ${event.city}',
                        style: theme.textTheme.labelLarge,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _FactsGrid(event: event),
                const SizedBox(height: 20),
                _SectionCard(
                  title: 'About This Opportunity',
                  icon: Icons.article_outlined,
                  child: Text(
                    event.description,
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 14),
                _SectionCard(
                  title: 'Eligibility',
                  icon: Icons.verified_user_outlined,
                  child: Text(
                    event.eligibility,
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 14),
                _SectionCard(
                  title: 'Prize & Recognition',
                  icon: Icons.emoji_events_outlined,
                  accentBorder: true,
                  child: Text(
                    event.prizeInfo,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.indigoDark,
                      height: 1.45,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                _SectionCard(
                  title: 'Event Schedule',
                  icon: Icons.schedule_rounded,
                  child: Column(
                    children: [
                      for (var i = 0; i < event.schedule.length; i++) ...[
                        _ScheduleRow(
                          item: event.schedule[i],
                          isLast: i == event.schedule.length - 1,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _SectionCard(
                  title: 'External Registration Link',
                  icon: Icons.link_rounded,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SelectableText(
                        event.registrationUrl,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.indigo,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: () => _copyRegistrationLink(context, event),
                        icon: const Icon(Icons.copy_rounded, size: 16),
                        label: const Text('Copy Registration URL'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: SafeArea(
              top: false,
              child: ResponsiveContainer(
                maxWidth: 820,
                shrinkWrapHeight: true,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Register before',
                            style: theme.textTheme.labelSmall,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            DateFormatters.shortDate(
                              event.registrationDeadline,
                            ),
                            style: theme.textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    FilledButton.icon(
                      onPressed: () => _openRegistrationDialog(context, event),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.indigo,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.open_in_new_rounded, size: 18),
                      label: const Text('External Registration'),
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

  Future<void> _copyRegistrationLink(
    BuildContext context,
    CampusEvent event,
  ) async {
    await Clipboard.setData(ClipboardData(text: event.registrationUrl));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registration link copied to clipboard')),
    );
  }

  void _openRegistrationDialog(BuildContext context, CampusEvent event) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('External Registration'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Registrations happen on the organizing college portal:',
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.surfaceMuted,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: SelectableText(
                event.registrationUrl,
                style: const TextStyle(
                  color: AppColors.indigo,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
          FilledButton.icon(
            onPressed: () async {
              Navigator.of(dialogContext).pop();
              await _copyRegistrationLink(context, event);
            },
            icon: const Icon(Icons.copy_rounded, size: 16),
            label: const Text('Copy Link'),
          ),
        ],
      ),
    );
  }
}

class _ModeBadge extends StatelessWidget {
  const _ModeBadge({required this.mode});

  final EventMode mode;

  @override
  Widget build(BuildContext context) {
    final isOnline = mode == EventMode.online;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isOnline ? AppColors.onlineGreenBg : AppColors.offlineAmberBg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isOnline
                ? Icons.wifi_tethering_rounded
                : Icons.location_on_outlined,
            size: 13,
            color: isOnline ? AppColors.onlineGreen : AppColors.offlineAmber,
          ),
          const SizedBox(width: 4),
          Text(
            mode.label,
            style: TextStyle(
              color: isOnline ? AppColors.onlineGreen : AppColors.offlineAmber,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _FactsGrid extends StatelessWidget {
  const _FactsGrid({required this.event});

  final CampusEvent event;

  @override
  Widget build(BuildContext context) {
    final facts = [
      (
        icon: Icons.calendar_today_rounded,
        label: 'Event Date',
        value: DateFormatters.shortDate(event.eventDate),
      ),
      (
        icon: Icons.hourglass_bottom_rounded,
        label: 'Reg. Deadline',
        value:
            '${DateFormatters.shortDate(event.registrationDeadline)} (${DateFormatters.deadlineCountdown(event.registrationDeadline)})',
      ),
      (
        icon: Icons.place_outlined,
        label: 'Venue / Format',
        value: '${event.mode.label} • ${event.venue}',
      ),
      (
        icon: Icons.category_outlined,
        label: 'Category',
        value: event.category.label,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final twoCol = constraints.maxWidth >= 560;
        final itemWidth = twoCol
            ? (constraints.maxWidth - 10) / 2
            : constraints.maxWidth;
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: facts
              .map(
                (fact) => SizedBox(
                  width: itemWidth,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: AppColors.indigoSoft,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            fact.icon,
                            size: 16,
                            color: AppColors.indigo,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                fact.label,
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                fact.value,
                                style: Theme.of(
                                  context,
                                ).textTheme.labelLarge?.copyWith(height: 1.3),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
    this.accentBorder = false,
  });

  final String title;
  final IconData icon;
  final Widget child;
  final bool accentBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: accentBorder
            ? AppColors.indigoSoft.withValues(alpha: 0.45)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: accentBorder ? AppColors.indigoBorder : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: AppColors.indigo),
              const SizedBox(width: 8),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _ScheduleRow extends StatelessWidget {
  const _ScheduleRow({
    required this.item,
    required this.isLast,
  });

  final EventScheduleItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 22,
            child: Column(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.only(top: 5),
                  decoration: const BoxDecoration(
                    color: AppColors.indigo,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: AppColors.indigoBorder,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.timeLabel,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: AppColors.indigo,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.title,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.detail,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
