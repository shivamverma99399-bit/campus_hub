import 'package:serverpod/serverpod.dart';

/// Wraps the active [ValueEncoder] so [ColumnDateTime] values and UTC ISO-8601
/// timestamp strings use `+00:00` instead of a trailing `Z` when running on
/// PostgreSQL builds without populated `pg_timezone_abbrevs`.
class PostgresTimestampCompatEncoder implements ValueEncoder {
  PostgresTimestampCompatEncoder(this._inner);

  final ValueEncoder _inner;

  static final RegExp _isoUtcTimestamp = RegExp(
    r'^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?Z$',
  );

  /// Installs the compatibility wrapper once around the active [ValueEncoder].
  static void ensureInstalled() {
    final current = ValueEncoder.instance;
    if (current is PostgresTimestampCompatEncoder) return;
    ValueEncoder.set(PostgresTimestampCompatEncoder(current));
  }

  @override
  String convert(
    Object? input, {
    bool escapeStrings = true,
    bool hasDefaults = false,
  }) {
    if (input is DateTime) {
      return _inner.convert(
        _formatUtcForPostgres(input),
        escapeStrings: escapeStrings,
        hasDefaults: hasDefaults,
      );
    }
    if (input is String && _isoUtcTimestamp.hasMatch(input)) {
      return _inner.convert(
        '${input.substring(0, input.length - 1)}+00:00',
        escapeStrings: escapeStrings,
        hasDefaults: hasDefaults,
      );
    }
    return _inner.convert(
      input,
      escapeStrings: escapeStrings,
      hasDefaults: hasDefaults,
    );
  }

  @override
  String encodeColumnValue(
    Column column,
    dynamic value, {
    bool hasDefaults = false,
  }) {
    if (column is ColumnDateTime && value is String && value.endsWith('Z')) {
      return _inner.encodeColumnValue(
        column,
        '${value.substring(0, value.length - 1)}+00:00',
        hasDefaults: hasDefaults,
      );
    }
    return _inner.encodeColumnValue(
      column,
      value,
      hasDefaults: hasDefaults,
    );
  }

  @override
  String quoteTableName(String tableName) => _inner.quoteTableName(tableName);

  @override
  String? tryConvert(Object? input, {bool escapeStrings = false}) {
    if (input is DateTime) {
      return _inner.tryConvert(
        _formatUtcForPostgres(input),
        escapeStrings: escapeStrings,
      );
    }
    if (input is String && _isoUtcTimestamp.hasMatch(input)) {
      return _inner.tryConvert(
        '${input.substring(0, input.length - 1)}+00:00',
        escapeStrings: escapeStrings,
      );
    }
    return _inner.tryConvert(input, escapeStrings: escapeStrings);
  }

  String _formatUtcForPostgres(DateTime dt) {
    final iso = dt.toUtc().toIso8601String();
    return iso.endsWith('Z')
        ? '${iso.substring(0, iso.length - 1)}+00:00'
        : iso;
  }
}
