import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:jyotish/jyotish.dart';
import 'package:path/path.dart' as p;

void main() {
  late Jyotish jyotish;
  late VedicChart chart;

  const location = GeographicLocation(
    latitude: 28.6139,
    longitude: 77.2090,
    altitude: 216.0,
    timezone: 'Asia/Kolkata',
  );

  setUpAll(() async {
    jyotish = Jyotish();
    await jyotish.initialize(ephemerisPath: p.absolute('ephe'));
    chart = await jyotish.calculateVedicChart(
      dateTime: DateTime(1995, 8, 20, 10, 15),
      location: location,
    );
  });

  group('Phase 1: D-81, D-108 & AmshaInfo', () {
    final service = DivisionalChartService();

    test('calculates D-81 and D-108 charts with valid longitudes', () {
      for (final type in const [
        DivisionalChartType.d81,
        DivisionalChartType.d108,
      ]) {
        final varga = service.calculateDivisionalChart(chart, type);
        expect(varga.planets, isNotEmpty);
        expect(varga.ascendant, inInclusiveRange(0.0, 360.0));
      }
    });

    test('returns AmshaInfo with classical deity names for D-60', () {
      final info = service.getAmshaInfo(DivisionalChartType.d60, 12.25);
      expect(info.totalAmshas, 60);
      expect(info.amshaIndex, inInclusiveRange(1, 60));
      expect(info.deity, isNotEmpty);
    });
  });

  group('Phase 1: SphutaService', () {
    const service = SphutaService();

    test('computes all classical Sphutas and 12 house Sphutas', () {
      final report = service.calculate(chart);
      expect(report.points.length, 11);
      expect(report.houseSphutas.length, 12);
      expect(report.usedExactGulika, isFalse);
      for (final sp in report.points) {
        expect(sp.normalizedLongitude, inInclusiveRange(0.0, 360.0));
        expect(sp.pada, inInclusiveRange(1, 4));
      }
    });

    test('sets usedExactGulika when gulikaLongitude is provided', () {
      final report = service.calculate(chart, gulikaLongitude: 145.5);
      expect(report.usedExactGulika, isTrue);
    });
  });

  group('Phase 1: ClassicalChakrasService', () {
    const service = ClassicalChakrasService();

    test('calculates Kota, Sanghatta, and Kurma chakras', () {
      final kota = service.calculateKota(chart, transitChart: chart);
      expect(kota.entries.length, 28);
      expect(kota.janmaNakshatra, isNotEmpty);

      final sanghatta = service.calculateSanghatta(chart, transitChart: chart);
      expect(sanghatta.length, 27);

      final kurma = service.calculateKurma(transitChart: chart);
      expect(kurma.length, 9);
    });
  });

  group('Phase 2: DashaApplicabilityService', () {
    const service = DashaApplicabilityService();

    test('evaluates all 9 conditional Dashas with Tribhagi always true', () {
      final list = service.evaluateAll(chart);
      expect(list.length, 9);
      final tribhagi = list.firstWhere((e) => e.systemName == 'Tribhagi');
      expect(tribhagi.isApplicable, isTrue);
    });
  });

  group('Phase 3: YogaRuleEngine & BatchResearchService', () {
    const engine = YogaRuleEngine();
    const research = BatchResearchService();

    test('evaluates default classical rules and supports JSON round-trip', () {
      final first = YogaRuleEngine.defaultClassicalRules.first;
      final restored = YogaRule.fromJson(first.toJson());
      expect(restored.id, first.id);
      expect(restored.sourceText, first.sourceText);

      final all = engine.evaluate(
        chart,
        YogaRuleEngine.defaultClassicalRules,
        onlyPresent: false,
      );
      expect(all.length, YogaRuleEngine.defaultClassicalRules.length);
    });

    test('computes batch occurrence statistics across charts', () {
      final report = research.evaluateRule(
        [NamedVedicChart(id: '1', label: 'Test', chart: chart)],
        YogaRuleEngine.defaultClassicalRules.first,
      );
      expect(report.totalCharts, 1);
      expect(report.occurrencePercent, anyOf(0.0, 100.0));
    });

    test('parses and evaluates full classical_yoga_rules.json catalog', () {
      final jsonStr = File('lib/src/data/classical_yoga_rules.json')
          .readAsStringSync();
      final rules = YogaRuleEngine.parseCatalog(jsonStr);
      expect(rules.length, 637);
      final matched = engine.evaluate(chart, rules);
      expect(matched, isNotEmpty);
    });
  });
}
