import 'package:anish_pod_server/src/campushub/postgres_timestamp_encoder.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given EventEndpoint', (sessionBuilder, endpoints) {
    test(
      'when calling listCategories then returns all 8 ordered categories',
      () async {
        final categories = await endpoints.event.listCategories(sessionBuilder);
        expect(categories, hasLength(8));
        expect(categories.first.slug, 'hackathons');
        expect(categories.last.slug, 'seminars');
      },
    );

    test(
      'when calling listEvents with search, category, and mode filters then returns matching sample events',
      () async {
        final allEvents = await endpoints.event.listEvents(
          sessionBuilder,
          upcomingOnly: true,
        );
        expect(allEvents, hasLength(10));
        expect(allEvents.every((e) => e.isSampleData), isTrue);

        final hackathons = await endpoints.event.listEvents(
          sessionBuilder,
          categorySlug: 'hackathons',
          mode: 'Online',
          upcomingOnly: true,
        );
        expect(hackathons, isNotEmpty);
        expect(
          hackathons.every(
            (e) => e.categorySlug == 'hackathons' && e.mode == 'Online',
          ),
          isTrue,
        );

        final searchResults = await endpoints.event.listEvents(
          sessionBuilder,
          searchQuery: 'BuildSprint',
          upcomingOnly: true,
        );
        expect(searchResults, hasLength(1));
        expect(searchResults.first.title, contains('BuildSprint 48H'));

        final detail = await endpoints.event.getEventById(
          sessionBuilder,
          searchResults.first.id!,
        );
        expect(detail, isNotNull);
        expect(detail!.schedule, isNotEmpty);
      },
    );
  });

  withServerpod('Given BookmarkEndpoint and ProfileEndpoint', (
    sessionBuilder,
    endpoints,
  ) {
    test(
      'when unauthenticated then bookmark and profile calls throw ServerpodUnauthenticatedException',
      () async {
        final unauthed = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.unauthenticated(),
        );

        await expectLater(
          endpoints.bookmark.listBookmarkedEventIds(unauthed),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
        await expectLater(
          endpoints.profile.getProfile(unauthed),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      },
    );

    test(
      'when authenticated then user can toggle bookmarks and update student profile',
      () async {
        final session = sessionBuilder.build();
        PostgresTimestampCompatEncoder.ensureInstalled();
        final authUser = await AuthUser.db.insertRow(
          session,
          AuthUser(scopeNames: {}),
        );
        final authed = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            authUser.id!.toString(),
            {},
          ),
        );

        final events = await endpoints.event.listEvents(
          authed,
          upcomingOnly: true,
        );
        final targetId = events.first.id!;

        final added = await endpoints.bookmark.toggleBookmark(authed, targetId);
        expect(added, isTrue);

        final ids = await endpoints.bookmark.listBookmarkedEventIds(authed);
        expect(ids, contains(targetId));

        final bookmarkedEvents = await endpoints.bookmark.listBookmarkedEvents(
          authed,
        );
        expect(bookmarkedEvents.map((e) => e.id), contains(targetId));

        final removed = await endpoints.bookmark.toggleBookmark(
          authed,
          targetId,
        );
        expect(removed, isFalse);
        expect(
          await endpoints.bookmark.listBookmarkedEventIds(authed),
          isEmpty,
        );

        final initialProfile = await endpoints.profile.getProfile(authed);
        expect(initialProfile.authUserId, authUser.id);

        final updatedProfile = await endpoints.profile.updateProfile(
          authed,
          fullName: 'Riya Sharma',
          collegeName: 'IIT Delhi',
          degreeAndYear: 'B.Tech EE • 2nd Year',
          city: 'New Delhi',
          interests: ['hackathons', 'seminars'],
        );
        expect(updatedProfile.fullName, 'Riya Sharma');
        expect(updatedProfile.collegeName, 'IIT Delhi');
        expect(updatedProfile.interests, ['hackathons', 'seminars']);
      },
    );
  });
}
