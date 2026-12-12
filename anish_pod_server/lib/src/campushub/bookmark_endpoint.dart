import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'postgres_timestamp_encoder.dart';

/// Authenticated per-user bookmark management for CampusHub events.
class BookmarkEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Lists all events bookmarked by the currently signed-in student.
  Future<List<CampusEventRecord>> listBookmarkedEvents(Session session) async {
    PostgresTimestampCompatEncoder.ensureInstalled();
    final authUserId = session.authenticated!.authUserId;
    final bookmarks = await EventBookmark.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      include: EventBookmark.include(
        event: CampusEventRecord.include(),
      ),
      orderBy: (t) => t.createdAt.desc(),
    );
    return bookmarks
        .map((bookmark) => bookmark.event)
        .whereType<CampusEventRecord>()
        .toList();
  }

  /// Returns only the event IDs bookmarked by the currently signed-in student.
  Future<List<int>> listBookmarkedEventIds(Session session) async {
    final authUserId = session.authenticated!.authUserId;
    final bookmarks = await EventBookmark.db.find(
      session,
      where: (t) => t.authUserId.equals(authUserId),
      orderBy: (t) => t.createdAt.desc(),
    );
    return bookmarks.map((bookmark) => bookmark.eventId).toList();
  }

  /// Toggles a bookmark for [eventId]. Returns `true` if now saved,
  /// or `false` if removed.
  Future<bool> toggleBookmark(Session session, int eventId) async {
    PostgresTimestampCompatEncoder.ensureInstalled();
    final authUserId = session.authenticated!.authUserId;

    final existing = await EventBookmark.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId) & t.eventId.equals(eventId),
    );

    if (existing != null) {
      await EventBookmark.db.deleteRow(session, existing);
      return false;
    }

    final event = await CampusEventRecord.db.findById(session, eventId);
    if (event == null) {
      throw ArgumentError('Event $eventId does not exist.');
    }

    await EventBookmark.db.insertRow(
      session,
      EventBookmark(
        authUserId: authUserId,
        eventId: eventId,
      ),
    );
    return true;
  }
}
