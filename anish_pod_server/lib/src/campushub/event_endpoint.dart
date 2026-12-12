import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'sample_seed_service.dart';

/// Public event discovery endpoint supporting search and multi-criteria filtering.
class EventEndpoint extends Endpoint {
  /// Returns all CampusHub event categories ordered by display priority.
  Future<List<EventCategoryItem>> listCategories(Session session) async {
    await SampleSeedService.ensureSeeded(session);
    return EventCategoryItem.db.find(
      session,
      orderBy: (t) => t.sortOrder,
    );
  }

  /// Returns events matching optional search query, category slug, delivery mode,
  /// and upcoming-only filter, sorted by nearest [CampusEventRecord.eventDate].
  Future<List<CampusEventRecord>> listEvents(
    Session session, {
    String? searchQuery,
    String? categorySlug,
    String? mode,
    bool upcomingOnly = true,
  }) async {
    await SampleSeedService.ensureSeeded(session);

    final trimmedQuery = searchQuery?.trim();
    final trimmedCategory = categorySlug?.trim();
    final trimmedMode = mode?.trim();
    final now = DateTime.now().toUtc();
    final startOfToday = DateTime.utc(now.year, now.month, now.day);

    return CampusEventRecord.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter = Constant.bool(true);

        if (upcomingOnly) {
          filter = filter & (t.eventDate >= startOfToday);
        }
        if (trimmedCategory != null && trimmedCategory.isNotEmpty) {
          filter = filter & t.categorySlug.equals(trimmedCategory);
        }
        if (trimmedMode != null && trimmedMode.isNotEmpty) {
          filter = filter & t.mode.ilike(trimmedMode);
        }
        if (trimmedQuery != null && trimmedQuery.isNotEmpty) {
          final pattern = '%$trimmedQuery%';
          filter =
              filter &
              (t.title.ilike(pattern) |
                  t.organizingCollege.ilike(pattern) |
                  t.city.ilike(pattern) |
                  t.shortTagline.ilike(pattern));
        }
        return filter;
      },
      orderBy: (t) => t.eventDate,
    );
  }

  /// Fetches a single event by its database [eventId].
  Future<CampusEventRecord?> getEventById(Session session, int eventId) async {
    await SampleSeedService.ensureSeeded(session);
    return CampusEventRecord.db.findById(session, eventId);
  }
}
