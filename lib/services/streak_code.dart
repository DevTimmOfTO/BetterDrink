import 'dart:convert';

import 'package:characters/characters.dart';

/// Decoded payload of a streak-share code — see [encodeStreakCode].
class StreakSnapshot {
  const StreakSnapshot({
    required this.displayName,
    required this.currentStreak,
    required this.bestStreak,
    required this.asOf,
  });

  final String displayName;
  final int currentStreak;
  final int bestStreak;
  final DateTime asOf;
}

/// Longest display name a streak code may carry, in user-perceived
/// characters (so an emoji counts as one). The export sheet's name field
/// uses the same limit, so every code it produces passes [decodeStreakCode].
const int maxStreakNameLength = 30;

/// Highest streak, in days, a code may claim. Far beyond any real streak;
/// it only catches codes that were edited by hand or garbled.
const int maxStreakDays = 10000;

/// Longer than any code [encodeStreakCode] produces for a valid name, so
/// huge pasted text is rejected before it's decoded.
const int _maxCodeLength = 2000;

/// No streak code predates the app, so an earlier `asOf` means the code
/// was tampered with.
final DateTime _earliestAsOf = DateTime(2020);

/// Control characters and line/paragraph separators break the name's layout;
/// bidi overrides and isolates can make it display as different text than
/// it contains.
final RegExp _forbiddenNameChars =
    RegExp(r'[\u0000-\u001F\u007F-\u009F\u2028\u2029\u202A-\u202E\u2066-\u2069]');

/// Whether [name] is acceptable as a streak-code display name: not blank,
/// at most [maxStreakNameLength] characters after trimming, and free of
/// the characters in [_forbiddenNameChars].
bool isValidStreakName(String name) {
  final trimmed = name.trim();
  return trimmed.isNotEmpty &&
      trimmed.characters.length <= maxStreakNameLength &&
      !_forbiddenNameChars.hasMatch(trimmed);
}

/// Packs a streak snapshot into a compact, copyable text code the user can
/// share through any channel outside the app (chat, SMS, ...). Purely
/// local encoding — nothing here makes a network call.
String encodeStreakCode({
  required String displayName,
  required int currentStreak,
  required int bestStreak,
  required DateTime asOf,
}) {
  final json = jsonEncode({
    'n': displayName,
    'c': currentStreak,
    'b': bestStreak,
    't': asOf.millisecondsSinceEpoch,
  });
  return base64Url.encode(utf8.encode(json));
}

/// Inverse of [encodeStreakCode]. Returns null — never throws — on
/// malformed input, so callers can show a friendly error instead of
/// crashing on a mistyped or garbled code.
///
/// Codes come from other people, so the payload is validated too: the name
/// must pass [isValidStreakName], streaks must satisfy
/// `0 <= current <= best <= maxStreakDays`, and `asOf` must lie between
/// 2020 and one day after [now] (defaults to the current time; the day
/// of slack covers clocks that are a little off).
StreakSnapshot? decodeStreakCode(String code, {DateTime? now}) {
  final trimmedCode = code.trim();
  if (trimmedCode.isEmpty || trimmedCode.length > _maxCodeLength) return null;
  try {
    final json = utf8.decode(base64Url.decode(trimmedCode));
    final decoded = jsonDecode(json) as Map<String, dynamic>;
    final name = (decoded['n'] as String).trim();
    final current = decoded['c'] as int;
    final best = decoded['b'] as int;
    final asOf = DateTime.fromMillisecondsSinceEpoch(decoded['t'] as int);
    final latestAsOf = (now ?? DateTime.now()).add(const Duration(days: 1));

    if (!isValidStreakName(name) ||
        current < 0 ||
        current > best ||
        best > maxStreakDays ||
        asOf.isBefore(_earliestAsOf) ||
        asOf.isAfter(latestAsOf)) {
      return null;
    }
    return StreakSnapshot(
      displayName: name,
      currentStreak: current,
      bestStreak: best,
      asOf: asOf,
    );
  } catch (_) {
    return null;
  }
}
