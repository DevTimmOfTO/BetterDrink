import 'dart:convert';

import 'package:betterdrink/models/friend_snapshot.dart';
import 'package:betterdrink/models/water_entry.dart';
import 'package:betterdrink/services/json_list.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final friend = FriendSnapshot(
    id: '1',
    displayName: 'Alex',
    currentStreak: 3,
    bestStreak: 7,
    importedAt: DateTime(2026, 1, 1),
  );

  test('decodes every valid entry in order', () {
    final raw = [friend, friend].map((f) => jsonEncode(f.toJson()));
    final decoded = decodeJsonList(raw, FriendSnapshot.fromJson);
    expect(decoded, hasLength(2));
    expect(decoded.first.displayName, 'Alex');
    expect(decoded.first.importedAt, DateTime(2026, 1, 1));
  });

  test('skips corrupt entries instead of failing the whole list', () {
    final valid = jsonEncode(friend.toJson());
    final raw = [
      valid,
      '{not json',
      '[1, 2, 3]', // valid JSON, but not an object
      '"just a string"',
      jsonEncode({'id': '2', 'displayName': 'Sam'}), // missing fields
      jsonEncode({...friend.toJson(), 'currentStreak': 'three'}), // wrong type
      valid,
    ];
    final decoded = decodeJsonList(raw, FriendSnapshot.fromJson);
    expect(decoded, hasLength(2));
    expect(decoded.every((f) => f.displayName == 'Alex'), isTrue);
  });

  test('returns an empty list when nothing is stored or nothing is valid', () {
    expect(decodeJsonList(const <String>[], WaterEntry.fromJson), isEmpty);
    expect(decodeJsonList(const ['', 'null'], WaterEntry.fromJson), isEmpty);
  });
}
