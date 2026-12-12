import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';
import 'postgres_timestamp_encoder.dart';

/// Authenticated student profile management endpoint.
class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Returns the signed-in student's profile, creating a default record on
  /// first access using their Serverpod auth identity.
  Future<StudentProfileRecord> getProfile(Session session) async {
    PostgresTimestampCompatEncoder.ensureInstalled();
    final authUserId = session.authenticated!.authUserId;
    final existing = await StudentProfileRecord.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null) {
      return existing;
    }

    UserProfileModel? authProfile;
    try {
      authProfile = await session.authenticated?.userProfile(session);
    } catch (_) {
      // AuthServices may not be initialized in standalone test sessions.
    }
    final created = StudentProfileRecord(
      authUserId: authUserId,
      fullName: authProfile?.fullName ?? 'CampusHub Student',
      collegeName: 'Set your college name',
      degreeAndYear: 'Undergraduate',
      city: 'India',
      email: authProfile?.email ?? '',
      interests: const ['hackathons', 'workshops'],
    );
    return StudentProfileRecord.db.insertRow(session, created);
  }

  /// Updates the signed-in student's CampusHub profile fields.
  Future<StudentProfileRecord> updateProfile(
    Session session, {
    required String fullName,
    required String collegeName,
    required String degreeAndYear,
    required String city,
    required List<String> interests,
  }) async {
    PostgresTimestampCompatEncoder.ensureInstalled();
    final current = await getProfile(session);
    final nextName = fullName.trim().isEmpty
        ? current.fullName
        : fullName.trim();
    final nextCollege = collegeName.trim().isEmpty
        ? current.collegeName
        : collegeName.trim();
    final nextDegree = degreeAndYear.trim().isEmpty
        ? current.degreeAndYear
        : degreeAndYear.trim();
    final nextCity = city.trim().isEmpty ? current.city : city.trim();

    await StudentProfileRecord.db.updateById(
      session,
      current.id!,
      columnValues: (t) => [
        t.fullName(nextName),
        t.collegeName(nextCollege),
        t.degreeAndYear(nextDegree),
        t.city(nextCity),
        t.interests(interests),
      ],
    );
    await session.db.unsafeExecute(
      'UPDATE "student_profile" SET "updatedAt" = CURRENT_TIMESTAMP WHERE "id" = @id',
      parameters: QueryParameters.named({'id': current.id!}),
    );
    return (await StudentProfileRecord.db.findById(session, current.id!))!;
  }
}
