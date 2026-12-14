import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:jyotish/server.dart';
import 'package:path/path.dart' as p;

void main() {
  late Jyotish jyotish;
  late VedicChart chart1;
  late VedicChart chart2;
  const location = GeographicLocation(
    latitude: 28.6139,
    longitude: 77.2090,
    altitude: 216.0,
    timezone: 'Asia/Kolkata',
  );

  setUpAll(() async {
    jyotish = Jyotish();
    await jyotish.initialize(ephemerisPath: p.absolute('ephe'));

    chart1 = await jyotish.calculateVedicChart(
      dateTime: DateTime(1990, 5, 15, 14, 30),
      location: location,
    );
    chart2 = await jyotish.calculateVedicChart(
      dateTime: DateTime(1992, 8, 20, 9, 15),
      location: location,
    );
  });

  group('Professional Hindu Astro Backend Features', () {
    test('server.dart has zero Flutter widget/foundation dependencies', () {
      final serverContent = File('lib/server.dart').readAsStringSync();
      expect(serverContent.contains('chart_renderer.dart'), isFalse);
      expect(serverContent.contains('vedic_clock.dart'), isFalse);

      // Verify all non-UI files in lib/src do not import package:flutter
      final srcDir = Directory('lib/src');
      for (final entity in srcDir.listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        final normalized = entity.path.replaceAll('\\', '/');
        if (normalized.endsWith('chart_renderer.dart') ||
            normalized.endsWith('vedic_clock.dart')) {
          continue;
        }
        final content = entity.readAsStringSync();
        expect(
          content.contains('package:flutter/'),
          isFalse,
          reason: '$normalized should not import package:flutter/',
        );
      }
    });

    test('EphemerisLoader provisions and verifies files in temp dir', () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'ephe_loader_test_',
      );
      try {
        expect(EphemerisLoader.hasStandardFiles(tempDir.path), isFalse);
        final outPath = await EphemerisLoader.ensureFromLoader(
          targetDirectory: tempDir.path,
          loadBytes: (name) async => name.codeUnits,
        );
        expect(outPath, equals(p.absolute(tempDir.path)));
        expect(EphemerisLoader.hasStandardFiles(tempDir.path), isTrue);
      } finally {
        await tempDir.delete(recursive: true);
      }
    });

    test(
      'calculateFullKundaliReport bundles and serializes all modules',
      () async {
        final report = await jyotish.calculateFullKundaliReport(
          dateTime: DateTime(1990, 5, 15, 14, 30),
          location: location,
        );
        final json = report.toJson();
        expect(json['natalChart'], isA<Map<String, dynamic>>());
        expect(
          (json['divisionalCharts'] as Map).keys,
          containsAll(['D9', 'D10']),
        );
        expect((json['bhavaChalit'] as Map)['bhavas'], hasLength(12));
        expect((json['panchanga'] as Map)['tithi'], isNotEmpty);
        expect((json['shadbala'] as Map).length, equals(7));
        expect(
          (json['ashtakavarga'] as Map)['sarvashtakavarga'],
          hasLength(12),
        );
        expect(json['vimshottariDasha'], isA<Map<String, dynamic>>());
        expect(json['yogas'], isA<List<dynamic>>());
        expect(json['doshas'], isA<Map<String, dynamic>>());
        expect(json['upagrahas'], isA<Map<String, dynamic>>());
        expect(json['specialLagnas'], isA<Map<String, dynamic>>());
      },
    );

    test(
      'calculatePanchangaRange returns consecutive daily snapshots',
      () async {
        final range = await jyotish.calculatePanchangaRange(
          startDate: DateTime(2026, 6, 1),
          days: 3,
          location: location,
        );
        expect(range, hasLength(3));
        expect(range[0].dateTime.day, equals(1));
        expect(range[1].dateTime.day, equals(2));
        expect(range[2].dateTime.day, equals(3));
      },
    );

    test('getKakshyaTransit evaluates 3.75 deg sub-divisions', () {
      final k = jyotish.getKakshyaTransit(
        natalChart: chart1,
        transitPlanet: Planet.jupiter,
        transitLongitude: 45.0, // Taurus 15.0° -> Kakshya 4 (Venus)
      );
      expect(k.signIndex, equals(1));
      expect(k.kakshyaIndex, equals(4));
      expect(k.kakshyaLordName, equals('Venus'));
      expect(k.startDegreeInSign, equals(15.0));
      expect(k.endDegreeInSign, equals(18.75));
    });

    test('getPushkaraInfo detects Pushkara Navamsha and Bhaga', () {
      // Aries 21° is both 7th Navamsha (Pushkara for Fire) and Pushkara Bhaga (21°)
      final p1 = jyotish.getPushkaraInfo(21.0);
      expect(p1.isPushkaraNavamsha, isTrue);
      expect(p1.isPushkaraBhaga, isTrue);
      expect(p1.isPushkara, isTrue);

      // Aries 1.0° is 1st Navamsha (not Pushkara) and far from 21°
      final p2 = jyotish.getPushkaraInfo(1.0);
      expect(p2.isPushkara, isFalse);
    });

    test('Dashakoota and Papashamya compatibility calculations', () {
      final dasha = jyotish.compatibility.calculateDashakoota(chart1, chart2);
      expect(dasha.matchedCount, inInclusiveRange(0, 10));
      expect(
        dasha.isRecommended,
        equals(
          dasha.matchedCount >= 6 && !dasha.rajjuDosha && !dasha.vedhaDosha,
        ),
      );

      final papa = jyotish.compatibility.calculatePapashamya(chart1, chart2);
      expect(papa.boyPoints, greaterThanOrEqualTo(0.0));
      expect(papa.girlPoints, greaterThanOrEqualTo(0.0));
      expect(
        papa.difference,
        closeTo((papa.boyPoints - papa.girlPoints).abs(), 1e-9),
      );
    });

    test('AyurdayaService computes Pindayu, Nisargayu, and Amsayu', () {
      const ayurdaya = AyurdayaService();
      final res = ayurdaya.calculate(chart1);
      expect(res.pindayuYears, greaterThan(0.0));
      expect(res.nisargayuYears, greaterThan(0.0));
      expect(res.amsayuYears, greaterThan(0.0));
      expect(res.planetContributions.length, equals(7));
      expect(['Alpayu', 'Madhyayu', 'Purnayu'], contains(res.category));
    });

    test('Conditional Dashas compute full cycles with sub-periods', () {
      final dashaService = DashaService();
      for (final type in ConditionalDashaType.values) {
        final res = dashaService.calculateConditionalDasha(
          natalChart: chart1,
          type: type,
          levels: 2,
        );
        expect(res.allMahadashas, isNotEmpty);
        expect(res.allMahadashas.first.subPeriods, isNotEmpty);
        expect(res.balanceOfFirstDasha, greaterThanOrEqualTo(0.0));
      }
    });

    test(
      'Timezone-independent Muhurta services match UTC and zoned local times',
      () async {
        final localIst = DateTime(2026, 5, 31, 12, 0);
        final exactUtc = DateTime.utc(2026, 5, 31, 6, 30);

        expect(
          AstrologyTimeService.toUtc(localIst, timezoneId: location.timezone),
          equals(exactUtc),
        );

        final horaLocal = await jyotish.hora.getCurrentHora(
          dateTime: localIst,
          location: location,
        );
        final horaUtc = await jyotish.hora.getCurrentHora(
          dateTime: exactUtc,
          location: location,
        );
        expect(horaLocal.lord, equals(horaUtc.lord));
        expect(horaLocal.hourNumber, equals(horaUtc.hourNumber));

        final chogLocal = await jyotish.choghadiya.getCurrentChoghadiya(
          dateTime: localIst,
          location: location,
        );
        final chogUtc = await jyotish.choghadiya.getCurrentChoghadiya(
          dateTime: exactUtc,
          location: location,
        );
        expect(chogLocal.type, equals(chogUtc.type));

        final gowriLocal = await jyotish.gowriPanchangam
            .getCurrentGowriPanchangam(dateTime: localIst, location: location);
        final gowriUtc = await jyotish.gowriPanchangam
            .getCurrentGowriPanchangam(dateTime: exactUtc, location: location);
        expect(gowriLocal.type, equals(gowriUtc.type));
      },
    );
  });
}
