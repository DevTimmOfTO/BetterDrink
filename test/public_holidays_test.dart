import 'package:betterdrink/services/public_holidays.dart';
import 'package:flutter_test/flutter_test.dart';

List<String> _dates(List<PublicHoliday> holidays) => [
      for (final h in holidays)
        '${h.date.month.toString().padLeft(2, '0')}-${h.date.day.toString().padLeft(2, '0')}',
    ];

void main() {
  group('easterSunday', () {
    test('matches known dates', () {
      expect(easterSunday(2024), DateTime(2024, 3, 31));
      expect(easterSunday(2025), DateTime(2025, 4, 20));
      expect(easterSunday(2026), DateTime(2026, 4, 5));
      expect(easterSunday(2027), DateTime(2027, 3, 28));
      // Earliest and latest possible dates.
      expect(easterSunday(2285), DateTime(2285, 3, 22));
      expect(easterSunday(2038), DateTime(2038, 4, 25));
    });
  });

  group('Germany', () {
    test('without a state only has the nine nationwide holidays', () {
      final holidays = publicHolidays(2026, HolidayCountry.germany);
      expect(_dates(holidays), [
        '01-01', // Neujahr
        '04-03', // Karfreitag
        '04-06', // Ostermontag
        '05-01', // Tag der Arbeit
        '05-14', // Christi Himmelfahrt
        '05-25', // Pfingstmontag
        '10-03', // Tag der Deutschen Einheit
        '12-25',
        '12-26',
      ]);
      expect(holidays.any((h) => h.regionalOnly), isFalse);
    });

    test('Bavaria adds its regional holidays, marked as regional', () {
      final holidays = publicHolidays(2026, HolidayCountry.germany, region: 'BY');
      final regional = holidays.where((h) => h.regionalOnly).map((h) => h.localName);
      expect(regional, [
        'Heilige Drei Könige',
        'Fronleichnam',
        'Mariä Himmelfahrt',
        'Allerheiligen',
      ]);
      expect(holidays.length, 13);
    });

    test('Saxony has Buß- und Bettag on the Wednesday before 23 November', () {
      PublicHoliday repentance(int year) =>
          publicHolidays(year, HolidayCountry.germany, region: 'SN')
              .firstWhere((h) => h.localName == 'Buß- und Bettag');
      expect(repentance(2025).date, DateTime(2025, 11, 19));
      expect(repentance(2026).date, DateTime(2026, 11, 18));
      // 22 November itself is a Wednesday in 2028.
      expect(repentance(2028).date, DateTime(2028, 11, 22));
    });

    test('Berlin has International Women\'s Day, Hamburg does not', () {
      expect(holidayOn(DateTime(2026, 3, 8), HolidayCountry.germany, region: 'BE'),
          isNotNull);
      expect(holidayOn(DateTime(2026, 3, 8), HolidayCountry.germany, region: 'HH'),
          isNull);
    });
  });

  group('France', () {
    test('Alsace-Moselle adds Good Friday and St Stephen\'s Day', () {
      final metro = publicHolidays(2026, HolidayCountry.france, region: 'METRO');
      final alsace =
          publicHolidays(2026, HolidayCountry.france, region: 'ALSACE_MOSELLE');
      expect(metro.length, 11);
      expect(alsace.length, 13);
      expect(_dates(alsace), containsAll(['04-03', '12-26']));
      expect(_dates(metro), isNot(contains('12-26')));
    });
  });

  group('Netherlands', () {
    test('King\'s Day moves to 26 April when the 27th is a Sunday', () {
      PublicHoliday kingsDay(int year) => publicHolidays(year, HolidayCountry.netherlands)
          .firstWhere((h) => h.localName == 'Koningsdag');
      expect(kingsDay(2025).date, DateTime(2025, 4, 26)); // 27th is a Sunday
      expect(kingsDay(2026).date, DateTime(2026, 4, 27));
    });
  });

  group('holidayOn and upcomingHolidays', () {
    test('holidayOn ignores the time of day', () {
      final h = holidayOn(DateTime(2026, 12, 25, 18, 30), HolidayCountry.germany);
      expect(h?.englishName, 'Christmas Day');
    });

    test('upcomingHolidays includes today and continues into the next year', () {
      final next = upcomingHolidays(
        DateTime(2026, 12, 25, 12),
        HolidayCountry.germany,
        region: 'BY',
        count: 4,
      );
      expect(next.map((h) => h.date), [
        DateTime(2026, 12, 25),
        DateTime(2026, 12, 26),
        DateTime(2027, 1, 1),
        DateTime(2027, 1, 6),
      ]);
    });

    test('nameFor uses the local name only for that country\'s language', () {
      final h = holidayOn(DateTime(2026, 10, 3), HolidayCountry.germany)!;
      expect(h.nameFor(HolidayCountry.germany, 'de'), 'Tag der Deutschen Einheit');
      expect(h.nameFor(HolidayCountry.germany, 'fr'), 'German Unity Day');
    });
  });
}
