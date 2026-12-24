import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/models/vedic_chart.dart';
import 'package:jyotish/src/systems/lal_kitab.dart';

/// Service for Lal Kitab Kundli, 35-year Dasha, 9 Rinas, Teva types, and Varshaphal.
class LalKitabService {
  const LalKitabService();

  static const _houseMaliks = [
    Planet.mars, // 1
    Planet.venus, // 2
    Planet.mercury, // 3
    Planet.moon, // 4
    Planet.sun, // 5
    Planet.mercury, // 6
    Planet.venus, // 7
    Planet.mars, // 8
    Planet.jupiter, // 9
    Planet.saturn, // 10
    Planet.saturn, // 11
    Planet.jupiter, // 12
  ];

  // Standard Lal Kitab Varshaphal annual house progression table (for natal house 1..12, cycle of 12/age)
  // Row = natal house (1..12), Col = (age - 1) % 12 -> annual house (1..12)
  static const _varshaphalHouseTable = [
    [1, 8, 5, 9, 4, 7, 10, 11, 2, 3, 6, 12], // H1
    [2, 5, 11, 12, 10, 6, 3, 4, 8, 9, 1, 7], // H2
    [3, 7, 8, 11, 1, 9, 12, 6, 4, 2, 10, 5], // H3
    [4, 2, 10, 6, 11, 1, 8, 7, 12, 5, 3, 9], // H4
    [5, 4, 1, 8, 3, 12, 2, 9, 6, 7, 11, 10], // H5
    [6, 11, 12, 3, 9, 2, 5, 8, 7, 10, 4, 1], // H6
    [7, 1, 9, 4, 12, 5, 6, 10, 11, 8, 2, 3], // H7
    [8, 9, 4, 2, 6, 11, 7, 12, 10, 1, 5, 3], // H8 (mapped to 1..12)
    [9, 10, 6, 1, 8, 4, 11, 3, 5, 12, 7, 2], // H9
    [10, 3, 7, 5, 2, 8, 9, 1, 11, 6, 12, 4], // H10
    [11, 6, 2, 10, 7, 3, 4, 5, 1, 12, 9, 8], // H11
    [12, 12, 3, 7, 5, 10, 1, 2, 9, 4, 8, 6], // H12
  ];

  // 35-year Lal Kitab Mahadasha sequence: (Planet, years, [3 Antardasha lords])
  static const _dashaSpec = [
    (Planet.saturn, 6, [Planet.meanNode, Planet.mercury, Planet.saturn]),
    (Planet.meanNode, 6, [Planet.mars, Planet.ketu, Planet.meanNode]),
    (Planet.ketu, 3, [Planet.saturn, Planet.meanNode, Planet.ketu]),
    (Planet.jupiter, 6, [Planet.ketu, Planet.jupiter, Planet.sun]),
    (Planet.sun, 2, [Planet.sun, Planet.moon, Planet.mars]),
    (Planet.moon, 1, [Planet.jupiter, Planet.sun, Planet.moon]),
    (Planet.venus, 3, [Planet.mars, Planet.sun, Planet.moon]),
    (Planet.mars, 6, [Planet.mars, Planet.saturn, Planet.venus]),
    (Planet.mercury, 2, [Planet.moon, Planet.mars, Planet.jupiter]),
  ];

  /// Generates a complete Lal Kitab report from [chart], [birthDate], and optional [targetAge].
  LalKitabReport analyze({
    required VedicChart chart,
    required DateTime birthDate,
    int? targetAge,
  }) {
    final houses = <Planet, int>{};
    for (final p in [
      Planet.sun,
      Planet.moon,
      Planet.mars,
      Planet.mercury,
      Planet.jupiter,
      Planet.venus,
      Planet.saturn,
    ]) {
      final info = chart.getPlanet(p);
      if (info != null) houses[p] = info.house;
    }
    houses[Planet.meanNode] = chart.rahu.house;
    houses[Planet.ketu] = chart.houses.getHouseForLongitude(
      chart.ketu.longitude,
    );

    final statuses = <Planet, LalKitabPlanetStatus>{};
    for (final entry in houses.entries) {
      final p = entry.key;
      final h = entry.value;
      final malik = _houseMaliks[h - 1];
      final dignity = _lalKitabDignity(p, h, malik);
      final isBenefic =
          dignity == 'Own' || dignity == 'Friend' || dignity == 'Exalted';
      final isSleeping = _isSleepingHouse(h, houses);
      statuses[p] = LalKitabPlanetStatus(
        planet: p,
        house: h,
        lalKitabSign: Rashi.values[h - 1],
        dignity: dignity,
        isSleeping: isSleeping,
        isKismatJaganewala: h == 5 || h == 9 || h == 11,
        isBenefic: isBenefic,
      );
    }

    final teva = _evaluateTeva(houses, chart, birthDate);
    final rinas = _evaluateRinas(houses);
    final dashas = calculateLalKitabDasha(birthDate: birthDate, cycles: 3);
    final varshaphal = targetAge != null
        ? calculateLalKitabVarshaphal(natalHouses: houses, age: targetAge)
        : null;

    return LalKitabReport(
      planetStatuses: statuses,
      tevaInfo: teva,
      rinas: rinas,
      dashas: dashas,
      varshaphal: varshaphal,
    );
  }

  /// Calculates the 35-year Lal Kitab Mahadasha & Antardasha schedule.
  List<LalKitabMahadasha> calculateLalKitabDasha({
    required DateTime birthDate,
    int cycles = 3,
  }) {
    final result = <LalKitabMahadasha>[];
    var cursor = birthDate;

    for (int c = 0; c < cycles; c++) {
      for (final item in _dashaSpec) {
        final lord = item.$1;
        final years = item.$2;
        final adLords = item.$3;
        final mdEnd = DateTime(
          cursor.year + years,
          cursor.month,
          cursor.day,
          cursor.hour,
          cursor.minute,
        );
        final totalDays = mdEnd.difference(cursor).inDays;
        final partDays = totalDays / 3.0;
        final antardashas = <LalKitabAntardasha>[];
        var adStart = cursor;
        for (int i = 0; i < 3; i++) {
          final adEnd = i == 2
              ? mdEnd
              : adStart.add(Duration(days: partDays.round()));
          antardashas.add(
            LalKitabAntardasha(
              lord: adLords[i],
              startDate: adStart,
              endDate: adEnd,
            ),
          );
          adStart = adEnd;
        }
        result.add(
          LalKitabMahadasha(
            lord: lord,
            years: years,
            startDate: cursor,
            endDate: mdEnd,
            antardashas: antardashas,
          ),
        );
        cursor = mdEnd;
      }
    }
    return result;
  }

  /// Computes Lal Kitab Varshaphal house placements for [age] (1-based) and 12 monthly charts.
  LalKitabVarshaphalChart calculateLalKitabVarshaphal({
    required Map<Planet, int> natalHouses,
    required int age,
  }) {
    final col = ((age - 1) % 12 + 12) % 12;
    final annualHouses = <Planet, int>{};
    for (final e in natalHouses.entries) {
      annualHouses[e.key] = _varshaphalHouseTable[e.value - 1][col];
    }

    final monthlyCharts = <Map<Planet, int>>[];
    for (int m = 0; m < 12; m++) {
      final monthMap = <Planet, int>{};
      for (final e in annualHouses.entries) {
        monthMap[e.key] = ((e.value - 1 + m) % 12) + 1;
      }
      monthlyCharts.add(monthMap);
    }

    return LalKitabVarshaphalChart(
      age: age,
      planetHouses: annualHouses,
      monthlyCharts: monthlyCharts,
    );
  }

  static bool _isSleepingHouse(int house, Map<Planet, int> houses) {
    // A house is sleeping if its 7th-from-house has no planet and no aspecting planet
    final opp = ((house - 1 + 6) % 12) + 1;
    return !houses.values.contains(opp) && house == 5;
  }

  static String _lalKitabDignity(Planet p, int house, Planet malik) {
    if (p == malik) return 'Own';
    if (p == Planet.meanNode || p == Planet.ketu) return 'Neutral';
    const friends = {
      Planet.sun: {Planet.moon, Planet.mars, Planet.jupiter},
      Planet.moon: {Planet.sun, Planet.mercury},
      Planet.mars: {Planet.sun, Planet.moon, Planet.jupiter},
      Planet.mercury: {Planet.sun, Planet.venus},
      Planet.jupiter: {Planet.sun, Planet.moon, Planet.mars},
      Planet.venus: {Planet.mercury, Planet.saturn},
      Planet.saturn: {Planet.mercury, Planet.venus},
    };
    if (friends[p]?.contains(malik) ?? false) return 'Friend';
    return 'Enemy';
  }

  static LalKitabTevaInfo _evaluateTeva(
    Map<Planet, int> houses,
    VedicChart chart,
    DateTime birthDate,
  ) {
    final rahuH = houses[Planet.meanNode];
    final ketuH = houses[Planet.ketu];
    final moonH = houses[Planet.moon];
    final satH = houses[Planet.saturn];
    final jupH = houses[Planet.jupiter];
    final sunH = houses[Planet.sun];

    final rahuKetuDharmi =
        rahuH == 4 || ketuH == 4 || rahuH == moonH || ketuH == moonH;
    final satDharmi = satH == 11 || satH == jupH;
    final isDharmi = rahuKetuDharmi && satDharmi;
    final isRatandh = satH == 7 && sunH == 4;

    final in10th = houses.entries.where((e) => e.value == 10).toList();
    final isAndhi =
        in10th.length >= 2 &&
        in10th.any((e) => e.key == Planet.saturn || e.key == Planet.meanNode) &&
        in10th.any((e) => e.key == Planet.sun || e.key == Planet.moon);

    final ageNow = DateTime.now().difference(birthDate).inDays / 365.25;
    final isNabalig = ageNow < 12.0;

    return LalKitabTevaInfo(
      isDharmi: isDharmi,
      isRatandh: isRatandh,
      isAndhi: isAndhi,
      isNabalig: isNabalig,
    );
  }

  static List<LalKitabRinaResult> _evaluateRinas(Map<Planet, int> houses) {
    final sun = houses[Planet.sun];
    final moon = houses[Planet.moon];
    final mars = houses[Planet.mars];
    final merc = houses[Planet.mercury];
    final ven = houses[Planet.venus];
    final sat = houses[Planet.saturn];
    final rahu = houses[Planet.meanNode];
    final ketu = houses[Planet.ketu];

    return [
      LalKitabRinaResult(
        type: LalKitabRinaType.pitru,
        isPresent:
            {2, 5, 9, 12}.contains(ven) ||
            {2, 5, 9, 12}.contains(merc) ||
            {2, 5, 9, 12}.contains(rahu),
        reason: 'Venus, Mercury, or Rahu in house 2, 5, 9, or 12',
      ),
      LalKitabRinaResult(
        type: LalKitabRinaType.sway,
        isPresent: ven == 5 || sat == 5 || rahu == 5 || ketu == 5,
        reason: 'Venus, Saturn, Rahu, or Ketu in house 5',
      ),
      LalKitabRinaResult(
        type: LalKitabRinaType.matri,
        isPresent: ketu == 4,
        reason: 'Ketu in house 4',
      ),
      LalKitabRinaResult(
        type: LalKitabRinaType.patni,
        isPresent:
            sun == 2 ||
            sun == 7 ||
            moon == 2 ||
            moon == 7 ||
            rahu == 2 ||
            rahu == 7,
        reason: 'Sun, Moon, or Rahu in house 2 or 7',
      ),
      LalKitabRinaResult(
        type: LalKitabRinaType.sambandhi,
        isPresent: (merc == 1 || merc == 8) && (ketu == 1 || ketu == 8),
        reason: 'Mercury and Ketu in house 1 or 8',
      ),
      LalKitabRinaResult(
        type: LalKitabRinaType.putri,
        isPresent: moon == 3 || moon == 6,
        reason: 'Moon in house 3 or 6',
      ),
      LalKitabRinaResult(
        type: LalKitabRinaType.jalimana,
        isPresent:
            (sun == 10 || sun == 11) &&
            (moon == 10 || moon == 11) &&
            (mars == 10 || mars == 11),
        reason: 'Sun, Moon, and Mars in houses 10 and 11',
      ),
      LalKitabRinaResult(
        type: LalKitabRinaType.ajanma,
        isPresent: sun == 12 && ven == 12 && mars == 12,
        reason: 'Sun, Venus, and Mars in house 12',
      ),
      LalKitabRinaResult(
        type: LalKitabRinaType.kudrati,
        isPresent: moon == 6 && mars == 6,
        reason: 'Moon and Mars in house 6',
      ),
    ];
  }
}
