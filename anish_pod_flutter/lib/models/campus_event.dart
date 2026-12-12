// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// All eight core CampusHub event categories.
enum EventCategory {
  hackathons(
    slug: 'hackathons',
    label: 'Hackathons',
    shortLabel: 'Hackathons',
    icon: Icons.terminal_rounded,
    accent: Color(0xFF4F46E5),
    tint: Color(0xFFEEF2FF),
  ),
  collegeFests(
    slug: 'college-fests',
    label: 'College Fests',
    shortLabel: 'Fests',
    icon: Icons.celebration_rounded,
    accent: Color(0xFF7C3AED),
    tint: Color(0xFFF5F3FF),
  ),
  codingCompetitions(
    slug: 'coding-competitions',
    label: 'Coding Competitions',
    shortLabel: 'Coding',
    icon: Icons.code_rounded,
    accent: Color(0xFF2563EB),
    tint: Color(0xFFEFF6FF),
  ),
  workshops(
    slug: 'workshops',
    label: 'Workshops',
    shortLabel: 'Workshops',
    icon: Icons.build_circle_outlined,
    accent: Color(0xFF0D9488),
    tint: Color(0xFFF0FDFA),
  ),
  technicalEvents(
    slug: 'technical-events',
    label: 'Technical Events',
    shortLabel: 'Tech Events',
    icon: Icons.memory_rounded,
    accent: Color(0xFF4338CA),
    tint: Color(0xFFE0E7FF),
  ),
  culturalEvents(
    slug: 'cultural-events',
    label: 'Cultural Events',
    shortLabel: 'Cultural',
    icon: Icons.palette_outlined,
    accent: Color(0xFFDB2777),
    tint: Color(0xFFFDF2F8),
  ),
  sportsEvents(
    slug: 'sports-events',
    label: 'Sports Events',
    shortLabel: 'Sports',
    icon: Icons.emoji_events_outlined,
    accent: Color(0xFFD97706),
    tint: Color(0xFFFFFBEB),
  ),
  seminars(
    slug: 'seminars',
    label: 'Seminars',
    shortLabel: 'Seminars',
    icon: Icons.campaign_outlined,
    accent: Color(0xFF0284C7),
    tint: Color(0xFFF0F9FF),
  );

  const EventCategory({
    required this.slug,
    required this.label,
    required this.shortLabel,
    required this.icon,
    required this.accent,
    required this.tint,
  });

  final String slug;
  final String label;
  final String shortLabel;
  final IconData icon;
  final Color accent;
  final Color tint;

  static EventCategory fromSlugOrName(String value) {
    final normalized = value.trim().toLowerCase();
    for (final category in EventCategory.values) {
      if (category.slug == normalized ||
          category.label.toLowerCase() == normalized) {
        return category;
      }
    }
    return EventCategory.technicalEvents;
  }
}

/// Delivery format for a campus event.
enum EventMode {
  online('Online'),
  offline('Offline');

  const EventMode(this.label);
  final String label;

  static EventMode fromString(String value) {
    return value.trim().toLowerCase() == 'online'
        ? EventMode.online
        : EventMode.offline;
  }
}

/// Structured item in an event's schedule.
class EventScheduleItem {
  const EventScheduleItem({
    required this.timeLabel,
    required this.title,
    required this.detail,
  });

  final String timeLabel;
  final String title;
  final String detail;
}

/// Core UI model representing a college event or opportunity.
class CampusEvent {
  const CampusEvent({
    required this.id,
    required this.title,
    required this.organizingCollege,
    required this.city,
    required this.category,
    required this.eventDate,
    required this.registrationDeadline,
    required this.mode,
    required this.venue,
    required this.shortTagline,
    required this.description,
    required this.eligibility,
    required this.prizeInfo,
    required this.schedule,
    required this.registrationUrl,
    required this.bannerSeed,
    this.isFeatured = false,
    this.isTrending = false,
    this.isSampleData = true,
  });

  final int id;
  final String title;
  final String organizingCollege;
  final String city;
  final EventCategory category;
  final DateTime eventDate;
  final DateTime registrationDeadline;
  final EventMode mode;
  final String venue;
  final String shortTagline;
  final String description;
  final String eligibility;
  final String prizeInfo;
  final List<EventScheduleItem> schedule;
  final String registrationUrl;
  final int bannerSeed;
  final bool isFeatured;
  final bool isTrending;
  final bool isSampleData;

  /// Returns true when the event has not happened yet relative to [now].
  bool isUpcomingAt(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    final eventDay = DateTime(eventDate.year, eventDate.month, eventDate.day);
    return !eventDay.isBefore(today);
  }
}

/// Student profile displayed and edited in the Profile tab.
class StudentProfile {
  const StudentProfile({
    required this.fullName,
    required this.collegeName,
    required this.degreeAndYear,
    required this.city,
    required this.email,
    required this.interests,
  });

  final String fullName;
  final String collegeName;
  final String degreeAndYear;
  final String city;
  final String email;
  final List<EventCategory> interests;

  String get initials {
    final parts = fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'CH';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  StudentProfile copyWith({
    String? fullName,
    String? collegeName,
    String? degreeAndYear,
    String? city,
    String? email,
    List<EventCategory>? interests,
  }) {
    return StudentProfile(
      fullName: fullName ?? this.fullName,
      collegeName: collegeName ?? this.collegeName,
      degreeAndYear: degreeAndYear ?? this.degreeAndYear,
      city: city ?? this.city,
      email: email ?? this.email,
      interests: interests ?? this.interests,
    );
  }
}
