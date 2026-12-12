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

/// An event category supported by CampusHub.
abstract class EventCategoryItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventCategoryItem._({
    this.id,
    required this.slug,
    required this.name,
    required this.description,
    required this.sortOrder,
  });

  factory EventCategoryItem({
    int? id,
    required String slug,
    required String name,
    required String description,
    required int sortOrder,
  }) = _EventCategoryItemImpl;

  factory EventCategoryItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventCategoryItem(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      sortOrder: jsonSerialization['sortOrder'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// URL-safe identifier (e.g. hackathons, college-fests).
  String slug;

  /// Display name shown in UI filters and badges.
  String name;

  /// Short summary of opportunities in this category.
  String description;

  /// Display ordering index.
  int sortOrder;

  /// Returns a shallow copy of this [EventCategoryItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventCategoryItem copyWith({
    int? id,
    String? slug,
    String? name,
    String? description,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventCategoryItem',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventCategoryItem',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'sortOrder': sortOrder,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventCategoryItemImpl extends EventCategoryItem {
  _EventCategoryItemImpl({
    int? id,
    required String slug,
    required String name,
    required String description,
    required int sortOrder,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         description: description,
         sortOrder: sortOrder,
       );

  /// Returns a shallow copy of this [EventCategoryItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventCategoryItem copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    String? description,
    int? sortOrder,
  }) {
    return EventCategoryItem(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}
