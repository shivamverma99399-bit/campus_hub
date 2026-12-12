// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/campus_event.dart';
import '../theme/app_theme.dart';
import '../utils/date_formatters.dart';
import 'category_pill.dart';
import 'event_banner.dart';

/// Reusable CampusHub event card displaying:
/// - Event banner
/// - Event name
/// - Organizing college
/// - Event category
/// - Event date
/// - Online / Offline mode
/// - Registration deadline
class EventCard extends StatelessWidget {
  const EventCard({
    super.key,
    required this.event,
    required this.isBookmarked,
    required this.onToggleBookmark,
    required this.onTap,
    this.compact = false,
  });

  final CampusEvent event;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final countdown = DateFormatters.deadlineCountdown(
      event.registrationDeadline,
    );

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.inkPrimary.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              EventBanner(
                category: event.category,
                mode: event.mode,
                seed: event.bannerSeed,
                collegeLabel: event.organizingCollege,
                height: compact ? 114 : 128,
                isSampleData: event.isSampleData,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              CategoryBadge(category: event.category),
                              _ModeChip(mode: event.mode),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        _BookmarkButton(
                          isBookmarked: isBookmarked,
                          onPressed: onToggleBookmark,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      event.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleLarge?.copyWith(
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.school_outlined,
                          size: 14,
                          color: AppColors.inkMuted,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            '${event.organizingCollege} • ${event.city}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 12.5,
                              color: AppColors.inkSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _MetaItem(
                          icon: Icons.calendar_today_rounded,
                          label: DateFormatters.compactDate(event.eventDate),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.indigoSoft,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                compact
                                    ? 'Due ${DateFormatters.compactDate(event.registrationDeadline)} • $countdown'
                                    : 'Deadline: ${DateFormatters.compactDate(event.registrationDeadline)} ($countdown)',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.indigoDark,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModeChip extends StatelessWidget {
  const _ModeChip({required this.mode});

  final EventMode mode;

  @override
  Widget build(BuildContext context) {
    final isOnline = mode == EventMode.online;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isOnline ? AppColors.onlineGreenBg : AppColors.offlineAmberBg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        mode.label,
        style: TextStyle(
          color: isOnline ? AppColors.onlineGreen : AppColors.offlineAmber,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  const _MetaItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13.5, color: AppColors.inkMuted),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.inkSecondary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _BookmarkButton extends StatelessWidget {
  const _BookmarkButton({
    required this.isBookmarked,
    required this.onPressed,
  });

  final bool isBookmarked;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: isBookmarked ? AppColors.indigoSoft : AppColors.surfaceMuted,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isBookmarked ? AppColors.indigoBorder : Colors.transparent,
          ),
        ),
        child: Icon(
          isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
          size: 18,
          color: isBookmarked ? AppColors.indigo : AppColors.inkSecondary,
        ),
      ),
    );
  }
}
