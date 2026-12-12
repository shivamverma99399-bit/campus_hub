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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../campushub/event_schedule_entry.dart' as _i5vbxxdq;

/// A college event or student opportunity stored in PostgreSQL.
abstract class CampusEventRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampusEventRecord._({
    this.id,
    required this.title,
    required this.organizingCollege,
    required this.city,
    required this.categorySlug,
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
    bool? isFeatured,
    bool? isTrending,
    bool? isSampleData,
    DateTime? createdAt,
  }) : isFeatured = isFeatured ?? false,
       isTrending = isTrending ?? false,
       isSampleData = isSampleData ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory CampusEventRecord({
    int? id,
    required String title,
    required String organizingCollege,
    required String city,
    required String categorySlug,
    required DateTime eventDate,
    required DateTime registrationDeadline,
    required String mode,
    required String venue,
    required String shortTagline,
    required String description,
    required String eligibility,
    required String prizeInfo,
    required List<_i5vbxxdq.EventScheduleEntry> schedule,
    required String registrationUrl,
    required int bannerSeed,
    bool? isFeatured,
    bool? isTrending,
    bool? isSampleData,
    DateTime? createdAt,
  }) = _CampusEventRecordImpl;

  factory CampusEventRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusEventRecord(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      organizingCollege: jsonSerialization['organizingCollege'] as String,
      city: jsonSerialization['city'] as String,
      categorySlug: jsonSerialization['categorySlug'] as String,
      eventDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['eventDate'],
      ),
      registrationDeadline: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['registrationDeadline'],
      ),
      mode: jsonSerialization['mode'] as String,
      venue: jsonSerialization['venue'] as String,
      shortTagline: jsonSerialization['shortTagline'] as String,
      description: jsonSerialization['description'] as String,
      eligibility: jsonSerialization['eligibility'] as String,
      prizeInfo: jsonSerialization['prizeInfo'] as String,
      schedule: _i7msjy56.Protocol()
          .deserialize<List<_i5vbxxdq.EventScheduleEntry>>(
            jsonSerialization['schedule'],
          ),
      registrationUrl: jsonSerialization['registrationUrl'] as String,
      bannerSeed: jsonSerialization['bannerSeed'] as int,
      isFeatured: jsonSerialization['isFeatured'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isFeatured']),
      isTrending: jsonSerialization['isTrending'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isTrending']),
      isSampleData: jsonSerialization['isSampleData'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSampleData']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String organizingCollege;

  String city;

  String categorySlug;

  DateTime eventDate;

  DateTime registrationDeadline;

  String mode;

  String venue;

  String shortTagline;

  String description;

  String eligibility;

  String prizeInfo;

  List<_i5vbxxdq.EventScheduleEntry> schedule;

  String registrationUrl;

  int bannerSeed;

  bool isFeatured;

  bool isTrending;

  bool isSampleData;

  DateTime createdAt;

  /// Returns a shallow copy of this [CampusEventRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusEventRecord copyWith({
    int? id,
    String? title,
    String? organizingCollege,
    String? city,
    String? categorySlug,
    DateTime? eventDate,
    DateTime? registrationDeadline,
    String? mode,
    String? venue,
    String? shortTagline,
    String? description,
    String? eligibility,
    String? prizeInfo,
    List<_i5vbxxdq.EventScheduleEntry>? schedule,
    String? registrationUrl,
    int? bannerSeed,
    bool? isFeatured,
    bool? isTrending,
    bool? isSampleData,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusEventRecord',
      if (id != null) 'id': id,
      'title': title,
      'organizingCollege': organizingCollege,
      'city': city,
      'categorySlug': categorySlug,
      'eventDate': eventDate.toJson(),
      'registrationDeadline': registrationDeadline.toJson(),
      'mode': mode,
      'venue': venue,
      'shortTagline': shortTagline,
      'description': description,
      'eligibility': eligibility,
      'prizeInfo': prizeInfo,
      'schedule': schedule.toJson(valueToJson: (v) => v.toJson()),
      'registrationUrl': registrationUrl,
      'bannerSeed': bannerSeed,
      'isFeatured': isFeatured,
      'isTrending': isTrending,
      'isSampleData': isSampleData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusEventRecord',
      if (id != null) 'id': id,
      'title': title,
      'organizingCollege': organizingCollege,
      'city': city,
      'categorySlug': categorySlug,
      'eventDate': eventDate.toJson(),
      'registrationDeadline': registrationDeadline.toJson(),
      'mode': mode,
      'venue': venue,
      'shortTagline': shortTagline,
      'description': description,
      'eligibility': eligibility,
      'prizeInfo': prizeInfo,
      'schedule': schedule.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'registrationUrl': registrationUrl,
      'bannerSeed': bannerSeed,
      'isFeatured': isFeatured,
      'isTrending': isTrending,
      'isSampleData': isSampleData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusEventRecordImpl extends CampusEventRecord {
  _CampusEventRecordImpl({
    int? id,
    required String title,
    required String organizingCollege,
    required String city,
    required String categorySlug,
    required DateTime eventDate,
    required DateTime registrationDeadline,
    required String mode,
    required String venue,
    required String shortTagline,
    required String description,
    required String eligibility,
    required String prizeInfo,
    required List<_i5vbxxdq.EventScheduleEntry> schedule,
    required String registrationUrl,
    required int bannerSeed,
    bool? isFeatured,
    bool? isTrending,
    bool? isSampleData,
    DateTime? createdAt,
  }) : super._(
         id: id,
         title: title,
         organizingCollege: organizingCollege,
         city: city,
         categorySlug: categorySlug,
         eventDate: eventDate,
         registrationDeadline: registrationDeadline,
         mode: mode,
         venue: venue,
         shortTagline: shortTagline,
         description: description,
         eligibility: eligibility,
         prizeInfo: prizeInfo,
         schedule: schedule,
         registrationUrl: registrationUrl,
         bannerSeed: bannerSeed,
         isFeatured: isFeatured,
         isTrending: isTrending,
         isSampleData: isSampleData,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CampusEventRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampusEventRecord copyWith({
    Object? id = _Undefined,
    String? title,
    String? organizingCollege,
    String? city,
    String? categorySlug,
    DateTime? eventDate,
    DateTime? registrationDeadline,
    String? mode,
    String? venue,
    String? shortTagline,
    String? description,
    String? eligibility,
    String? prizeInfo,
    List<_i5vbxxdq.EventScheduleEntry>? schedule,
    String? registrationUrl,
    int? bannerSeed,
    bool? isFeatured,
    bool? isTrending,
    bool? isSampleData,
    DateTime? createdAt,
  }) {
    return CampusEventRecord(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      organizingCollege: organizingCollege ?? this.organizingCollege,
      city: city ?? this.city,
      categorySlug: categorySlug ?? this.categorySlug,
      eventDate: eventDate ?? this.eventDate,
      registrationDeadline: registrationDeadline ?? this.registrationDeadline,
      mode: mode ?? this.mode,
      venue: venue ?? this.venue,
      shortTagline: shortTagline ?? this.shortTagline,
      description: description ?? this.description,
      eligibility: eligibility ?? this.eligibility,
      prizeInfo: prizeInfo ?? this.prizeInfo,
      schedule: schedule ?? this.schedule.map((e0) => e0.copyWith()).toList(),
      registrationUrl: registrationUrl ?? this.registrationUrl,
      bannerSeed: bannerSeed ?? this.bannerSeed,
      isFeatured: isFeatured ?? this.isFeatured,
      isTrending: isTrending ?? this.isTrending,
      isSampleData: isSampleData ?? this.isSampleData,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
