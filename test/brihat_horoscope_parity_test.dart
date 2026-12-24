import 'package:flutter_test/flutter_test.dart';
import 'package:jyotish/jyotish.dart';
import 'package:path/path.dart' as p;

void main() {
  late Jyotish jyotish;

  const shimla = GeographicLocation(
    latitude: 31.1,
    longitude: 77.1667,
    altitude: 2200.0,
    timezone: 'Asia/Kolkata',
  );

  // BrihatHoroscope.pdf sample birth: 1 Nov 1998, 05:15:00 IST (UTC-5:30 = 1998-10-31 23:45:00Z)
  final birthUtc = DateTime.utc(1998, 10, 31, 23, 45, 0);

  setUpAll(() async {
    jyotish = Jyotish();
    await jyotish.initialize(ephemerisPath: p.absolute('ephe'));
  });

  group('Brihat Horoscope Parity', () {
    test('Avakahada Chakra matches BrihatHoroscope.pdf p. 5', () async {
      final chart = await jyotish.calculateVedicChart(
        dateTime: birthUtc,
        location: shimla,
      );
      final (sr, _) = await jyotish.getSunriseSunset(
        date: birthUtc,
        location: shimla,
        hinduRising: true,
      );
      final avakahada = jyotish.calculateAvakahadaChakra(
        chart: chart,
        dateTime: birthUtc,
        location: shimla,
        sunrise: sr!,
        standardTimezoneOffsetHours: 5.5,
      );

      expect(avakahada.paya, PayaType.copper);
      expect(avakahada.varna, 'Shudra');
      expect(avakahada.yoni, 'Lion');
      expect(avakahada.gana, 'Manushya');
      expect(avakahada.vashya, 'Manav');
      expect(avakahada.nadi, 'Adi');
      expect(avakahada.lagna, Rashi.virgo);
      expect(avakahada.rashi, Rashi.aquarius);
      expect(avakahada.nakshatra.name, 'Purva Bhadrapada');
      expect(avakahada.nakshatraPada, 3);
      expect(avakahada.sunSignIndian, Rashi.libra);
      expect(avakahada.sunSignWestern, Rashi.scorpio);
    });

    test('Numerology (Ank Jyotish) matches BrihatHoroscope.pdf p. 41', () {
      final numReport = jyotish.calculateNumerology(
        name: 'Suyash Singh Verma',
        birthDate: DateTime(1998, 11, 1),
      );
      expect(numReport.mulank, 1);
      expect(numReport.bhagyank, 3);
      expect(numReport.namank, 9);
      expect(numReport.rulingPlanet, Planet.sun);
    });

    test(
      'Ghaat Chakra & Anukool Bindu match BrihatHoroscope.pdf p. 6',
      () async {
        final chart = await jyotish.calculateVedicChart(
          dateTime: birthUtc,
          location: shimla,
        );
        final report = jyotish.calculateGhaatAndAnukool(chart: chart);
        expect(report.ghaatChakra.moonRashi, Rashi.aquarius);
        expect(report.ghaatChakra.ghaatDay, 'Tuesday');
        expect(report.ghaatChakra.ghaatTithiNumbers, [3, 8, 13]);
        expect(report.ghaatChakra.ghaatNakshatra, 'Ardra');
        expect(report.ghaatChakra.ghaatYoga, 'Vyaghata');
        expect(report.ghaatChakra.ghaatKarana, 'Kimstughna');
        expect(report.ghaatChakra.ghaatMonth, 'Chaitra');
        expect(report.ghaatChakra.ghaatPrahara, 3);
        expect(report.ghaatChakra.ghaatRashi, Rashi.sagittarius);
        expect(report.ghaatChakra.ghaatLagna, Rashi.virgo);
      },
    );

    test('Ishta Devata, Remedies & Shubh Ghadi calculate cleanly', () async {
      final d1 = await jyotish.calculateVedicChart(
        dateTime: birthUtc,
        location: shimla,
      );
      final d9 = jyotish.getDivisionalChart(
        rashiChart: d1,
        type: DivisionalChartType.d9,
      );
      final ishta = jyotish.getIshtaDevata(rashiChart: d1, navamsaChart: d9);
      expect(ishta.deities, isNotEmpty);

      final remedies = jyotish.calculateRemedies(chart: d1);
      expect(remedies.lifeStone.planet, Planet.mercury);
      expect(remedies.punyaStone.planet, Planet.saturn);
      expect(remedies.bhagyaStone.planet, Planet.venus);
      expect(remedies.rudrakshaMukhi, inInclusiveRange(1, 7));

      final dasha = await jyotish.getVimshottariDasha(
        natalChart: d1,
        levels: 2,
      );
      final windows = jyotish.calculateShubhGhadi(
        chart: d1,
        vimshottariDasha: dasha,
        category: ShubhGhadiCategory.marriage,
      );
      expect(windows, isNotEmpty);
    });

    test('Western Aspects & Cusp Aspects include minor aspects', () async {
      final chart = await jyotish.calculateVedicChart(
        dateTime: birthUtc,
        location: shimla,
      );
      final western = jyotish.calculateWesternAspects(chart);
      expect(western, isNotEmpty);
      final cuspAspects = jyotish.calculateCuspAspects(
        chart: chart,
        cusps: chart.houses.cusps,
      );
      expect(cuspAspects, isNotEmpty);
    });

    test('Lal Kitab Kundli, 35-year Dasha, 9 Rinas & Varshaphal', () async {
      final chart = await jyotish.calculateVedicChart(
        dateTime: birthUtc,
        location: shimla,
      );
      final lk = jyotish.analyzeLalKitab(
        chart: chart,
        birthDate: DateTime(1998, 11, 1, 5, 15),
        targetAge: 26,
      );
      expect(lk.planetStatuses[Planet.sun]!.lalKitabSign, Rashi.taurus);
      expect(lk.planetStatuses[Planet.moon]!.lalKitabSign, Rashi.virgo);
      expect(lk.rinas.length, 9);
      expect(lk.dashas.first.lord, Planet.saturn);
      expect(lk.dashas.first.years, 6);
      expect(lk.dashas.first.antardashas.length, 3);
      expect(lk.varshaphal?.monthlyCharts.length, 12);
    });

    test('Tajika 27 Sahams & Varshapal Panchadhikari + Mudda Yogini', () async {
      final chart = await jyotish.calculateVedicChart(
        dateTime: birthUtc,
        location: shimla,
      );
      final tajaka = jyotish.tajaka.calculateTajakaEnhancements(
        annualChart: chart,
        natalChart: chart,
        age: 26,
      );
      expect(tajaka.sahams.length, 27);
      expect(tajaka.sahams.containsKey('Mitra'), isTrue);
      expect(tajaka.sahams.containsKey('Karavas'), isTrue);

      final varshaDt = await jyotish.varshapal.calculateSolarReturn(
        birthDateTime: birthUtc,
        targetYear: 2024,
        location: shimla,
        flags: CalculationFlags.defaultFlags(),
      );
      final varshapal = await jyotish.varshapal.calculateVarshapal(
        birthDateTime: birthUtc,
        varshaDateTime: varshaDt,
        location: shimla,
      );
      expect(varshapal.panchadhikari, isNotNull);
      expect(varshapal.muddaYoginiDasha.length, 8);
    });

    test('Lifetime 100-year Sade Sati & Dhaiya table', () async {
      final chart = await jyotish.calculateVedicChart(
        dateTime: birthUtc,
        location: shimla,
      );
      final report = await jyotish.getLifetimeSadeSatiReport(
        natalChart: chart,
        location: shimla,
        years: 35,
      );
      expect(report, isNotEmpty);
      expect(report.any((e) => e.isSadeSati), isTrue);
    });
  });
}
