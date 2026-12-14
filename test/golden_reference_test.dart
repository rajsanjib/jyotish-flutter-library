import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:jyotish/jyotish.dart';
import 'package:path/path.dart' as p;

void main() {
  late Jyotish jyotish;
  late List<Map<String, dynamic>> goldenCharts;

  setUpAll(() async {
    jyotish = Jyotish();
    await jyotish.initialize(ephemerisPath: p.absolute('ephe'));

    final raw = await File('test/fixtures/golden_charts.json').readAsString();
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    goldenCharts = (decoded['charts'] as List<dynamic>)
        .cast<Map<String, dynamic>>();
  });

  group('Golden Reference Chart Regression Suite', () {
    final dashaService = DashaService();
    final ashtakavargaService = AshtakavargaService();
    const jaiminiService = JaiminiService();
    final divService = DivisionalChartService();

    test('contains expected golden chart fixtures', () {
      expect(goldenCharts.length, greaterThanOrEqualTo(10));
    });

    test(
      'all golden charts match longitudes, Vargas, Dasha, SAV, and Shadbala',
      () async {
        final shadbalaService = ShadbalaService(jyotish.ephemeris);

        for (final entry in goldenCharts) {
          final id = entry['id'] as String;
          final dt = DateTime.parse(entry['dateTimeUtc'] as String);
          final location = GeographicLocation(
            latitude: (entry['latitude'] as num).toDouble(),
            longitude: (entry['longitude'] as num).toDouble(),
            altitude: (entry['altitude'] as num).toDouble(),
            timezone: entry['timezone'] as String,
          );
          final flags = switch (entry['preset']) {
            'jhora' => CalculationFlags.jhora(),
            'bvRaman' => CalculationFlags.bvRaman(),
            'modernPrecision' => CalculationFlags.modernPrecision(),
            'kp' => CalculationFlags.kp(),
            _ => CalculationFlags.traditionalist(),
          };
          final houseSystem = entry['houseSystem'] as String;
          final expected = entry['expected'] as Map<String, dynamic>;

          final chart = await jyotish.calculateVedicChart(
            dateTime: dt,
            location: location,
            houseSystem: houseSystem,
            flags: flags,
          );

          // 1. Ascendant & D1 sign
          expect(
            chart.houses.ascendant,
            closeTo((expected['ascendant'] as num).toDouble(), 0.0001),
            reason: '$id ascendant',
          );
          expect(
            chart.houses.ascendantSign,
            equals(expected['ascendantSign']),
            reason: '$id ascendantSign',
          );

          // 2. Planetary longitudes (within 0.36 arcseconds)
          final expLongitudes = expected['longitudes'] as Map<String, dynamic>;
          for (final planet in Planet.traditionalPlanets) {
            expect(
              chart.planets[planet]!.longitude,
              closeTo((expLongitudes[planet.name] as num).toDouble(), 0.0001),
              reason: '$id ${planet.name} longitude',
            );
          }
          expect(
            chart.rahu.longitude,
            closeTo((expLongitudes['rahu'] as num).toDouble(), 0.0001),
            reason: '$id rahu longitude',
          );
          expect(
            chart.ketu.longitude,
            closeTo((expLongitudes['ketu'] as num).toDouble(), 0.0001),
            reason: '$id ketu longitude',
          );

          // 3. Navamsa (D9) Ascendant sign
          final d9 = divService.calculateDivisionalChart(
            chart,
            DivisionalChartType.d9,
          );
          expect(
            d9.houses.ascendantSign,
            equals(expected['d9AscendantSign']),
            reason: '$id d9AscendantSign',
          );

          // 4. Vimshottari Dasha balance & Nakshatra
          final dasha = dashaService.calculateVimshottariDasha(
            moonLongitude: chart.planets[Planet.moon]!.longitude,
            birthDateTime: chart.dateTime,
          );
          expect(
            dasha.birthNakshatra,
            equals(expected['moonNakshatra']),
            reason: '$id moonNakshatra',
          );
          expect(
            dasha.birthPada,
            equals(expected['moonPada']),
            reason: '$id moonPada',
          );
          expect(
            dasha.allMahadashas.first.lordName,
            equals(expected['vimshottariFirstLord']),
            reason: '$id vimshottariFirstLord',
          );
          expect(
            dasha.balanceOfFirstDasha,
            closeTo((expected['balanceOfFirstDasha'] as num).toDouble(), 0.05),
            reason: '$id balanceOfFirstDasha',
          );

          // 5. Ashtakavarga 337 invariant
          final av = ashtakavargaService.calculateAshtakavarga(chart);
          final savTotal = av.sarvashtakavarga.bindus.fold<int>(
            0,
            (a, b) => a + b,
          );
          expect(
            savTotal,
            equals(expected['savTotal']),
            reason: '$id savTotal',
          );
          expect(savTotal, equals(337), reason: '$id classical 337 invariant');

          // 6. Jaimini Atmakaraka
          final karakas = jaiminiService.getCharaKarakas(chart);
          expect(
            karakas.karakas.length,
            equals(8),
            reason: '$id 8 Chara Karakas',
          );
          expect(
            karakas.atmakaraka.name,
            equals(expected['atmakaraka']),
            reason: '$id atmakaraka',
          );

          // 7. Shadbala total virupas
          final shadbala = await shadbalaService.calculateShadbala(chart);
          final expShadbala = expected['shadbalaTotal'] as Map<String, dynamic>;
          for (final planet in Planet.traditionalPlanets) {
            expect(
              shadbala[planet]!.totalBala,
              closeTo((expShadbala[planet.name] as num).toDouble(), 0.05),
              reason: '$id ${planet.name} shadbala',
            );
          }
        }
      },
    );
  });
}
