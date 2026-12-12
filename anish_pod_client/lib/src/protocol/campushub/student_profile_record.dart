/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:anish_pod_client/src/protocol/protocol.dart' as _i7msjy56;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Student profile metadata linked to a Serverpod AuthUser.
abstract class StudentProfileRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentProfileRecord._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.fullName,
    required this.collegeName,
    required this.degreeAndYear,
    required this.city,
    required this.email,
    required this.interests,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  factory StudentProfileRecord({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String fullName,
    required String collegeName,
    required String degreeAndYear,
    required String city,
    required String email,
    required List<String> interests,
    DateTime? updatedAt,
  }) = _StudentProfileRecordImpl;

  factory StudentProfileRecord.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StudentProfileRecord(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i7msjy56.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      fullName: jsonSerialization['fullName'] as String,
      collegeName: jsonSerialization['collegeName'] as String,
      degreeAndYear: jsonSerialization['degreeAndYear'] as String,
      city: jsonSerialization['city'] as String,
      email: jsonSerialization['email'] as String,
      interests: _i7msjy56.Protocol().deserialize<List<String>>(
        jsonSerialization['interests'],
      ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  String fullName;

  String collegeName;

  String degreeAndYear;

  String city;

  String email;

  List<String> interests;

  DateTime updatedAt;

  /// Returns a shallow copy of this [StudentProfileRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentProfileRecord copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedStudentProfileRecord$authUser(),
    String? fullName,
    String? collegeName,
    String? degreeAndYear,
    String? city,
    String? email,
    List<String>? interests,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentProfileRecord',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'collegeName': collegeName,
      'degreeAndYear': degreeAndYear,
      'city': city,
      'email': email,
      'interests': interests.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentProfileRecord',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'fullName': fullName,
      'collegeName': collegeName,
      'degreeAndYear': degreeAndYear,
      'city': city,
      'email': email,
      'interests': interests.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStudentProfileRecord$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedStudentProfileRecord$authUser();
}

class _StudentProfileRecordImpl extends StudentProfileRecord {
  _StudentProfileRecordImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String fullName,
    required String collegeName,
    required String degreeAndYear,
    required String city,
    required String email,
    required List<String> interests,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         fullName: fullName,
         collegeName: collegeName,
         degreeAndYear: degreeAndYear,
         city: city,
         email: email,
         interests: interests,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [StudentProfileRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentProfileRecord copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedStudentProfileRecord$authUser(),
    String? fullName,
    String? collegeName,
    String? degreeAndYear,
    String? city,
    String? email,
    List<String>? interests,
    DateTime? updatedAt,
  }) {
    return StudentProfileRecord(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      fullName: fullName ?? this.fullName,
      collegeName: collegeName ?? this.collegeName,
      degreeAndYear: degreeAndYear ?? this.degreeAndYear,
      city: city ?? this.city,
      email: email ?? this.email,
      interests: interests ?? this.interests.map((e0) => e0).toList(),
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
