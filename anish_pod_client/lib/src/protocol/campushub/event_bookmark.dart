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
import '../campushub/campus_event_record.dart' as _i1z2jlis;

/// A user's saved bookmark pointing to a CampusHub event.
abstract class EventBookmark
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventBookmark._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.eventId,
    this.event,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory EventBookmark({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int eventId,
    _i1z2jlis.CampusEventRecord? event,
    DateTime? createdAt,
  }) = _EventBookmarkImpl;

  factory EventBookmark.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventBookmark(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _i7msjy56.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      eventId: jsonSerialization['eventId'] as int,
      event: jsonSerialization['event'] == null
          ? null
          : _i7msjy56.Protocol().deserialize<_i1z2jlis.CampusEventRecord>(
              jsonSerialization['event'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  _iacc.AuthUser? authUser;

  int eventId;

  _i1z2jlis.CampusEventRecord? event;

  DateTime createdAt;

  /// Returns a shallow copy of this [EventBookmark]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventBookmark copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedEventBookmark$authUser(),
    int? eventId,
    _i1z2jlis.CampusEventRecord? event = const _UndefinedEventBookmark$event(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventBookmark',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'eventId': eventId,
      if (event != null) 'event': event?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventBookmark',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'eventId': eventId,
      if (event != null) 'event': event?.toJsonForProtocol(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedEventBookmark$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedEventBookmark$authUser();
}

class _UndefinedEventBookmark$event extends _isc.UndefinedSentinel
    implements _i1z2jlis.CampusEventRecord {
  const _UndefinedEventBookmark$event();
}

class _EventBookmarkImpl extends EventBookmark {
  _EventBookmarkImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required int eventId,
    _i1z2jlis.CampusEventRecord? event,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         eventId: eventId,
         event: event,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [EventBookmark]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventBookmark copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedEventBookmark$authUser(),
    int? eventId,
    _i1z2jlis.CampusEventRecord? event = const _UndefinedEventBookmark$event(),
    DateTime? createdAt,
  }) {
    return EventBookmark(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      eventId: eventId ?? this.eventId,
      event: event is _isc.UndefinedSentinel ? this.event?.copyWith() : event,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
