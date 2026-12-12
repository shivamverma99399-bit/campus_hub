import 'package:anish_pod/data/sample_events.dart';
import 'package:anish_pod/main.dart';
import 'package:anish_pod/models/campus_event.dart';
import 'package:anish_pod/services/campus_hub_api.dart';
import 'package:anish_pod/state/campus_hub_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeCampusHubApi implements CampusHubApi {
  _FakeCampusHubApi({required this.authenticated});

  final bool authenticated;
  final ValueNotifier<Object?> _authNotifier = ValueNotifier<Object?>(null);
  final List<CampusEvent> events = SampleEventsData.buildSampleEvents();
  final Set<int> remoteBookmarks = {2};
  StudentProfile remoteProfile = const StudentProfile(
    fullName: 'Remote Student',
    collegeName: 'IIT Madras (Synced)',
    degreeAndYear: 'B.Tech CS • 4th Year',
    city: 'Chennai',
    email: 'remote@student.edu',
    interests: [EventCategory.hackathons],
  );

  int fetchEventsCallCount = 0;

  @override
  ValueListenable<dynamic> get authListenable => _authNotifier;

  @override
  bool get isAuthenticated => authenticated;

  @override
  Future<List<CampusEvent>> fetchEvents({
    String? searchQuery,
    String? categorySlug,
    String? mode,
    bool upcomingOnly = true,
  }) async {
    fetchEventsCallCount++;
    return events
        .where((event) {
          if (categorySlug != null && event.category.slug != categorySlug) {
            return false;
          }
          if (mode != null && event.mode.label != mode) {
            return false;
          }
          if (searchQuery != null &&
              !event.title.toLowerCase().contains(searchQuery.toLowerCase())) {
            return false;
          }
          return true;
        })
        .toList(growable: false);
  }

  @override
  Future<CampusEvent?> fetchEventById(int eventId) async {
    for (final e in events) {
      if (e.id == eventId) return e;
    }
    return null;
  }

  @override
  Future<List<int>> fetchBookmarkedEventIds() async =>
      remoteBookmarks.toList(growable: false);

  @override
  Future<bool> toggleBookmark(int eventId) async {
    if (remoteBookmarks.contains(eventId)) {
      remoteBookmarks.remove(eventId);
      return false;
    }
    remoteBookmarks.add(eventId);
    return true;
  }

  @override
  Future<StudentProfile> fetchProfile() async => remoteProfile;

  @override
  Future<StudentProfile> updateProfile(StudentProfile profile) async {
    remoteProfile = profile;
    return remoteProfile;
  }

  @override
  Future<void> signOut() async {}
}

void main() {
  testWidgets(
    'CampusHub renders 4 tabs and navigates across Home, Explore, Saved, Profile',
    (WidgetTester tester) async {
      final state = CampusHubState();
      addTearDown(state.dispose);

      await tester.pumpWidget(CampusHubApp(state: state));
      await tester.pumpAndSettle();

      expect(find.text('CampusHub'), findsOneWidget);
      expect(find.text('Featured Events'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Popular Categories'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Popular Categories'), findsOneWidget);

      await tester.tap(find.text('Explore').last);
      await tester.pumpAndSettle();
      expect(find.text('Explore Events'), findsOneWidget);

      await tester.tap(find.text('Online').first);
      await tester.pumpAndSettle();
      for (final event in state.filteredEvents) {
        expect(event.mode, EventMode.online);
      }

      await tester.tap(find.text('Saved'));
      await tester.pumpAndSettle();
      expect(find.text('Saved Events'), findsOneWidget);

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      expect(find.text('Student Profile'), findsOneWidget);
      expect(
        find.textContaining('National Institute of Technology'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Tapping an event opens EventDetailsScreen with schedule and registration link',
    (WidgetTester tester) async {
      final state = CampusHubState();
      addTearDown(state.dispose);

      await tester.pumpWidget(CampusHubApp(state: state));
      await tester.pumpAndSettle();

      final eventTitle = find
          .text('BuildSprint 48H: Campus AI Hackathon')
          .first;
      await tester.ensureVisible(eventTitle);
      await tester.pumpAndSettle();
      await tester.tap(eventTitle);
      await tester.pumpAndSettle();

      expect(find.text('Event Details'), findsOneWidget);
      expect(find.text('BuildSprint 48H: Campus AI Hackathon'), findsOneWidget);

      final detailScroll = find.byType(Scrollable).last;
      await tester.scrollUntilVisible(
        find.text('About This Opportunity'),
        180,
        scrollable: detailScroll,
      );
      expect(find.text('About This Opportunity'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Eligibility'),
        180,
        scrollable: detailScroll,
      );
      expect(find.text('Eligibility'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Prize & Recognition'),
        180,
        scrollable: detailScroll,
      );
      expect(find.text('Prize & Recognition'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Event Schedule'),
        180,
        scrollable: detailScroll,
      );
      expect(find.text('Event Schedule'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('External Registration Link'),
        200,
        scrollable: detailScroll,
      );
      expect(find.text('External Registration Link'), findsOneWidget);
    },
  );

  test(
    'CampusHubState syncs events, bookmarks, and profile via CampusHubApi',
    () async {
      final api = _FakeCampusHubApi(authenticated: true);
      final state = CampusHubState(api: api);
      addTearDown(state.dispose);

      await state.initialize();

      expect(state.isSyncedWithServer, isTrue);
      expect(api.fetchEventsCallCount, greaterThanOrEqualTo(1));
      expect(state.profile.collegeName, 'IIT Madras (Synced)');
      expect(state.bookmarkedIds, {2});

      await state.toggleBookmark(1);
      expect(state.isBookmarked(1), isTrue);
      expect(api.remoteBookmarks, contains(1));

      await state.updateProfile(
        state.profile.copyWith(collegeName: 'IISc Bangalore'),
      );
      expect(api.remoteProfile.collegeName, 'IISc Bangalore');
    },
  );
}
