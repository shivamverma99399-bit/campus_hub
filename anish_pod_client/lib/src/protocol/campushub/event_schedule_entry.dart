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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A single timeline milestone inside a CampusHub event schedule.
abstract class EventScheduleEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventScheduleEntry._({
    required this.timeLabel,
    required this.title,
    required this.detail,
  });

  factory EventScheduleEntry({
    required String timeLabel,
    required String title,
    required String detail,
  }) = _EventScheduleEntryImpl;

  factory EventScheduleEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventScheduleEntry(
      timeLabel: jsonSerialization['timeLabel'] as String,
      title: jsonSerialization['title'] as String,
      detail: jsonSerialization['detail'] as String,
    );
  }

  String timeLabel;

  String title;

  String detail;

  /// Returns a shallow copy of this [EventScheduleEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventScheduleEntry copyWith({
    String? timeLabel,
    String? title,
    String? detail,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventScheduleEntry',
      'timeLabel': timeLabel,
      'title': title,
      'detail': detail,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventScheduleEntry',
      'timeLabel': timeLabel,
      'title': title,
      'detail': detail,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _EventScheduleEntryImpl extends EventScheduleEntry {
  _EventScheduleEntryImpl({
    required String timeLabel,
    required String title,
    required String detail,
  }) : super._(
         timeLabel: timeLabel,
         title: title,
         detail: detail,
       );

  /// Returns a shallow copy of this [EventScheduleEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventScheduleEntry copyWith({
    String? timeLabel,
    String? title,
    String? detail,
  }) {
    return EventScheduleEntry(
      timeLabel: timeLabel ?? this.timeLabel,
      title: title ?? this.title,
      detail: detail ?? this.detail,
    );
  }
}
