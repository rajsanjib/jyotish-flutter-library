import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/vedic_chart.dart';

/// Represents a generic planetary dasha period with optional sub-periods.
class ExtendedDashaPeriod {
  const ExtendedDashaPeriod({
    required this.lord,
    required this.startDate,
    required this.endDate,
    required this.durationYears,
    this.level = 1,
    this.subPeriods = const [],
  });

  final String lord;
  final DateTime startDate;
  final DateTime endDate;
  final double durationYears;
  final int level;
  final List<ExtendedDashaPeriod> subPeriods;

  bool isActiveOn(DateTime date) =>
      !date.isBefore(startDate) && date.isBefore(endDate);

  String get formattedDuration {
    if (durationYears >= 1) {
      final y = durationYears.floor();
      final m = ((durationYears - y) * 12).round();
      return m > 0 ? '${y}y ${m}m' : '${y}y';
    }
    final days = endDate.difference(startDate).inDays;
    if (days >= 30) {
      return '${(days / 30.4375).toStringAsFixed(1)}m';
    }
    return '${days}d';
  }
}

/// Complete result for an extended classical Nakshatra Dasha system.
class ExtendedDashaResult {
  const ExtendedDashaResult({
    required this.systemName,
    required this.totalYears,
    required this.applicability,
    required this.birthLord,
    required this.balanceYears,
    required this.periods,
  });

  final String systemName;
  final double totalYears;
  final String applicability;
  final String birthLord;
  final double balanceYears;
  final List<ExtendedDashaPeriod> periods;
}

class _DashaSpec {
  const _DashaSpec({
    required this.name,
    required this.totalYears,
    required this.applicability,
    required this.lords,
    required this.years,
    required this.startOffset,
    this.reverse = false,
  });

  final String name;
  final double totalYears;
  final String applicability;
  final List<String> lords;
  final List<double> years;
  final int startOffset;
  final bool reverse;
}

/// Implements 9 additional classical Nakshatra Dasha systems (bringing the
/// library total to 15+ alongside Vimshottari, Yogini, Chara, Ashtottari,
/// Kalachakra, Narayana, Shoola, and Drig) plus 4th-level Sookshma helpers.
class ExtendedDashaService {
  const ExtendedDashaService();

  static const List<String> _vimshottariOrder = [
    'Ketu',
    'Venus',
    'Sun',
    'Moon',
    'Mars',
    'Rahu',
    'Jupiter',
    'Saturn',
    'Mercury',
  ];
  static const List<double> _vimshottariYears = [
    7,
    20,
    6,
    10,
    7,
    18,
    16,
    19,
    17,
  ];

  static const Map<String, _DashaSpec> _specs = {
    'Shodashottari': _DashaSpec(
      name: 'Shodashottari',
      totalYears: 116,
      applicability:
          'Birth in Krishna Paksha night or Shukla Paksha day (Hora Lagna condition)',
      lords: [
        'Sun',
        'Mars',
        'Jupiter',
        'Saturn',
        'Ketu',
        'Moon',
        'Mercury',
        'Venus',
      ],
      years: [11, 12, 13, 14, 15, 16, 17, 18],
      startOffset: 19,
    ),
    'Dwadasottari': _DashaSpec(
      name: 'Dwadasottari',
      totalYears: 112,
      applicability: 'Lagna in Navamsha of Venus (Taurus/Libra)',
      lords: [
        'Sun',
        'Jupiter',
        'Ketu',
        'Mercury',
        'Rahu',
        'Mars',
        'Saturn',
        'Moon',
      ],
      years: [7, 9, 11, 13, 15, 17, 19, 21],
      startOffset: 2,
      reverse: true,
    ),
    'Panchottari': _DashaSpec(
      name: 'Panchottari',
      totalYears: 105,
      applicability: 'Cancer Lagna in Cancer Dwadashamsha',
      lords: [
        'Sun',
        'Mercury',
        'Saturn',
        'Mars',
        'Venus',
        'Moon',
        'Jupiter',
      ],
      years: [12, 13, 14, 15, 16, 17, 18],
      startOffset: 17,
    ),
    'Shatabdika': _DashaSpec(
      name: 'Shatabdika',
      totalYears: 100,
      applicability: 'Vargottama Lagna (same sign in D-1 and D-9)',
      lords: [
        'Sun',
        'Moon',
        'Venus',
        'Mercury',
        'Jupiter',
        'Mars',
        'Saturn',
      ],
      years: [5, 5, 10, 10, 20, 20, 30],
      startOffset: 0,
    ),
    'Chaturashiti Sama': _DashaSpec(
      name: 'Chaturashiti Sama',
      totalYears: 84,
      applicability: '10th lord placed in the 10th house',
      lords: [
        'Sun',
        'Moon',
        'Mars',
        'Mercury',
        'Jupiter',
        'Venus',
        'Saturn',
      ],
      years: [12, 12, 12, 12, 12, 12, 12],
      startOffset: 12,
    ),
    'Dwisaptati Sama': _DashaSpec(
      name: 'Dwisaptati Sama',
      totalYears: 72,
      applicability: 'Lagna lord in 7th house or 7th lord in Lagna',
      lords: [
        'Sun',
        'Moon',
        'Mars',
        'Mercury',
        'Jupiter',
        'Venus',
        'Saturn',
        'Rahu',
      ],
      years: [9, 9, 9, 9, 9, 9, 9, 9],
      startOffset: 18,
    ),
    'Shattrimsha Sama': _DashaSpec(
      name: 'Shattrimsha Sama',
      totalYears: 36,
      applicability: 'Day birth in Sun Hora or night birth in Moon Hora',
      lords: [
        'Moon',
        'Sun',
        'Jupiter',
        'Mars',
        'Mercury',
        'Saturn',
        'Venus',
        'Rahu',
      ],
      years: [1, 2, 3, 4, 5, 6, 7, 8],
      startOffset: 5,
    ),
    'Shasthihayani': _DashaSpec(
      name: 'Shasthihayani',
      totalYears: 60,
      applicability: 'Sun placed in the Lagna (1st house)',
      lords: [
        'Jupiter',
        'Sun',
        'Mars',
        'Moon',
        'Mercury',
        'Venus',
        'Saturn',
        'Rahu',
      ],
      years: [10, 10, 10, 6, 6, 6, 6, 6],
      startOffset: 0,
    ),
    'Tribhagi': _DashaSpec(
      name: 'Tribhagi',
      totalYears: 40,
      applicability:
          'Universal (1/3rd scale of Vimshottari for rapid event timing)',
      lords: _vimshottariOrder,
      years: [
        7 / 3,
        20 / 3,
        6 / 3,
        10 / 3,
        7 / 3,
        18 / 3,
        16 / 3,
        19 / 3,
        17 / 3,
      ],
      startOffset: 0,
    ),
  };

  static List<String> get systemNames => _specs.keys.toList(growable: false);

  /// Calculates any of the 9 extended classical Dasha systems.
  static ExtendedDashaResult calculateSystem(
    String systemName,
    VedicChart chart,
  ) {
    final spec = _specs[systemName] ?? _specs['Tribhagi']!;
    final moonInfo = chart.planets[Planet.moon];
    final moonLon = moonInfo?.longitude ?? 0.0;
    final birthDate = chart.dateTime;

    const nakSpan = 360.0 / 27.0;
    final nakIndex = (moonLon / nakSpan).floor().clamp(0, 26);
    final elapsedFraction = (moonLon - nakIndex * nakSpan) / nakSpan;
    final remainingFraction = (1.0 - elapsedFraction).clamp(0.0, 1.0);

    final count = spec.lords.length;
    final rawIdx = spec.reverse
        ? (spec.startOffset - nakIndex) % count
        : (nakIndex + spec.startOffset) % count;
    final startIdx = (rawIdx + count) % count;

    final firstLord = spec.lords[startIdx];
    final firstFullYears = spec.years[startIdx];
    final balanceYears = firstFullYears * remainingFraction;

    final periods = <ExtendedDashaPeriod>[];
    var cursor = birthDate;

    for (var i = 0; i < count; i++) {
      final idx = (startIdx + i) % count;
      final lord = spec.lords[idx];
      final fullYears = spec.years[idx];
      final durYears = i == 0 ? balanceYears : fullYears;
      final end = cursor.add(Duration(milliseconds: _yearsToMs(durYears)));

      final antars = _buildSubPeriods(
        spec: spec,
        parentStartIdx: idx,
        parentStart: cursor,
        parentEnd: end,
        parentDurationYears: durYears,
        level: 2,
      );

      periods.add(
        ExtendedDashaPeriod(
          lord: lord,
          startDate: cursor,
          endDate: end,
          durationYears: durYears,
          level: 1,
          subPeriods: antars,
        ),
      );
      cursor = end;
    }

    return ExtendedDashaResult(
      systemName: spec.name,
      totalYears: spec.totalYears,
      applicability: spec.applicability,
      birthLord: firstLord,
      balanceYears: balanceYears,
      periods: periods,
    );
  }

  /// Generates next-level sub-periods (Antar → Pratyantar → Sookshma) for any
  /// [ExtendedDashaPeriod] in [systemName].
  static List<ExtendedDashaPeriod> calculateSubPeriods({
    required String systemName,
    required ExtendedDashaPeriod parent,
  }) {
    final spec = _specs[systemName] ?? _specs['Tribhagi']!;
    final idx = spec.lords.indexOf(parent.lord);
    if (idx < 0) return const [];
    return _buildSubPeriods(
      spec: spec,
      parentStartIdx: idx,
      parentStart: parent.startDate,
      parentEnd: parent.endDate,
      parentDurationYears: parent.durationYears,
      level: parent.level + 1,
    );
  }

  static List<ExtendedDashaPeriod> _buildSubPeriods({
    required _DashaSpec spec,
    required int parentStartIdx,
    required DateTime parentStart,
    required DateTime parentEnd,
    required double parentDurationYears,
    required int level,
  }) {
    final result = <ExtendedDashaPeriod>[];
    final count = spec.lords.length;
    final totalMs = parentEnd.difference(parentStart).inMilliseconds;
    var elapsedMs = 0;

    for (var i = 0; i < count; i++) {
      final idx = (parentStartIdx + i) % count;
      final lord = spec.lords[idx];
      final ratio = spec.years[idx] / spec.totalYears;
      final durYears = parentDurationYears * ratio;
      final subStart = parentStart.add(Duration(milliseconds: elapsedMs));
      final subMs = (i == count - 1)
          ? (totalMs - elapsedMs)
          : (totalMs * ratio).round();
      final subEnd = subStart.add(Duration(milliseconds: subMs));
      elapsedMs += subMs;

      result.add(
        ExtendedDashaPeriod(
          lord: lord,
          startDate: subStart,
          endDate: subEnd,
          durationYears: durYears,
          level: level,
        ),
      );
    }
    return result;
  }

  /// Generates 4th-level Sookshma periods for a Vimshottari Pratyantardasha.
  static List<ExtendedDashaPeriod> calculateVimshottariSookshma({
    required String pratyantardashaLord,
    required DateTime startDate,
    required DateTime endDate,
    required double periodYears,
  }) {
    final startIdx = _vimshottariOrder.indexOf(pratyantardashaLord);
    if (startIdx < 0) return const [];

    final totalMs = endDate.difference(startDate).inMilliseconds;
    if (totalMs <= 0) return const [];

    final out = <ExtendedDashaPeriod>[];
    var elapsedMs = 0;
    for (var i = 0; i < _vimshottariOrder.length; i++) {
      final idx = (startIdx + i) % _vimshottariOrder.length;
      final ratio = _vimshottariYears[idx] / 120.0;
      final subStart = startDate.add(Duration(milliseconds: elapsedMs));
      final subMs = (i == _vimshottariOrder.length - 1)
          ? (totalMs - elapsedMs)
          : (totalMs * ratio).round();
      final subEnd = subStart.add(Duration(milliseconds: subMs));
      elapsedMs += subMs;

      out.add(
        ExtendedDashaPeriod(
          lord: _vimshottariOrder[idx],
          startDate: subStart,
          endDate: subEnd,
          durationYears: periodYears * ratio,
          level: 4,
        ),
      );
    }
    return out;
  }

  static int _yearsToMs(double years) {
    return (years * 365.2425 * 24 * 60 * 60 * 1000).round();
  }
}
