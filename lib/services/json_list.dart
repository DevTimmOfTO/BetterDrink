import 'dart:convert';

/// Decodes a list persisted as one JSON object string per entry (the shape
/// every `getStringList`-backed list in the app uses), passing each object
/// to [fromJson].
///
/// An entry that isn't valid JSON, isn't an object, or doesn't match what
/// [fromJson] expects is skipped instead of failing the whole list, so one
/// corrupt entry can't make all of a user's history disappear. Skipped
/// entries aren't written back, so they're gone after the list's next save.
List<T> decodeJsonList<T>(
  Iterable<String> raw,
  T Function(Map<String, dynamic> json) fromJson,
) {
  final result = <T>[];
  for (final entry in raw) {
    try {
      result.add(fromJson(jsonDecode(entry) as Map<String, dynamic>));
    } catch (_) {
      // Corrupt entry: skip it (see above).
    }
  }
  return result;
}
