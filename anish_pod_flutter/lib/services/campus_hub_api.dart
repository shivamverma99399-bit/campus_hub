import 'package:anish_pod_client/anish_pod_client.dart';
import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../models/campus_event.dart';

/// Abstraction over CampusHub backend operations so UI state stays testable
/// both with a live Serverpod backend and in isolated widget tests.
abstract interface class CampusHubApi {
  ValueListenable<dynamic>? get authListenable;
  bool get isAuthenticated;

  Future<List<CampusEvent>> fetchEvents({
    String? searchQuery,
    String? categorySlug,
    String? mode,
    bool upcomingOnly = true,
  });

  Future<CampusEvent?> fetchEventById(int eventId);

  Future<List<int>> fetchBookmarkedEventIds();
  Future<bool> toggleBookmark(int eventId);

  Future<StudentProfile> fetchProfile();
  Future<StudentProfile> updateProfile(StudentProfile profile);

  Future<void> signOut();
}

/// Live Serverpod RPC implementation backed by [Client].
class ServerpodCampusHubApi implements CampusHubApi {
  ServerpodCampusHubApi(this.client);

  final Client client;

  @override
  ValueListenable<dynamic> get authListenable => client.auth.authInfoListenable;

  @override
  bool get isAuthenticated => client.auth.isAuthenticated;

  @override
  Future<List<CampusEvent>> fetchEvents({
    String? searchQuery,
    String? categorySlug,
    String? mode,
    bool upcomingOnly = true,
  }) async {
    final records = await client.event.listEvents(
      searchQuery: searchQuery,
      categorySlug: categorySlug,
      mode: mode,
      upcomingOnly: upcomingOnly,
    );
    return records.map(_mapEvent).toList(growable: false);
  }

  @override
  Future<CampusEvent?> fetchEventById(int eventId) async {
    final record = await client.event.getEventById(eventId);
    return record == null ? null : _mapEvent(record);
  }

  @override
  Future<List<int>> fetchBookmarkedEventIds() {
    return client.bookmark.listBookmarkedEventIds();
  }

  @override
  Future<bool> toggleBookmark(int eventId) {
    return client.bookmark.toggleBookmark(eventId);
  }

  @override
  Future<StudentProfile> fetchProfile() async {
    final record = await client.profile.getProfile();
    return _mapProfile(record);
  }

  @override
  Future<StudentProfile> updateProfile(StudentProfile profile) async {
    final record = await client.profile.updateProfile(
      fullName: profile.fullName,
      collegeName: profile.collegeName,
      degreeAndYear: profile.degreeAndYear,
      city: profile.city,
      interests: profile.interests.map((c) => c.slug).toList(growable: false),
    );
    return _mapProfile(record);
  }

  @override
  Future<void> signOut() async {
    await client.auth.signOutDevice();
  }

  CampusEvent _mapEvent(CampusEventRecord record) {
    return CampusEvent(
      id: record.id ?? 0,
      title: record.title,
      organizingCollege: record.organizingCollege,
      city: record.city,
      category: EventCategory.fromSlugOrName(record.categorySlug),
      eventDate: record.eventDate.toLocal(),
      registrationDeadline: record.registrationDeadline.toLocal(),
      mode: EventMode.fromString(record.mode),
      venue: record.venue,
      shortTagline: record.shortTagline,
      description: record.description,
      eligibility: record.eligibility,
      prizeInfo: record.prizeInfo,
      schedule: record.schedule
          .map(
            (s) => EventScheduleItem(
              timeLabel: s.timeLabel,
              title: s.title,
              detail: s.detail,
            ),
          )
          .toList(growable: false),
      registrationUrl: record.registrationUrl,
      bannerSeed: record.bannerSeed,
      isFeatured: record.isFeatured,
      isTrending: record.isTrending,
      isSampleData: record.isSampleData,
    );
  }

  StudentProfile _mapProfile(StudentProfileRecord record) {
    return StudentProfile(
      fullName: record.fullName,
      collegeName: record.collegeName,
      degreeAndYear: record.degreeAndYear,
      city: record.city,
      email: record.email,
      interests: record.interests
          .map(EventCategory.fromSlugOrName)
          .toList(growable: false),
    );
  }
}
