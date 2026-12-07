import 'dart:convert';

import 'package:betterdrink/services/streak_code.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('encodeStreakCode/decodeStreakCode round-trips a snapshot', () {
    final asOf = DateTime(2026, 1, 1, 12, 30);
    final code = encodeStreakCode(
      displayName: 'Alex',
      currentStreak: 5,
      bestStreak: 12,
      asOf: asOf,
    );
    final decoded = decodeStreakCode(code);

    expect(decoded, isNotNull);
    expect(decoded!.displayName, 'Alex');
    expect(decoded.currentStreak, 5);
    expect(decoded.bestStreak, 12);
    expect(decoded.asOf, asOf);
  });

  test('decodeStreakCode trims surrounding whitespace', () {
    final code = encodeStreakCode(
      displayName: 'Sam',
      currentStreak: 1,
      bestStreak: 1,
      asOf: DateTime(2026, 1, 1),
    );
    final decoded = decodeStreakCode('  $code\n');
    expect(decoded, isNotNull);
    expect(decoded!.displayName, 'Sam');
  });

  test('decodeStreakCode returns null for garbage input', () {
    expect(decodeStreakCode('not a real code'), isNull);
    expect(decodeStreakCode(''), isNull);
  });

  test('decodeStreakCode returns null for valid base64 that is not JSON', () {
    // Decodes to the plain text "hello world", not JSON.
    expect(decodeStreakCode('aGVsbG8gd29ybGQ='), isNull);
  });

  group('decodeStreakCode validates the payload', () {
    final now = DateTime(2026, 6, 1, 12);

    StreakSnapshot? decode({
      String name = 'Alex',
      int current = 3,
      int best = 7,
      DateTime? asOf,
    }) =>
        decodeStreakCode(
          encodeStreakCode(
            displayName: name,
            currentStreak: current,
            bestStreak: best,
            asOf: asOf ?? now,
          ),
          now: now,
        );

    test('accepts a normal code and trims the name', () {
      final snapshot = decode(name: '  Alex  ');
      expect(snapshot, isNotNull);
      expect(snapshot!.displayName, 'Alex');
    });

    test('counts an emoji as one character for the name limit', () {
      const family = '👨‍👩‍👧';
      expect(decode(name: 'A' * (maxStreakNameLength - 1) + family), isNotNull);
      expect(decode(name: 'A' * maxStreakNameLength + family), isNull);
    });

    test('rejects blank and over-long names', () {
      expect(decode(name: '   '), isNull);
      expect(decode(name: 'A' * (maxStreakNameLength + 1)), isNull);
    });

    test('rejects control, line-separator and bidi-override characters', () {
      for (final codeUnit in [0x00, 0x0A, 0x1B, 0x85, 0x2028, 0x202E, 0x2066]) {
        final name = 'Al${String.fromCharCode(codeUnit)}ex';
        expect(decode(name: name), isNull, reason: 'U+${codeUnit.toRadixString(16)}');
      }
    });

    test('rejects impossible streak values', () {
      expect(decode(current: -1, best: 7), isNull);
      expect(decode(current: 8, best: 7), isNull);
      expect(decode(current: 0, best: maxStreakDays + 1), isNull);
      expect(decode(current: maxStreakDays, best: maxStreakDays), isNotNull);
      expect(decode(current: 0, best: 0), isNotNull);
    });

    test('rejects asOf before 2020 or more than a day in the future', () {
      expect(decode(asOf: DateTime(2019, 12, 31)), isNull);
      expect(decode(asOf: now.add(const Duration(days: 2))), isNull);
      expect(decode(asOf: now.add(const Duration(hours: 23))), isNotNull);
    });

    test('rejects non-integer values', () {
      final code = base64Url.encode(utf8.encode(
        jsonEncode({'n': 'Alex', 'c': '3', 'b': 7, 't': now.millisecondsSinceEpoch}),
      ));
      expect(decodeStreakCode(code, now: now), isNull);
    });

    test('rejects oversized input without decoding it', () {
      expect(decodeStreakCode('A' * 5000, now: now), isNull);
    });
  });

  test('isValidStreakName matches what the export sheet may produce', () {
    expect(isValidStreakName('Sam'), isTrue);
    expect(isValidStreakName(''), isFalse);
    expect(isValidStreakName('A' * maxStreakNameLength), isTrue);
    expect(isValidStreakName('A' * (maxStreakNameLength + 1)), isFalse);
  });
}
