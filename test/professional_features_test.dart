import 'package:flutter_test/flutter_test.dart';
import 'package:jyotish/jyotish.dart';
import 'package:path/path.dart' as p;

void main() {
  setUpAll(() async {
    final jyotish = Jyotish();
    await jyotish.initialize(ephemerisPath: p.absolute('ephe'));
  });

  group('Tradition presets & HouseSystemType', () {
    test('CalculationFlags.jhora() configures True Pushya + True Node', () {
      final flags = CalculationFlags.jhora();
      expect(flags.system, equals(AstrologicalSystem.traditional));
      expect(flags.siderealMode, equals(SiderealMode.truePushya));
      expect(flags.nodeType, equals(NodeType.trueNode));
    });

    test('CalculationFlags.bvRaman() configures Raman + Mean Node', () {
      final flags = CalculationFlags.bvRaman();
      expect(flags.system, equals(AstrologicalSystem.traditional));
      expect(flags.siderealMode, equals(SiderealMode.raman));
      expect(flags.nodeType, equals(NodeType.meanNode));
    });

    test('HouseSystemType exposes expected Swiss Ephemeris codes', () {
      expect(HouseSystemType.wholeSign.code, equals('W'));
      expect(HouseSystemType.placidus.code, equals('P'));
      expect(HouseSystemType.porphyrius.code, equals('O'));
      expect(HouseSystemType.equal.code, equals('E'));
    });
  });

  group('DashaYearType & Shoola/Drig Dashas', () {
    late VedicChart chart;
    final dashaService = DashaService();

    setUpAll(() async {
      chart = await Jyotish().calculateVedicChart(
        dateTime: DateTime.utc(1995, 8, 20, 5, 0),
        location: const GeographicLocation(
          latitude: 28.6139,
          longitude: 77.2090,
          timezone: 'Asia/Kolkata',
        ),
      );
    });

    test('DashaYearType scales Mahadasha durations consistently', () {
      final moonLon = chart.planets[Planet.moon]!.longitude;
      final julianRes = dashaService.calculateVimshottariDasha(
        moonLongitude: moonLon,
        birthDateTime: chart.dateTime,
        yearType: DashaYearType.julian,
      );
      final savanaRes = dashaService.calculateVimshottariDasha(
        moonLongitude: moonLon,
        birthDateTime: chart.dateTime,
        yearType: DashaYearType.savana,
      );

      // Savana (360d) second mahadasha should be shorter than Julian (365.25d)
      expect(
        savanaRes.allMahadashas[1].duration.inMilliseconds,
        lessThan(julianRes.allMahadashas[1].duration.inMilliseconds),
      );
    });

    test('Yogini, Chara, and Narayana honor yearType', () {
      final moonLon = chart.planets[Planet.moon]!.longitude;
      final yoginiSavana = dashaService.calculateYoginiDasha(
        moonLongitude: moonLon,
        birthDateTime: chart.dateTime,
        yearType: DashaYearType.savana,
      );
      final yoginiJulian = dashaService.calculateYoginiDasha(
        moonLongitude: moonLon,
        birthDateTime: chart.dateTime,
        yearType: DashaYearType.julian,
      );
      expect(
        yoginiSavana.allMahadashas[1].duration,
        lessThan(yoginiJulian.allMahadashas[1].duration),
      );

      final charaSavana = dashaService.calculateCharaDasha(
        chart,
        yearType: DashaYearType.savana,
      );
      final charaSidereal = dashaService.calculateCharaDasha(
        chart,
        yearType: DashaYearType.sidereal,
      );
      expect(
        charaSavana.allMahadashas.first.duration,
        lessThanOrEqualTo(charaSidereal.allMahadashas.first.duration),
      );

      final narayanaSavana = dashaService.getNarayanaDasha(
        chart,
        yearType: DashaYearType.savana,
      );
      final narayanaJulian = dashaService.getNarayanaDasha(
        chart,
        yearType: DashaYearType.julian,
      );
      expect(
        narayanaSavana.allMahadashas.first.duration,
        lessThanOrEqualTo(narayanaJulian.allMahadashas.first.duration),
      );
    });

    test('getShoolaDasha produces 12 signs x 9 years = 108 years', () {
      final shoola = dashaService.getShoolaDasha(
        chart,
        yearType: DashaYearType.savana,
      );
      expect(shoola.type, equals(DashaType.shoola));
      expect(shoola.allMahadashas.length, equals(12));
      expect(shoola.allMahadashas.first.subPeriods.length, equals(12));

      final totalDays = shoola.allMahadashas
          .map((m) => m.duration.inDays)
          .reduce((a, b) => a + b);
      expect(totalDays, equals(108 * 360));
    });

    test('getDrigDasha covers all 12 signs with sub-periods', () {
      final drig = dashaService.getDrigDasha(chart);
      expect(drig.type, equals(DashaType.drig));
      expect(drig.allMahadashas.length, equals(12));
      expect(drig.allMahadashas.map((m) => m.rashi).toSet().length, equals(12));
      expect(drig.allMahadashas.first.subPeriods.length, equals(12));
    });
  });

  group('Muhurta & Regional Panchanga Depth', () {
    final muhurtaService = MuhurtaService();

    test('calculateDurmuhurtam returns expected windows per weekday', () {
      final monday = DateTime(2026, 11, 16); // Monday
      final sunrise = DateTime(2026, 11, 16, 6, 0);
      final sunset = DateTime(2026, 11, 16, 18, 0);

      final windows = muhurtaService.calculateDurmuhurtam(
        date: monday,
        sunrise: sunrise,
        sunset: sunset,
      );
      expect(windows.length, equals(2));
      // 12-hour day / 15 = 48 minutes per muhurta; 9th starts at +384 min (12:24)
      expect(
        windows.first.start,
        equals(sunrise.add(const Duration(minutes: 384))),
      );
    });

    test('calculateAmritKalam returns a 4-Ghati window', () {
      final start = DateTime(2026, 11, 15, 0, 0);
      final end = start.add(const Duration(hours: 24));
      const nakshatra = NakshatraInfo(
        number: 1,
        name: 'Ashwini',
        rulingPlanet: Planet.ketu,
        longitude: 5.0,
        pada: 2,
      );

      final amrit = muhurtaService.calculateAmritKalam(
        nakshatra: nakshatra,
        nakshatraStart: start,
        nakshatraEnd: end,
      );
      expect(amrit, isNotNull);
      expect(
        amrit!.end.difference(amrit.start).inMinutes,
        equals(96),
      ); // 4/60 * 24h = 1.6h = 96m
    });

    test('calculatePanchakaRahita classifies remainders accurately', () {
      // sum = 1 + 1 + 1 + 6 = 9 -> rem 0 -> Shubha
      final shubha = muhurtaService.calculatePanchakaRahita(
        tithiNumber: 1,
        weekday: 1,
        nakshatraNumber: 1,
        lagnaRashiIndex: 5,
      );
      expect(shubha.type, equals(PanchakaType.shubha));
      expect(shubha.isAuspicious, isTrue);

      // sum = 1 + 1 + 1 + 7 = 10 -> rem 1 -> Mrityu
      final mrityu = muhurtaService.calculatePanchakaRahita(
        tithiNumber: 1,
        weekday: 1,
        nakshatraNumber: 1,
        lagnaRashiIndex: 6,
      );
      expect(mrityu.type, equals(PanchakaType.mrityu));
      expect(mrityu.isAuspicious, isFalse);
    });

    test('MasaInfo.getSolarMonthName supports regional calendars', () {
      expect(
        MasaInfo.getSolarMonthName(0, calendar: RegionalSolarCalendar.sanskrit),
        equals('Mesha'),
      );
      expect(
        MasaInfo.getSolarMonthName(0, calendar: RegionalSolarCalendar.tamil),
        equals('Chithirai'),
      );
      expect(
        MasaInfo.getSolarMonthName(0, calendar: RegionalSolarCalendar.bengali),
        equals('Boishakh'),
      );
      expect(
        MasaInfo.getSolarMonthName(
          0,
          calendar: RegionalSolarCalendar.malayalam,
        ),
        equals('Medam'),
      );
    });

    test(
      'PanchangaService.getTithiOccurrenceType classifies sunrise Tithi',
      () async {
        final type = await Jyotish().panchanga.getTithiOccurrenceType(
          date: DateTime(2026, 11, 15),
          location: const GeographicLocation(
            latitude: 28.6139,
            longitude: 77.2090,
            timezone: 'Asia/Kolkata',
          ),
        );
        expect(TithiOccurrenceType.values, contains(type));
      },
    );
  });
}
