import 'package:jyotish/src/analysis/yoga_rule_engine.dart';
import 'package:jyotish/src/models/vedic_chart.dart';

/// Named chart input for batch statistical research.
class NamedVedicChart {
  const NamedVedicChart({
    required this.id,
    required this.label,
    required this.chart,
  });

  final String id;
  final String label;
  final VedicChart chart;
}

/// Match result for a single chart in a batch research query.
class BatchResearchEntry {
  const BatchResearchEntry({
    required this.id,
    required this.label,
    required this.matched,
    required this.explanation,
  });

  final String id;
  final String label;
  final bool matched;
  final String explanation;
}

/// Statistical summary produced by [BatchResearchService].
class BatchResearchReport {
  const BatchResearchReport({
    required this.ruleName,
    required this.totalCharts,
    required this.matchCount,
    required this.entries,
  });

  final String ruleName;
  final int totalCharts;
  final int matchCount;
  final List<BatchResearchEntry> entries;

  double get occurrencePercent =>
      totalCharts == 0 ? 0.0 : (matchCount / totalCharts) * 100.0;
}

/// Pure-Dart batch analyzer that tests a [YogaRule] across many [VedicChart]s
/// simultaneously (safe to run inside `Isolate.run` or backend services).
class BatchResearchService {
  const BatchResearchService({YogaRuleEngine? engine})
    : _engine = engine ?? const YogaRuleEngine();

  final YogaRuleEngine _engine;

  /// Evaluates [rule] against every chart in [charts].
  BatchResearchReport evaluateRule(
    List<NamedVedicChart> charts,
    YogaRule rule,
  ) {
    final entries = <BatchResearchEntry>[];
    var hits = 0;

    for (final item in charts) {
      final result = _engine
          .evaluate(item.chart, [rule], onlyPresent: false)
          .first;
      if (result.isPresent) hits++;
      entries.add(
        BatchResearchEntry(
          id: item.id,
          label: item.label,
          matched: result.isPresent,
          explanation: result.explanation,
        ),
      );
    }

    return BatchResearchReport(
      ruleName: rule.name,
      totalCharts: charts.length,
      matchCount: hits,
      entries: entries,
    );
  }
}
