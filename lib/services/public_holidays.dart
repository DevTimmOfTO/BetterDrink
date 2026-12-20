/// Offline public-holiday rules. Every date is worked out on the device from
/// fixed dates and Easter, so the app needs no network access and no
/// calendar permission (see docs/ROADMAP.md, section 4c).
///
/// Only holidays that are days off by law across a whole region are listed.
/// Ones that apply in just some towns (e.g. the Augsburg peace festival)
/// are left out, since the app can't tell which town the user lives in.
library;

/// A country whose public holidays the app knows. [languageCode] is the
/// language of [PublicHoliday.localName], so the UI can show local names to
/// users of that language and English names to everyone else.
enum HolidayCountry {
  germany('de', _germanStates),
  france('fr', _frenchRegions),
  netherlands('nl', {});

  const HolidayCountry(this.languageCode, this.regionNames);

  final String languageCode;

  /// Region code to its name in the country's own language (proper nouns,
  /// so not translated). Empty when the country has no regional holidays.
  final Map<String, String> regionNames;

  List<String> get regions => regionNames.keys.toList();
}

const Map<String, String> _germanStates = {
  'BW': 'Baden-Württemberg',
  'BY': 'Bayern',
  'BE': 'Berlin',
  'BB': 'Brandenburg',
  'HB': 'Bremen',
  'HH': 'Hamburg',
  'HE': 'Hessen',
  'MV': 'Mecklenburg-Vorpommern',
  'NI': 'Niedersachsen',
  'NW': 'Nordrhein-Westfalen',
  'RP': 'Rheinland-Pfalz',
  'SL': 'Saarland',
  'SN': 'Sachsen',
  'ST': 'Sachsen-Anhalt',
  'SH': 'Schleswig-Holstein',
  'TH': 'Thüringen',
};

const Map<String, String> _frenchRegions = {
  'METRO': 'France métropolitaine',
  'ALSACE_MOSELLE': 'Alsace-Moselle',
};

/// One holiday on one date. [regionalOnly] is true when it doesn't apply
/// in the whole country, which the UI marks with a badge.
class PublicHoliday {
  const PublicHoliday({
    required this.date,
    required this.localName,
    required this.englishName,
    this.regionalOnly = false,
  });

  final DateTime date;
  final String localName;
  final String englishName;
  final bool regionalOnly;

  /// [localName] for users of [country]'s language, otherwise English.
  String nameFor(HolidayCountry country, String languageCode) =>
      languageCode == country.languageCode ? localName : englishName;

  @override
  String toString() => '$date $englishName';
}

/// Easter Sunday in the Gregorian calendar (the "anonymous Gregorian
/// algorithm", also known as Meeus/Jones/Butcher).
DateTime easterSunday(int year) {
  final a = year % 19;
  final b = year ~/ 100;
  final c = year % 100;
  final d = b ~/ 4;
  final e = b % 4;
  final f = (b + 8) ~/ 25;
  final g = (b - f + 1) ~/ 3;
  final h = (19 * a + b - d - g + 15) % 30;
  final i = c ~/ 4;
  final k = c % 4;
  final l = (32 + 2 * e + 2 * i - h - k) % 7;
  final m = (a + 11 * h + 22 * l) ~/ 451;
  final month = (h + l - 7 * m + 114) ~/ 31;
  final day = (h + l - 7 * m + 114) % 31 + 1;
  return DateTime(year, month, day);
}

/// All public holidays of [year] for [country] and [region], sorted by
/// date. With a null [region] only nationwide holidays are returned.
List<PublicHoliday> publicHolidays(
  int year,
  HolidayCountry country, {
  String? region,
}) {
  final holidays = switch (country) {
    HolidayCountry.germany => _germany(year, region),
    HolidayCountry.france => _france(year, region),
    HolidayCountry.netherlands => _netherlands(year),
  };
  return holidays..sort((a, b) => a.date.compareTo(b.date));
}

/// The holiday on [date], or null if it's an ordinary day.
PublicHoliday? holidayOn(DateTime date, HolidayCountry country, {String? region}) {
  for (final h in publicHolidays(date.year, country, region: region)) {
    if (h.date.month == date.month && h.date.day == date.day) return h;
  }
  return null;
}

/// The next [count] holidays on or after [from], looking into the next
/// year when needed.
List<PublicHoliday> upcomingHolidays(
  DateTime from,
  HolidayCountry country, {
  String? region,
  int count = 3,
}) {
  final today = DateTime(from.year, from.month, from.day);
  return [
    ...publicHolidays(from.year, country, region: region),
    ...publicHolidays(from.year + 1, country, region: region),
  ].where((h) => !h.date.isBefore(today)).take(count).toList();
}

DateTime _offset(DateTime date, int days) =>
    DateTime(date.year, date.month, date.day + days);

List<PublicHoliday> _germany(int year, String? state) {
  final easter = easterSunday(year);
  bool inState(Set<String> states) => state != null && states.contains(state);

  PublicHoliday national(DateTime date, String local, String english) =>
      PublicHoliday(date: date, localName: local, englishName: english);
  PublicHoliday regional(DateTime date, String local, String english) =>
      PublicHoliday(date: date, localName: local, englishName: english, regionalOnly: true);

  // Buß- und Bettag: the Wednesday before 23 November.
  var repentance = DateTime(year, 11, 22);
  while (repentance.weekday != DateTime.wednesday) {
    repentance = _offset(repentance, -1);
  }

  return [
    national(DateTime(year, 1, 1), 'Neujahr', "New Year's Day"),
    if (inState({'BW', 'BY', 'ST'}))
      regional(DateTime(year, 1, 6), 'Heilige Drei Könige', 'Epiphany'),
    if (inState({'BE', 'MV'}))
      regional(DateTime(year, 3, 8), 'Internationaler Frauentag', "International Women's Day"),
    national(_offset(easter, -2), 'Karfreitag', 'Good Friday'),
    if (inState({'BB'})) regional(easter, 'Ostersonntag', 'Easter Sunday'),
    national(_offset(easter, 1), 'Ostermontag', 'Easter Monday'),
    national(DateTime(year, 5, 1), 'Tag der Arbeit', 'Labour Day'),
    national(_offset(easter, 39), 'Christi Himmelfahrt', 'Ascension Day'),
    if (inState({'BB'})) regional(_offset(easter, 49), 'Pfingstsonntag', 'Whit Sunday'),
    national(_offset(easter, 50), 'Pfingstmontag', 'Whit Monday'),
    if (inState({'BW', 'BY', 'HE', 'NW', 'RP', 'SL'}))
      regional(_offset(easter, 60), 'Fronleichnam', 'Corpus Christi'),
    // In Bavaria only in municipalities with a mostly Catholic population,
    // which is most of them, so it's included for the whole state.
    if (inState({'BY', 'SL'}))
      regional(DateTime(year, 8, 15), 'Mariä Himmelfahrt', 'Assumption Day'),
    if (inState({'TH'}))
      regional(DateTime(year, 9, 20), 'Weltkindertag', "World Children's Day"),
    national(DateTime(year, 10, 3), 'Tag der Deutschen Einheit', 'German Unity Day'),
    if (inState({'BB', 'HB', 'HH', 'MV', 'NI', 'SN', 'ST', 'SH', 'TH'}))
      regional(DateTime(year, 10, 31), 'Reformationstag', 'Reformation Day'),
    if (inState({'BW', 'BY', 'NW', 'RP', 'SL'}))
      regional(DateTime(year, 11, 1), 'Allerheiligen', "All Saints' Day"),
    if (inState({'SN'}))
      regional(repentance, 'Buß- und Bettag', 'Day of Repentance and Prayer'),
    national(DateTime(year, 12, 25), '1. Weihnachtstag', 'Christmas Day'),
    national(DateTime(year, 12, 26), '2. Weihnachtstag', 'Second day of Christmas'),
  ];
}

List<PublicHoliday> _france(int year, String? region) {
  final easter = easterSunday(year);
  final alsaceMoselle = region == 'ALSACE_MOSELLE';

  PublicHoliday national(DateTime date, String local, String english) =>
      PublicHoliday(date: date, localName: local, englishName: english);
  PublicHoliday regional(DateTime date, String local, String english) =>
      PublicHoliday(date: date, localName: local, englishName: english, regionalOnly: true);

  return [
    national(DateTime(year, 1, 1), "Jour de l'an", "New Year's Day"),
    if (alsaceMoselle) regional(_offset(easter, -2), 'Vendredi saint', 'Good Friday'),
    national(_offset(easter, 1), 'Lundi de Pâques', 'Easter Monday'),
    national(DateTime(year, 5, 1), 'Fête du Travail', 'Labour Day'),
    national(DateTime(year, 5, 8), 'Victoire 1945', 'Victory in Europe Day'),
    national(_offset(easter, 39), 'Ascension', 'Ascension Day'),
    national(_offset(easter, 50), 'Lundi de Pentecôte', 'Whit Monday'),
    national(DateTime(year, 7, 14), 'Fête nationale', 'Bastille Day'),
    national(DateTime(year, 8, 15), 'Assomption', 'Assumption Day'),
    national(DateTime(year, 11, 1), 'Toussaint', "All Saints' Day"),
    national(DateTime(year, 11, 11), 'Armistice 1918', 'Armistice Day'),
    national(DateTime(year, 12, 25), 'Noël', 'Christmas Day'),
    if (alsaceMoselle) regional(DateTime(year, 12, 26), 'Saint-Étienne', "St Stephen's Day"),
  ];
}

List<PublicHoliday> _netherlands(int year) {
  final easter = easterSunday(year);

  // King's Day moves to the 26th when the 27th is a Sunday.
  var kingsDay = DateTime(year, 4, 27);
  if (kingsDay.weekday == DateTime.sunday) kingsDay = DateTime(year, 4, 26);

  PublicHoliday national(DateTime date, String local, String english) =>
      PublicHoliday(date: date, localName: local, englishName: english);

  return [
    national(DateTime(year, 1, 1), 'Nieuwjaarsdag', "New Year's Day"),
    national(easter, 'Eerste Paasdag', 'Easter Sunday'),
    national(_offset(easter, 1), 'Tweede Paasdag', 'Easter Monday'),
    national(kingsDay, 'Koningsdag', "King's Day"),
    national(DateTime(year, 5, 5), 'Bevrijdingsdag', 'Liberation Day'),
    national(_offset(easter, 39), 'Hemelvaartsdag', 'Ascension Day'),
    national(_offset(easter, 49), 'Eerste Pinksterdag', 'Whit Sunday'),
    national(_offset(easter, 50), 'Tweede Pinksterdag', 'Whit Monday'),
    national(DateTime(year, 12, 25), 'Eerste Kerstdag', 'Christmas Day'),
    national(DateTime(year, 12, 26), 'Tweede Kerstdag', 'Second day of Christmas'),
  ];
}
