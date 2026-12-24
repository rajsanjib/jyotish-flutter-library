import '../exceptions/jyotish_exception.dart';

import 'package:jyotish/src/systems/dasha.dart';
import 'package:jyotish/src/systems/jaimini_service.dart';
import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/models/vedic_chart.dart';

/// Internal helper class for Vimshottari planet info.
class _VimshottariPlanetInfo {
  const _VimshottariPlanetInfo(this.planet, this.name, this.years);
  final Planet planet;
  final String name;
  final double years;
}

/// Service for calculating Vedic dasha periods.
///
/// Supports Vimshottari, Yogini, Chara, Narayana, Ashtottari, and Kalachakra dasha systems.
class DashaService {
  /// Default year length (Julian year: 365.25 days)
  static const double defaultYearLength = 365.25;

  /// Gregorian solar year length (365.2425 days)
  static const double gregorianYearLength = 365.2425;

  /// Sidereal solar year length (365.256363 days)
  static const double siderealYearLength = 365.256363;

  /// Traditional Savana year length (360 days)
  static const double savanaYearLength = 360.0;

  /// Lunar synodic year length (354.36707 days)
  static const double lunarYearLength = 354.36707;

  static double _resolveYearLength(
    double yearLength,
    DashaYearType? yearType,
  ) => yearType?.days ?? yearLength;

  /// Vimshottari dasha sequence: Sun, Moon, Mars, Rahu, Jupiter, Saturn, Mercury, Ketu, Venus
  static const List<Planet> vimshottariSequence = [
    Planet.sun,
    Planet.moon,
    Planet.mars,
    Planet.meanNode, // Rahu
    Planet.jupiter,
    Planet.saturn,
    Planet.mercury,
    Planet.ketu,
    Planet.venus,
  ];

  static const List<_VimshottariPlanetInfo> _vimshottariPlanets = [
    _VimshottariPlanetInfo(Planet.sun, 'Sun', 6.0),
    _VimshottariPlanetInfo(Planet.moon, 'Moon', 10.0),
    _VimshottariPlanetInfo(Planet.mars, 'Mars', 7.0),
    _VimshottariPlanetInfo(Planet.meanNode, 'Rahu', 18.0),
    _VimshottariPlanetInfo(Planet.jupiter, 'Jupiter', 16.0),
    _VimshottariPlanetInfo(Planet.saturn, 'Saturn', 19.0),
    _VimshottariPlanetInfo(Planet.mercury, 'Mercury', 17.0),
    _VimshottariPlanetInfo(Planet.ketu, 'Ketu', 7.0),
    _VimshottariPlanetInfo(Planet.venus, 'Venus', 20.0),
  ];

  static const List<int> _nakshatraDashaLordIndex = [
    7, 8, 0, 1, 2, 3, 4, 5, 6, // 1-9
    7, 8, 0, 1, 2, 3, 4, 5, 6, // 10-18
    7, 8, 0, 1, 2, 3, 4, 5, 6, // 19-27
  ];

  static const List<String> _nakshatraNames = [
    'Ashwini',
    'Bharani',
    'Krittika',
    'Rohini',
    'Mrigashira',
    'Ardra',
    'Punarvasu',
    'Pushya',
    'Ashlesha',
    'Magha',
    'Purva Phalguni',
    'Uttara Phalguni',
    'Hasta',
    'Chitra',
    'Swati',
    'Vishakha',
    'Anuradha',
    'Jyeshtha',
    'Mula',
    'Purva Ashadha',
    'Uttara Ashadha',
    'Shravana',
    'Dhanishta',
    'Shatabhisha',
    'Purva Bhadrapada',
    'Uttara Bhadrapada',
    'Revati',
  ];

  /// Calculates Vimshottari Dasha from birth details.
  DashaResult calculateVimshottariDasha({
    required double moonLongitude,
    required DateTime birthDateTime,
    int levels = 3,
    int? birthTimeUncertainty,
    double yearLength = defaultYearLength,
    DashaYearType? yearType,
  }) {
    final resolvedYearLength = _resolveYearLength(yearLength, yearType);
    const nakshatraWidth = 360.0 / 27;
    final nakshatraIndex = (moonLongitude / nakshatraWidth).floor() % 27;
    final positionInNakshatra = moonLongitude % nakshatraWidth;
    final pada = (positionInNakshatra / (nakshatraWidth / 4)).floor() + 1;
    final startingLordIndex = _nakshatraDashaLordIndex[nakshatraIndex];
    final portionTraversed = positionInNakshatra / nakshatraWidth;
    final portionRemaining = 1.0 - portionTraversed;
    final firstDashaYears = _vimshottariPlanets[startingLordIndex].years;
    final balanceDays = firstDashaYears * resolvedYearLength * portionRemaining;

    final mahadashas = _calculateMahadashas(
      birthDateTime: birthDateTime,
      startingLordIndex: startingLordIndex,
      balanceDays: balanceDays,
      levels: levels,
      yearLength: resolvedYearLength,
    );

    String? precisionWarning;
    if (birthTimeUncertainty != null && birthTimeUncertainty > 0) {
      // A birth-time error moves the Moon along its nakshatra, and the dasha
      // balance is that fractional error multiplied by the first dasha's years.
      // The Moon advances one nakshatra (nakshatraWidth degrees) per synodic
      // day, so one minute of clock error is 1/1440 of a nakshatra.
      //
      // The previous warning reported `uncertainty / 60 * 0.2` days, which for a
      // one-hour uncertainty gave 0.2 days. The real figure is up to
      // 20 years * (1/24) * 365.25 = ~304 days — three orders of magnitude
      // larger — and it propagates to every subsequent dasha boundary because
      // the whole timeline is shifted by the same amount.
      final fractionalError = birthTimeUncertainty / (24 * 60);
      final driftDays = firstDashaYears * fractionalError * resolvedYearLength;
      precisionWarning =
          'Birth time uncertain by $birthTimeUncertainty minutes. '
          'This shifts the Moon by '
          '${(birthTimeUncertainty * nakshatraWidth / (24 * 60)).toStringAsFixed(2)} '
          'degrees and moves every dasha boundary by up to '
          '${driftDays.toStringAsFixed(1)} days.';
    }

    if (resolvedYearLength != defaultYearLength) {
      precisionWarning = precisionWarning != null
          ? '$precisionWarning Using $resolvedYearLength-day year for calculations.'
          : 'Using $resolvedYearLength-day year for calculations.';
    }

    return DashaResult(
      type: DashaType.vimshottari,
      birthDateTime: birthDateTime,
      moonLongitude: moonLongitude,
      birthNakshatra: _nakshatraNames[nakshatraIndex],
      birthPada: pada,
      balanceOfFirstDasha: balanceDays,
      allMahadashas: mahadashas,
      precisionWarning: precisionWarning,
    );
  }

  List<DashaPeriod> _calculateMahadashas({
    required DateTime birthDateTime,
    required int startingLordIndex,
    required double balanceDays,
    required int levels,
    double yearLength = defaultYearLength,
  }) {
    final mahadashas = <DashaPeriod>[];
    var currentDate = birthDateTime;

    for (var cycle = 0; cycle < 2; cycle++) {
      for (var i = 0; i < 9; i++) {
        final lordIndex = (startingLordIndex + i) % 9;
        final planetInfo = _vimshottariPlanets[lordIndex];
        final fullMahadashaDays = planetInfo.years * yearLength;
        final isFirstDasha = (cycle == 0 && i == 0);
        final durationDays = isFirstDasha ? balanceDays : fullMahadashaDays;
        final durationMs = (durationDays * 86400000).round();
        final duration = Duration(milliseconds: durationMs);
        final endDate = currentDate.add(duration);

        List<DashaPeriod> subPeriods = [];
        if (levels >= 2) {
          final elapsedDays = isFirstDasha
              ? (fullMahadashaDays - balanceDays)
              : 0.0;
          subPeriods = _calculateAntardashas(
            mahadashaStart: currentDate,
            fullMahadashaDays: fullMahadashaDays,
            elapsedDays: elapsedDays,
            startingLordIndex: lordIndex,
            levels: levels,
            yearLength: yearLength,
          );
        }

        mahadashas.add(
          DashaPeriod(
            lord: planetInfo.planet,
            lordName: planetInfo.name,
            startDate: currentDate,
            endDate: endDate,
            duration: duration,
            level: 0,
            subPeriods: subPeriods,
          ),
        );
        currentDate = endDate;
      }
    }
    return mahadashas;
  }

  List<DashaPeriod> _calculateAntardashas({
    required DateTime mahadashaStart,
    required double fullMahadashaDays,
    required double elapsedDays,
    required int startingLordIndex,
    required int levels,
    double yearLength = defaultYearLength,
  }) {
    final antardashas = <DashaPeriod>[];
    var currentDate = mahadashaStart;
    var accumulatedDays = 0.0;

    for (var i = 0; i < 9; i++) {
      final lordIndex = (startingLordIndex + i) % 9;
      final planetInfo = _vimshottariPlanets[lordIndex];
      final antarFullDays = fullMahadashaDays * (planetInfo.years / 120.0);
      final antarStart = accumulatedDays;
      final antarEnd = accumulatedDays + antarFullDays;
      accumulatedDays = antarEnd;

      if (antarEnd <= elapsedDays) {
        continue;
      }

      final isRunningAtStart =
          antarStart <= elapsedDays && antarEnd > elapsedDays;
      final remainingDays = isRunningAtStart
          ? (antarEnd - elapsedDays)
          : antarFullDays;
      final elapsedInThisAntar = isRunningAtStart
          ? (elapsedDays - antarStart)
          : 0.0;

      final duration = Duration(
        milliseconds: (remainingDays * 86400000).round(),
      );
      final endDate = currentDate.add(duration);

      List<DashaPeriod> subPeriods = [];
      if (levels >= 3) {
        subPeriods = _calculatePratyantardashas(
          antardashaStart: currentDate,
          fullAntardashaDays: antarFullDays,
          elapsedDays: elapsedInThisAntar,
          startingLordIndex: lordIndex,
          levels: levels,
        );
      }

      antardashas.add(
        DashaPeriod(
          lord: planetInfo.planet,
          lordName: planetInfo.name,
          startDate: currentDate,
          endDate: endDate,
          duration: duration,
          level: 1,
          subPeriods: subPeriods,
        ),
      );
      currentDate = endDate;
    }
    return antardashas;
  }

  List<DashaPeriod> _calculatePratyantardashas({
    required DateTime antardashaStart,
    required double fullAntardashaDays,
    required double elapsedDays,
    required int startingLordIndex,
    required int levels,
  }) {
    final pratyantardashas = <DashaPeriod>[];
    var currentDate = antardashaStart;
    var accumulatedDays = 0.0;

    for (var i = 0; i < 9; i++) {
      final lordIndex = (startingLordIndex + i) % 9;
      final planetInfo = _vimshottariPlanets[lordIndex];
      final pratyantharFullDays =
          fullAntardashaDays * (planetInfo.years / 120.0);
      final pratStart = accumulatedDays;
      final pratEnd = accumulatedDays + pratyantharFullDays;
      accumulatedDays = pratEnd;

      if (pratEnd <= elapsedDays) {
        continue;
      }

      final isRunningAtStart =
          pratStart <= elapsedDays && pratEnd > elapsedDays;
      final remainingDays = isRunningAtStart
          ? (pratEnd - elapsedDays)
          : pratyantharFullDays;
      final elapsedInThisPrat = isRunningAtStart
          ? (elapsedDays - pratStart)
          : 0.0;

      final duration = Duration(
        milliseconds: (remainingDays * 86400000).round(),
      );
      final endDate = currentDate.add(duration);

      List<DashaPeriod> subPeriods = [];
      if (levels >= 4) {
        subPeriods = _calculateSookshmadashas(
          pratyantharStart: currentDate,
          fullPratyantharDays: pratyantharFullDays,
          elapsedDays: elapsedInThisPrat,
          startingLordIndex: lordIndex,
          levels: levels,
        );
      }

      pratyantardashas.add(
        DashaPeriod(
          lord: planetInfo.planet,
          lordName: planetInfo.name,
          startDate: currentDate,
          endDate: endDate,
          duration: duration,
          level: 2,
          subPeriods: subPeriods,
        ),
      );
      currentDate = endDate;
    }
    return pratyantardashas;
  }

  List<DashaPeriod> _calculateSookshmadashas({
    required DateTime pratyantharStart,
    required double fullPratyantharDays,
    required double elapsedDays,
    required int startingLordIndex,
    required int levels,
  }) {
    final sookshmadashas = <DashaPeriod>[];
    var currentDate = pratyantharStart;
    var accumulatedDays = 0.0;

    for (var i = 0; i < 9; i++) {
      final lordIndex = (startingLordIndex + i) % 9;
      final planetInfo = _vimshottariPlanets[lordIndex];
      final sookshmaFullDays = fullPratyantharDays * (planetInfo.years / 120.0);
      final sookStart = accumulatedDays;
      final sookEnd = accumulatedDays + sookshmaFullDays;
      accumulatedDays = sookEnd;

      if (sookEnd <= elapsedDays) {
        continue;
      }

      final isRunningAtStart =
          sookStart <= elapsedDays && sookEnd > elapsedDays;
      final remainingDays = isRunningAtStart
          ? (sookEnd - elapsedDays)
          : sookshmaFullDays;
      final elapsedInThisSook = isRunningAtStart
          ? (elapsedDays - sookStart)
          : 0.0;

      final duration = Duration(
        milliseconds: (remainingDays * 86400000).round(),
      );
      final endDate = currentDate.add(duration);

      List<DashaPeriod> subPeriods = [];
      if (levels >= 5) {
        subPeriods = _calculatePranadashas(
          sookshmaStart: currentDate,
          fullSookshmaDays: sookshmaFullDays,
          elapsedDays: elapsedInThisSook,
          startingLordIndex: lordIndex,
        );
      }

      sookshmadashas.add(
        DashaPeriod(
          lord: planetInfo.planet,
          lordName: planetInfo.name,
          startDate: currentDate,
          endDate: endDate,
          duration: duration,
          level: 3,
          subPeriods: subPeriods,
        ),
      );
      currentDate = endDate;
    }
    return sookshmadashas;
  }

  List<DashaPeriod> _calculatePranadashas({
    required DateTime sookshmaStart,
    required double fullSookshmaDays,
    required double elapsedDays,
    required int startingLordIndex,
  }) {
    final pranadashas = <DashaPeriod>[];
    var currentDate = sookshmaStart;
    var accumulatedDays = 0.0;

    for (var i = 0; i < 9; i++) {
      final lordIndex = (startingLordIndex + i) % 9;
      final planetInfo = _vimshottariPlanets[lordIndex];
      final pranaFullDays = fullSookshmaDays * (planetInfo.years / 120.0);
      final pranaStart = accumulatedDays;
      final pranaEnd = accumulatedDays + pranaFullDays;
      accumulatedDays = pranaEnd;

      if (pranaEnd <= elapsedDays) {
        continue;
      }

      final isRunningAtStart =
          pranaStart <= elapsedDays && pranaEnd > elapsedDays;
      final remainingDays = isRunningAtStart
          ? (pranaEnd - elapsedDays)
          : pranaFullDays;

      final duration = Duration(
        milliseconds: (remainingDays * 86400000).round(),
      );
      final endDate = currentDate.add(duration);

      pranadashas.add(
        DashaPeriod(
          lord: planetInfo.planet,
          lordName: planetInfo.name,
          startDate: currentDate,
          endDate: endDate,
          duration: duration,
          level: 4,
          subPeriods: const [],
        ),
      );
      currentDate = endDate;
    }
    return pranadashas;
  }

  /// Calculates Yogini Dasha.
  DashaResult calculateYoginiDasha({
    required double moonLongitude,
    required DateTime birthDateTime,
    int levels = 3,
    int? birthTimeUncertainty,
    double yearLength = defaultYearLength,
    DashaYearType? yearType,
  }) {
    final resolvedYearLength = _resolveYearLength(yearLength, yearType);
    const nakshatraWidth = 360.0 / 27;
    final nakshatraIndex = (moonLongitude / nakshatraWidth).floor() % 27;
    final positionInNakshatra = moonLongitude % nakshatraWidth;
    final startingYoginiIndex = (nakshatraIndex + 3) % 8;
    final portionRemaining = 1.0 - (positionInNakshatra / nakshatraWidth);
    final firstDashaYears = Yogini.values[startingYoginiIndex].years;
    final balanceDays = firstDashaYears * resolvedYearLength * portionRemaining;

    final mahadashas = <DashaPeriod>[];
    var currentDate = birthDateTime;

    for (var cycle = 0; cycle < 4; cycle++) {
      for (var i = 0; i < 8; i++) {
        final idx = (startingYoginiIndex + i) % 8;
        final yogini = Yogini.values[idx];
        final double durationDays = (cycle == 0 && i == 0)
            ? balanceDays
            : yogini.years * resolvedYearLength;
        final durationMs = (durationDays * 86400000).round();
        final duration = Duration(milliseconds: durationMs);
        final endDate = currentDate.add(duration);

        List<DashaPeriod> subPeriods = [];
        if (levels >= 2) {
          subPeriods = _calculateYoginiAntardashas(
            mahadashaStart: currentDate,
            mahadashaDays: durationDays,
            startingYoginiIndex: idx,
            levels: levels,
          );
        }

        mahadashas.add(
          DashaPeriod(
            lord: yogini.planet,
            lordName: yogini.name,
            startDate: currentDate,
            endDate: endDate,
            duration: duration,
            level: 0,
            subPeriods: subPeriods,
          ),
        );
        currentDate = endDate;
      }
    }

    return DashaResult(
      type: DashaType.yogini,
      birthDateTime: birthDateTime,
      moonLongitude: moonLongitude,
      birthNakshatra: _nakshatraNames[nakshatraIndex],
      birthPada: (positionInNakshatra / (nakshatraWidth / 4)).floor() + 1,
      balanceOfFirstDasha: balanceDays,
      allMahadashas: mahadashas,
      precisionWarning: birthTimeUncertainty != null && birthTimeUncertainty > 0
          ? 'Birth time uncertain by $birthTimeUncertainty minutes. '
                'Dasha timing may vary by up to ${(birthTimeUncertainty / 60 * 0.2).toStringAsFixed(1)} days.'
          : null,
    );
  }

  List<DashaPeriod> _calculateYoginiAntardashas({
    required DateTime mahadashaStart,
    required double mahadashaDays,
    required int startingYoginiIndex,
    required int levels,
  }) {
    final antardashas = <DashaPeriod>[];
    var currentDate = mahadashaStart;

    for (var i = 0; i < 8; i++) {
      final idx = (startingYoginiIndex + i) % 8;
      final yogini = Yogini.values[idx];
      final durationDays = mahadashaDays * (yogini.years / 36.0);
      final durationMs = (durationDays * 86400000).round();
      final endDate = currentDate.add(Duration(milliseconds: durationMs));

      List<DashaPeriod> subPeriods = [];
      if (levels >= 3) {
        subPeriods = _calculateYoginiPratyantardashas(
          antardashaStart: currentDate,
          antardashaDays: durationDays,
          startingYoginiIndex: idx,
        );
      }

      antardashas.add(
        DashaPeriod(
          lord: yogini.planet,
          lordName: yogini.name,
          startDate: currentDate,
          endDate: endDate,
          duration: Duration(milliseconds: durationMs),
          level: 1,
          subPeriods: subPeriods,
        ),
      );
      currentDate = endDate;
    }
    return antardashas;
  }

  List<DashaPeriod> _calculateYoginiPratyantardashas({
    required DateTime antardashaStart,
    required double antardashaDays,
    required int startingYoginiIndex,
  }) {
    final pratyantardashas = <DashaPeriod>[];
    var currentDate = antardashaStart;

    for (var i = 0; i < 8; i++) {
      final idx = (startingYoginiIndex + i) % 8;
      final yogini = Yogini.values[idx];
      final durationDays = antardashaDays * (yogini.years / 36.0);
      final durationMs = (durationDays * 86400000).round();
      final endDate = currentDate.add(Duration(milliseconds: durationMs));

      pratyantardashas.add(
        DashaPeriod(
          lord: yogini.planet,
          lordName: yogini.name,
          startDate: currentDate,
          endDate: endDate,
          duration: Duration(milliseconds: durationMs),
          level: 2,
          subPeriods: const [],
        ),
      );
      currentDate = endDate;
    }
    return pratyantardashas;
  }

  /// Calculates Chara Dasha (Jaimini system).
  CharaDashaResult calculateCharaDasha(
    VedicChart chart, {
    int levels = 3,
    double yearLength = defaultYearLength,
    DashaYearType? yearType,
  }) {
    final resolvedYearLength = _resolveYearLength(yearLength, yearType);
    final ascendantSign = Rashi.fromLongitude(chart.houses.ascendant);
    final isDirect = ascendantSign.isOdd;
    final sequence = <Rashi>[];

    for (var i = 0; i < 12; i++) {
      final idx = isDirect
          ? (ascendantSign.number + i) % 12
          : (ascendantSign.number - i + 12) % 12;
      sequence.add(Rashi.fromIndex(idx));
    }

    final mahadashas = <DashaPeriod>[];
    var currentDate = chart.dateTime;

    for (final sign in sequence) {
      final years = _calculateCharaDashaYears(sign, chart);
      final durationDays = years * resolvedYearLength;
      final endDate = currentDate.add(Duration(days: durationDays.round()));

      List<DashaPeriod> subPeriods = [];
      if (levels >= 2) {
        subPeriods = _calculateCharaAntardashas(
          sequence: sequence,
          mahadashaStart: currentDate,
          mahadashaEnd: endDate,
          levels: levels - 1,
          chart: chart,
        );
      }

      mahadashas.add(
        DashaPeriod(
          rashi: sign,
          startDate: currentDate,
          endDate: endDate,
          duration: Duration(days: durationDays.round()),
          level: 0,
          subPeriods: subPeriods,
        ),
      );
      currentDate = endDate;
    }

    return CharaDashaResult(
      type: DashaType.chara,
      birthDateTime: chart.dateTime,
      moonLongitude: chart.planets[Planet.moon]?.position.longitude ?? 0,
      birthNakshatra: chart.planets[Planet.moon]?.nakshatra ?? 'Unknown',
      birthPada: chart.planets[Planet.moon]?.pada ?? 0,
      balanceOfFirstDasha: 0,
      allMahadashas: mahadashas,
    );
  }

  List<DashaPeriod> _calculateCharaAntardashas({
    required List<Rashi> sequence,
    required DateTime mahadashaStart,
    required DateTime mahadashaEnd,
    required int levels,
    required VedicChart chart,
    int currentLevel = 1,
  }) {
    if (levels <= 0) return [];
    final totalMs = mahadashaEnd.difference(mahadashaStart).inMilliseconds;
    final totalYears = sequence
        .map((s) => _calculateCharaDashaYears(s, chart))
        .fold(0, (a, b) => a + b);
    if (totalYears == 0) return [];

    final periods = <DashaPeriod>[];
    var current = mahadashaStart;

    for (final sign in sequence) {
      final years = _calculateCharaDashaYears(sign, chart);
      final proportion = years / totalYears;
      final ms = (totalMs * proportion).round();
      final end = current.add(Duration(milliseconds: ms));

      final subPeriods = levels >= 2
          ? _calculateCharaAntardashas(
              sequence: sequence,
              mahadashaStart: current,
              mahadashaEnd: end,
              levels: levels - 1,
              chart: chart,
              currentLevel: currentLevel + 1,
            )
          : <DashaPeriod>[];

      periods.add(
        DashaPeriod(
          rashi: sign,
          startDate: current,
          endDate: end,
          duration: Duration(milliseconds: ms),
          level: currentLevel,
          subPeriods: subPeriods,
        ),
      );
      current = end;
    }
    return periods;
  }

  int _calculateCharaDashaYears(Rashi sign, VedicChart chart) {
    final lord = _getSignLordAdvanced(sign, chart);
    final lordPos = chart.getPlanet(lord)?.position;
    if (lordPos == null) return 0;
    final lordSign = Rashi.fromLongitude(lordPos.longitude);

    final int diff = sign.isOdd
        ? (lordSign.number - sign.number + 12) % 12
        : (sign.number - lordSign.number + 12) % 12;
    return diff == 0 ? 12 : diff;
  }

  /// Calculates Narayana Dasha (Jaimini-style sign dasha).
  NarayanaDashaResult getNarayanaDasha(
    VedicChart chart, {
    int levels = 3,
    double yearLength = defaultYearLength,
    DashaYearType? yearType,
  }) {
    final resolvedYearLength = _resolveYearLength(yearLength, yearType);
    final lagnaSign = Rashi.fromLongitude(chart.houses.ascendant);
    final seventhSign = Rashi.fromIndex((lagnaSign.number + 6) % 12);
    final lagnaStrength = _calculateSignSourceStrength(lagnaSign, chart);
    final seventhStrength = _calculateSignSourceStrength(seventhSign, chart);
    final startingSign = lagnaStrength >= seventhStrength
        ? lagnaSign
        : seventhSign;

    final sequence = <Rashi>[];
    final isOdd = startingSign.isOdd;
    for (var i = 0; i < 12; i++) {
      final idx = isOdd
          ? (startingSign.number + i) % 12
          : (startingSign.number - i + 12) % 12;
      sequence.add(Rashi.fromIndex(idx));
    }

    final mahadashas = <DashaPeriod>[];
    var currentDate = chart.dateTime;

    for (final sign in sequence) {
      final years = _calculateNarayanaDashaYears(sign, chart);
      final durationDays = years * resolvedYearLength;
      final endDate = currentDate.add(Duration(days: durationDays.round()));

      List<DashaPeriod> subPeriods = [];
      if (levels >= 2) {
        subPeriods = _calculateNarayanaSubPeriods(
          sequence: sequence,
          mahadashaStart: currentDate,
          mahadashaEnd: endDate,
          mahadashaSign: sign,
          chart: chart,
          levels: levels - 1,
        );
      }

      mahadashas.add(
        DashaPeriod(
          rashi: sign,
          startDate: currentDate,
          endDate: endDate,
          duration: Duration(days: durationDays.round()),
          level: 0,
          subPeriods: subPeriods,
        ),
      );
      currentDate = endDate;
    }

    return NarayanaDashaResult(
      type: DashaType.narayana,
      birthDateTime: chart.dateTime,
      moonLongitude: chart.planets[Planet.moon]?.position.longitude ?? 0,
      birthNakshatra: chart.planets[Planet.moon]?.nakshatra ?? 'Unknown',
      birthPada: chart.planets[Planet.moon]?.pada ?? 0,
      balanceOfFirstDasha: 0,
      allMahadashas: mahadashas,
    );
  }

  int _calculateNarayanaDashaYears(Rashi sign, VedicChart chart) {
    final lord = _getSignLordAdvanced(sign, chart);
    final lordPos = chart.getPlanet(lord)?.position;
    if (lordPos == null) return 0;
    final lordSign = Rashi.fromLongitude(lordPos.longitude);
    final isOdd = sign.number % 2 != 0;
    final diff = isOdd
        ? (lordSign.number - sign.number + 12) % 12
        : (sign.number - lordSign.number + 12) % 12;
    return diff == 0 ? 12 : diff;
  }

  List<DashaPeriod> _calculateNarayanaSubPeriods({
    required List<Rashi> sequence,
    required DateTime mahadashaStart,
    required DateTime mahadashaEnd,
    required Rashi mahadashaSign,
    required VedicChart chart,
    required int levels,
    int currentLevel = 1,
  }) {
    if (levels <= 0) return [];
    final subPeriods = <DashaPeriod>[];
    final totalDuration = mahadashaEnd.difference(mahadashaStart);
    var currentDate = mahadashaStart;

    final startIdx = sequence.indexOf(mahadashaSign);
    final subSequence = startIdx >= 0
        ? List.generate(12, (i) => sequence[(startIdx + i) % 12])
        : sequence;

    final totalYears = subSequence.fold<int>(
      0,
      (sum, s) => sum + _calculateNarayanaDashaYears(s, chart),
    );
    final divisor = totalYears > 0 ? totalYears.toDouble() : 12.0;

    for (var i = 0; i < subSequence.length; i++) {
      final sign = subSequence[i];
      final years = _calculateNarayanaDashaYears(sign, chart);
      final proportion = years / divisor;
      final duration = (i == subSequence.length - 1)
          ? mahadashaEnd.difference(currentDate)
          : Duration(
              milliseconds: (totalDuration.inMilliseconds * proportion).round(),
            );
      final endDate = (i == subSequence.length - 1)
          ? mahadashaEnd
          : currentDate.add(duration);

      final nextSubPeriods = levels >= 2
          ? _calculateNarayanaSubPeriods(
              sequence: sequence,
              mahadashaStart: currentDate,
              mahadashaEnd: endDate,
              mahadashaSign: sign,
              chart: chart,
              levels: levels - 1,
              currentLevel: currentLevel + 1,
            )
          : const <DashaPeriod>[];

      subPeriods.add(
        DashaPeriod(
          rashi: sign,
          startDate: currentDate,
          endDate: endDate,
          duration: duration,
          level: currentLevel,
          subPeriods: nextSubPeriods,
        ),
      );
      currentDate = endDate;
    }
    return subPeriods;
  }

  bool isAshtottariApplicable(VedicChart chart) {
    final lagnaSign = Rashi.fromLongitude(chart.houses.ascendant);
    final lagnaLord = _getSignLord(lagnaSign.number);
    if (lagnaLord == null) return false;

    final lagnaLordInfo = chart.planets[lagnaLord];
    final rahuInfo = chart.rahu;

    if (lagnaLordInfo != null) {
      int houseDiff = rahuInfo.house - lagnaLordInfo.house;
      if (houseDiff < 0) houseDiff += 12;
      final houseDistance = houseDiff + 1;
      if ([1, 4, 5, 7, 9, 10].contains(houseDistance)) return true;
    }

    final sunInfo = chart.planets[Planet.sun];
    final moonInfo = chart.planets[Planet.moon];
    if (sunInfo != null && moonInfo != null) {
      double diff = moonInfo.position.longitude - sunInfo.position.longitude;
      if (diff < 0) diff += 360;
      if (diff > 180.0 && diff < 360.0) return true;
    }
    return false;
  }

  DashaResult getAshtottariDasha(
    VedicChart chart, {
    AshtottariScheme scheme = AshtottariScheme.ardraAdi,
    bool forceCalculation = false,
    int levels = 2,
    double yearLength = defaultYearLength,
    DashaYearType? yearType,
  }) {
    final resolvedYearLength = _resolveYearLength(yearLength, yearType);
    if (!forceCalculation && !isAshtottariApplicable(chart)) {
      throw JyotishException(
        'Ashtottari Dasha is not applicable for this chart according to BPHS rules.',
      );
    }
    final moonLongitude = chart.planets[Planet.moon]!.longitude;
    final ashtottariSequence = [
      Planet.sun,
      Planet.moon,
      Planet.mars,
      Planet.mercury,
      Planet.saturn,
      Planet.jupiter,
      Planet.meanNode,
      Planet.venus,
    ];
    final ashtottariYears = {
      Planet.sun: 6.0,
      Planet.moon: 15.0,
      Planet.mars: 8.0,
      Planet.mercury: 17.0,
      Planet.saturn: 10.0,
      Planet.jupiter: 19.0,
      Planet.meanNode: 12.0,
      Planet.venus: 21.0,
    };

    const nakshatraWidth = 360.0 / 27;
    final nakshatraIndex = (moonLongitude / nakshatraWidth).floor() % 27;
    final startOffset = scheme == AshtottariScheme.ardraAdi ? 5 : 2;
    final relativeNakIndex = (nakshatraIndex - startOffset + 27) % 27;

    final groups = [4, 3, 4, 3, 3, 3, 3, 4];
    int startingLordIndex = 0;
    int groupStartRelativeNak = 0;
    int groupSize = 4;
    int sum = 0;
    for (var i = 0; i < groups.length; i++) {
      final prevSum = sum;
      sum += groups[i];
      if (relativeNakIndex < sum) {
        startingLordIndex = i;
        groupStartRelativeNak = prevSum;
        groupSize = groups[i];
        break;
      }
    }

    final firstDashaYears =
        ashtottariYears[ashtottariSequence[startingLordIndex]] ?? 6.0;
    final elapsedNakshatrasInGroup = relativeNakIndex - groupStartRelativeNak;
    final elapsedDegreesInGroup =
        elapsedNakshatrasInGroup * nakshatraWidth +
        (moonLongitude % nakshatraWidth);
    final totalGroupDegrees = groupSize * nakshatraWidth;
    final balanceDays =
        firstDashaYears *
        resolvedYearLength *
        (1.0 - (elapsedDegreesInGroup / totalGroupDegrees));

    final mahadashas = <DashaPeriod>[];
    var currentDate = chart.dateTime;

    for (var i = 0; i < 8; i++) {
      final lordIdx = (startingLordIndex + i) % 8;
      final planet = ashtottariSequence[lordIdx];
      final years = ashtottariYears[planet] ?? 6.0;
      final durationDays = i == 0 ? balanceDays : years * resolvedYearLength;
      final duration = Duration(
        milliseconds: (durationDays * 86400000).round(),
      );
      final endDate = currentDate.add(duration);

      final subPeriods = levels >= 2
          ? _calculateAshtottariAntardashas(
              mahadashaStart: currentDate,
              mahadashaDays: durationDays,
              startingLordIndex: lordIdx,
              sequence: ashtottariSequence,
              yearMap: ashtottariYears,
            )
          : const <DashaPeriod>[];

      mahadashas.add(
        DashaPeriod(
          lord: planet,
          startDate: currentDate,
          endDate: endDate,
          duration: duration,
          level: 0,
          subPeriods: subPeriods,
        ),
      );
      currentDate = endDate;
    }

    final nakPada =
        (moonLongitude % nakshatraWidth / (nakshatraWidth / 4)).floor() + 1;

    return DashaResult(
      type: DashaType.ashtottari,
      birthDateTime: chart.dateTime,
      moonLongitude: moonLongitude,
      birthNakshatra: _nakshatraNames[nakshatraIndex],
      birthPada: nakPada,
      balanceOfFirstDasha: balanceDays,
      allMahadashas: mahadashas,
    );
  }

  List<DashaPeriod> _calculateAshtottariAntardashas({
    required DateTime mahadashaStart,
    required double mahadashaDays,
    required int startingLordIndex,
    required List<Planet> sequence,
    required Map<Planet, double> yearMap,
  }) {
    final periods = <DashaPeriod>[];
    var current = mahadashaStart;
    const totalYears = 108.0;

    for (var i = 0; i < 8; i++) {
      final idx = (startingLordIndex + i) % 8;
      final planet = sequence[idx];
      final days = mahadashaDays * ((yearMap[planet] ?? 6.0) / totalYears);
      final ms = (days * 86400000).round();
      final end = current.add(Duration(milliseconds: ms));
      periods.add(
        DashaPeriod(
          lord: planet,
          startDate: current,
          endDate: end,
          duration: Duration(milliseconds: ms),
          level: 1,
          subPeriods: const [],
        ),
      );
      current = end;
    }
    return periods;
  }

  Planet? _getSignLord(int signIndex) {
    const signLords = {
      0: Planet.mars,
      1: Planet.venus,
      2: Planet.mercury,
      3: Planet.moon,
      4: Planet.sun,
      5: Planet.mercury,
      6: Planet.venus,
      7: Planet.mars,
      8: Planet.jupiter,
      9: Planet.saturn,
      10: Planet.saturn,
      11: Planet.jupiter,
    };
    return signLords[signIndex];
  }

  DashaResult getKalachakraDasha(
    VedicChart chart, {
    int levels = 1,
    double yearLength = defaultYearLength,
    DashaYearType? yearType,
  }) {
    final resolvedYearLength = _resolveYearLength(yearLength, yearType);
    final moonLongitude = chart.planets[Planet.moon]!.longitude;
    const nakshatraWidth = 360.0 / 27;
    final nakshatraIndex = (moonLongitude / nakshatraWidth).floor() % 27;
    final pada =
        (moonLongitude % nakshatraWidth / (nakshatraWidth / 4)).floor() + 1;
    final groupIdx = (nakshatraIndex / 3).floor();
    final isSavya = groupIdx % 2 == 0;

    final sequence = _getKalachakraSequence(nakshatraIndex, pada, isSavya);
    final mahadashas = <DashaPeriod>[];
    var currentDate = chart.dateTime;

    const padaWidth = nakshatraWidth / 4;
    final posInNakshatra = moonLongitude % nakshatraWidth;
    final posInPada = posInNakshatra % padaWidth;
    final portionRemaining = 1.0 - (posInPada / padaWidth);
    final firstDashaYears = _getKalachakraYears(sequence.first);
    final balanceDays = firstDashaYears * resolvedYearLength * portionRemaining;
    final totalCycleYears = sequence
        .map(_getKalachakraYears)
        .reduce((a, b) => a + b);

    for (var idx = 0; idx < sequence.length; idx++) {
      final sign = sequence[idx];
      final years = _getKalachakraYears(sign);
      final durationDays = (idx == 0)
          ? balanceDays
          : years * resolvedYearLength;
      final duration = Duration(
        milliseconds: (durationDays * 86400000).round(),
      );
      final endDate = currentDate.add(duration);

      List<DashaPeriod> antardashas = [];
      if (levels >= 2) {
        antardashas = _calculateKalachakraAntardashas(
          mahadashaSign: sign,
          sequence: sequence,
          mahadashaStart: currentDate,
          mahadashaDays: durationDays,
          totalCycleYears: totalCycleYears,
        );
      }

      mahadashas.add(
        DashaPeriod(
          rashi: sign,
          startDate: currentDate,
          endDate: endDate,
          duration: duration,
          level: 0,
          subPeriods: antardashas,
        ),
      );
      currentDate = endDate;
    }

    return DashaResult(
      type: DashaType.kalachakra,
      birthDateTime: chart.dateTime,
      moonLongitude: moonLongitude,
      birthNakshatra: _nakshatraNames[nakshatraIndex],
      birthPada: pada,
      balanceOfFirstDasha: balanceDays,
      allMahadashas: mahadashas,
    );
  }

  List<DashaPeriod> _calculateKalachakraAntardashas({
    required Rashi mahadashaSign,
    required List<Rashi> sequence,
    required DateTime mahadashaStart,
    required double mahadashaDays,
    required double totalCycleYears,
  }) {
    final periods = <DashaPeriod>[];
    var current = mahadashaStart;
    final startIndex = sequence.indexOf(mahadashaSign);
    final startIndexToUse = startIndex == -1 ? 0 : startIndex;

    for (var i = 0; i < sequence.length; i++) {
      final idx = (startIndexToUse + i) % sequence.length;
      final sign = sequence[idx];
      final subLordYears = _getKalachakraYears(sign);
      final days = mahadashaDays * (subLordYears / totalCycleYears);
      final ms = (days * 86400000).round();
      final end = current.add(Duration(milliseconds: ms));

      periods.add(
        DashaPeriod(
          rashi: sign,
          startDate: current,
          endDate: end,
          duration: Duration(milliseconds: ms),
          level: 1,
          subPeriods: const [],
        ),
      );
      current = end;
    }
    return periods;
  }

  double _getKalachakraYears(Rashi sign) {
    return switch (sign) {
      Rashi.aries || Rashi.scorpio => 7,
      Rashi.taurus || Rashi.libra => 16,
      Rashi.gemini || Rashi.virgo => 9,
      Rashi.cancer => 21,
      Rashi.leo => 5,
      Rashi.sagittarius || Rashi.pisces => 10,
      Rashi.capricorn || Rashi.aquarius => 4,
    };
  }

  List<Rashi> _getKalachakraSequence(int nakIdx, int pada, bool isSavya) {
    final savyaSequences = [
      [
        Rashi.aries,
        Rashi.taurus,
        Rashi.gemini,
        Rashi.cancer,
        Rashi.leo,
        Rashi.virgo,
        Rashi.libra,
        Rashi.scorpio,
        Rashi.sagittarius,
      ],
      [
        Rashi.capricorn,
        Rashi.aquarius,
        Rashi.pisces,
        Rashi.scorpio,
        Rashi.libra,
        Rashi.virgo,
        Rashi.cancer,
        Rashi.leo,
        Rashi.gemini,
      ],
      [
        Rashi.taurus,
        Rashi.aries,
        Rashi.sagittarius,
        Rashi.capricorn,
        Rashi.aquarius,
        Rashi.pisces,
        Rashi.scorpio,
        Rashi.libra,
        Rashi.virgo,
      ],
      [
        Rashi.cancer,
        Rashi.leo,
        Rashi.gemini,
        Rashi.taurus,
        Rashi.aries,
        Rashi.sagittarius,
        Rashi.capricorn,
        Rashi.aquarius,
        Rashi.pisces,
      ],
    ];
    return isSavya
        ? savyaSequences[(pada - 1) % 4]
        : savyaSequences[(pada - 1) % 4].reversed.toList();
  }

  /// Counts the bodies occupying the sign at [longitude].
  ///
  /// [VedicChart.getPlanetsInHouse] only iterates the seven traditional
  /// planets, so it can never count a lunar node in its own sign. That made the
  /// Mars/Ketu and Saturn/Rahu co-lord comparisons structurally biased towards
  /// the traditional lord: a lone node always scored 0 conjunctions while a
  /// lone Mars or Saturn scored its own presence. Counting the nodes too makes
  /// the two candidates comparable.
  int _countBodiesInSign(VedicChart chart, double? longitude) {
    if (longitude == null) return 0;
    final sign = Rashi.fromLongitude(longitude);
    var count = 0;
    for (final info in chart.planets.values) {
      if (Rashi.fromLongitude(info.longitude) == sign) count++;
    }
    if (Rashi.fromLongitude(chart.rahu.longitude) == sign) count++;
    if (Rashi.fromLongitude(chart.ketu.longitude) == sign) count++;
    return count;
  }

  Planet _getSignLordAdvanced(Rashi sign, VedicChart chart) {
    if (sign == Rashi.scorpio) {
      final mars = chart.getPlanet(Planet.mars);
      final ketu = chart.ketu;
      final marsSignPlanets = _countBodiesInSign(chart, mars?.longitude);
      final ketuSignPlanets = _countBodiesInSign(chart, ketu.longitude);
      if (marsSignPlanets > ketuSignPlanets) return Planet.mars;
      if (ketuSignPlanets > marsSignPlanets) return Planet.ketu;
      return (mars?.longitude ?? 0) % 30 > (ketu.longitude % 30)
          ? Planet.mars
          : Planet.ketu;
    } else if (sign == Rashi.aquarius) {
      final saturn = chart.getPlanet(Planet.saturn);
      final rahu = chart.getPlanet(Planet.meanNode);
      final saturnSignPlanets = _countBodiesInSign(chart, saturn?.longitude);
      final rahuSignPlanets = _countBodiesInSign(chart, rahu?.longitude);
      if (saturnSignPlanets > rahuSignPlanets) return Planet.saturn;
      if (rahuSignPlanets > saturnSignPlanets) return Planet.meanNode;
      return (saturn?.longitude ?? 0) % 30 > (rahu?.longitude ?? 0) % 30
          ? Planet.saturn
          : Planet.meanNode;
    }
    return switch (sign) {
      Rashi.aries || Rashi.scorpio => Planet.mars,
      Rashi.taurus || Rashi.libra => Planet.venus,
      Rashi.gemini || Rashi.virgo => Planet.mercury,
      Rashi.cancer => Planet.moon,
      Rashi.leo => Planet.sun,
      Rashi.sagittarius || Rashi.pisces => Planet.jupiter,
      Rashi.capricorn || Rashi.aquarius => Planet.saturn,
    };
  }

  /// Evaluates Jaimini Rashi strength using the standard 4-tier hierarchy:
  /// 1. Number of planets occupying the sign (including Rahu/Ketu).
  /// 2. Rashi Drishti (sign aspects) from Jupiter, Mercury, or the sign's lord.
  /// 3. Lord's dignity (exalted/own/moolatrikona), Atmakaraka placement, and
  ///    sign modality (Dual > Fixed > Movable).
  /// 4. Higher degree in sign of the sign's lord (tie-breaker).
  double _calculateSignSourceStrength(Rashi sign, VedicChart chart) {
    // Tier 1: Planet count in sign (traditional + Rahu/Ketu)
    var occupantCount = chart.planets.values
        .where((p) => Rashi.fromLongitude(p.longitude) == sign)
        .length;
    if (Rashi.fromLongitude(chart.rahu.longitude) == sign) occupantCount++;
    if (Rashi.fromLongitude(chart.ketu.longitude) == sign) occupantCount++;

    // Tier 2: Rashi Drishti from Jupiter, Mercury, and the sign's lord
    final lord = _getSignLordAdvanced(sign, chart);
    final beneficsAndLord = <Planet>{Planet.jupiter, Planet.mercury, lord};
    var aspectCount = 0;
    for (final p in beneficsAndLord) {
      final pInfo = chart.getPlanet(p);
      if (pInfo == null) continue;
      final pSign = Rashi.fromLongitude(pInfo.longitude);
      if (_hasRashiDrishti(pSign, sign)) {
        aspectCount++;
      }
    }

    // Tier 3: Lord dignity, Atmakaraka, and modality (Dual > Fixed > Movable)
    var tier3 = 0.0;
    final lordInfo = chart.getPlanet(lord);
    if (lordInfo != null) {
      if (lordInfo.dignity == PlanetaryDignity.exalted) tier3 += 30.0;
      if (lordInfo.dignity == PlanetaryDignity.moolaTrikona) tier3 += 25.0;
      if (lordInfo.dignity == PlanetaryDignity.ownSign) tier3 += 20.0;
    }
    final ak = _getAtmakaraka(chart);
    final akInfo = chart.getPlanet(ak);
    if (akInfo != null && Rashi.fromLongitude(akInfo.longitude) == sign) {
      tier3 += 15.0;
    }
    // Dual (2,5,8,11) > Fixed (1,4,7,10) > Movable (0,3,6,9)
    final modality = sign.number % 3;
    tier3 += switch (modality) {
      2 => 3.0, // Dual
      1 => 2.0, // Fixed
      _ => 1.0, // Movable
    };

    // Tier 4: Higher degree in sign of the lord
    final lordDeg = lordInfo != null ? (lordInfo.longitude % 30.0) : 0.0;

    return occupantCount * 1000.0 +
        aspectCount * 100.0 +
        tier3 +
        lordDeg * 0.01;
  }

  /// Jaimini Rashi Drishti: Movable aspects Fixed (except adjacent),
  /// Fixed aspects Movable (except adjacent), Dual aspects other Dual signs.
  bool _hasRashiDrishti(Rashi from, Rashi to) {
    if (from == to) return false;
    final fromMod = from.number % 3; // 0=Movable, 1=Fixed, 2=Dual
    final toMod = to.number % 3;
    if (fromMod == 2) return toMod == 2;
    if (fromMod == 0) {
      return toMod == 1 && (from.number + 1) % 12 != to.number;
    }
    // fromMod == 1 (Fixed)
    return toMod == 0 && (from.number + 11) % 12 != to.number;
  }

  Planet _getAtmakaraka(VedicChart chart) {
    // Delegates to JaiminiService, which implements the canonical eight-karaka
    // scheme with Rahu's traversed degree reversed (30.0 - deg) for retrograde
    // motion and adheres to the chart's configured nodeType.
    return const JaiminiService().getAtmakaraka(chart);
  }

  /// Generates a stream of nested dasha periods lazily to minimize memory footprint.
  /// This is highly useful for scanning or iterating over extremely fine sub-periods
  /// (e.g., down to Pratyantar, Sookshma, or Prana levels) without building a massive
  /// tree in memory.
  ///
  /// [moonLongitude] - The natal Moon longitude.
  /// [birthDateTime] - The birth date and time.
  /// [maxLevel] - The deepest level to generate (0 = Mahadasha, 1 = Antardasha, 2 = Pratyantardasha, etc.).
  /// [yearLength] - Year length in days (default: 365.242199).
  Stream<DashaPeriod> streamVimshottariDasha({
    required double moonLongitude,
    required DateTime birthDateTime,
    int maxLevel = 3,
    double yearLength = defaultYearLength,
    DashaYearType? yearType,
  }) async* {
    final resolvedYearLength = _resolveYearLength(yearLength, yearType);
    const nakshatraWidth = 360.0 / 27;
    final nakshatraIndex = (moonLongitude / nakshatraWidth).floor() % 27;
    final positionInNakshatra = moonLongitude % nakshatraWidth;
    final startingLordIndex = _nakshatraDashaLordIndex[nakshatraIndex];
    final portionTraversed = positionInNakshatra / nakshatraWidth;
    final portionRemaining = 1.0 - portionTraversed;
    final firstDashaYears = _vimshottariPlanets[startingLordIndex].years;
    final balanceDays = firstDashaYears * resolvedYearLength * portionRemaining;

    var currentDate = birthDateTime;

    for (var cycle = 0; cycle < 2; cycle++) {
      for (var i = 0; i < 9; i++) {
        final lordIndex = (startingLordIndex + i) % 9;
        final planetInfo = _vimshottariPlanets[lordIndex];
        final durationDays = (cycle == 0 && i == 0)
            ? balanceDays
            : planetInfo.years * resolvedYearLength;
        final durationMs = (durationDays * 86400000).round();
        final duration = Duration(milliseconds: durationMs);
        final endDate = currentDate.add(duration);

        final mahaPeriod = DashaPeriod(
          lord: planetInfo.planet,
          lordName: planetInfo.name,
          startDate: currentDate,
          endDate: endDate,
          duration: duration,
          level: 0,
        );

        yield mahaPeriod;

        if (maxLevel >= 1) {
          yield* _streamAntardashas(
            parent: mahaPeriod,
            mahadashaDays: durationDays,
            startingLordIndex: lordIndex,
            maxLevel: maxLevel,
            yearLength: resolvedYearLength,
          );
        }

        currentDate = endDate;
      }
    }
  }

  Stream<DashaPeriod> _streamAntardashas({
    required DashaPeriod parent,
    required double mahadashaDays,
    required int startingLordIndex,
    required int maxLevel,
    required double yearLength,
  }) async* {
    var currentDate = parent.startDate;
    const double totalVimshottariYears = 120.0;

    for (var i = 0; i < 9; i++) {
      final lordIndex = (startingLordIndex + i) % 9;
      final planetInfo = _vimshottariPlanets[lordIndex];
      final durationDays =
          (mahadashaDays * planetInfo.years) / totalVimshottariYears;
      final durationMs = (durationDays * 86400000).round();
      final duration = Duration(milliseconds: durationMs);
      final endDate = currentDate.add(duration);

      final antarPeriod = DashaPeriod(
        lord: planetInfo.planet,
        lordName: planetInfo.name,
        startDate: currentDate,
        endDate: endDate,
        duration: duration,
        level: 1,
        parent: parent,
      );

      yield antarPeriod;

      if (maxLevel >= 2) {
        yield* _streamPratyantardashas(
          parent: antarPeriod,
          antardashaDays: durationDays,
          startingLordIndex: lordIndex,
          maxLevel: maxLevel,
          yearLength: yearLength,
        );
      }

      currentDate = endDate;
    }
  }

  Stream<DashaPeriod> _streamPratyantardashas({
    required DashaPeriod parent,
    required double antardashaDays,
    required int startingLordIndex,
    required int maxLevel,
    required double yearLength,
  }) async* {
    var currentDate = parent.startDate;
    const double totalVimshottariYears = 120.0;

    for (var i = 0; i < 9; i++) {
      final lordIndex = (startingLordIndex + i) % 9;
      final planetInfo = _vimshottariPlanets[lordIndex];
      final durationDays =
          (antardashaDays * planetInfo.years) / totalVimshottariYears;
      final durationMs = (durationDays * 86400000).round();
      final duration = Duration(milliseconds: durationMs);
      final endDate = currentDate.add(duration);

      final pratyantarPeriod = DashaPeriod(
        lord: planetInfo.planet,
        lordName: planetInfo.name,
        startDate: currentDate,
        endDate: endDate,
        duration: duration,
        level: 2,
        parent: parent,
      );

      yield pratyantarPeriod;

      if (maxLevel >= 3) {
        yield* _streamSookshmadashas(
          parent: pratyantarPeriod,
          pratyantardashaDays: durationDays,
          startingLordIndex: lordIndex,
          maxLevel: maxLevel,
          yearLength: yearLength,
        );
      }

      currentDate = endDate;
    }
  }

  Stream<DashaPeriod> _streamSookshmadashas({
    required DashaPeriod parent,
    required double pratyantardashaDays,
    required int startingLordIndex,
    required int maxLevel,
    required double yearLength,
  }) async* {
    var currentDate = parent.startDate;
    const double totalVimshottariYears = 120.0;

    for (var i = 0; i < 9; i++) {
      final lordIndex = (startingLordIndex + i) % 9;
      final planetInfo = _vimshottariPlanets[lordIndex];
      final durationDays =
          (pratyantardashaDays * planetInfo.years) / totalVimshottariYears;
      final durationMs = (durationDays * 86400000).round();
      final duration = Duration(milliseconds: durationMs);
      final endDate = currentDate.add(duration);

      final sookshmaPeriod = DashaPeriod(
        lord: planetInfo.planet,
        lordName: planetInfo.name,
        startDate: currentDate,
        endDate: endDate,
        duration: duration,
        level: 3,
        parent: parent,
      );

      yield sookshmaPeriod;

      if (maxLevel >= 4) {
        yield* _streamPranadashas(
          parent: sookshmaPeriod,
          sookshmadashaDays: durationDays,
          startingLordIndex: lordIndex,
          yearLength: yearLength,
        );
      }

      currentDate = endDate;
    }
  }

  Stream<DashaPeriod> _streamPranadashas({
    required DashaPeriod parent,
    required double sookshmadashaDays,
    required int startingLordIndex,
    required double yearLength,
  }) async* {
    var currentDate = parent.startDate;
    const double totalVimshottariYears = 120.0;

    for (var i = 0; i < 9; i++) {
      final lordIndex = (startingLordIndex + i) % 9;
      final planetInfo = _vimshottariPlanets[lordIndex];
      final durationDays =
          (sookshmadashaDays * planetInfo.years) / totalVimshottariYears;
      final durationMs = (durationDays * 86400000).round();
      final duration = Duration(milliseconds: durationMs);
      final endDate = currentDate.add(duration);

      yield DashaPeriod(
        lord: planetInfo.planet,
        lordName: planetInfo.name,
        startDate: currentDate,
        endDate: endDate,
        duration: duration,
        level: 4,
        parent: parent,
      );

      currentDate = endDate;
    }
  }

  /// Calculates **Shoola Dasha** (Jaimini longevity sign dasha).
  ///
  /// Starts from the stronger of the 1st or 7th house from Lagna and proceeds
  /// zodiacally (odd starting sign) or anti-zodiacally (even starting sign),
  /// with each sign receiving a fixed 9-year Mahadasha (108-year total cycle).
  DashaResult getShoolaDasha(
    VedicChart chart, {
    int levels = 2,
    double yearLength = defaultYearLength,
    DashaYearType? yearType,
  }) {
    final resolvedYearLength = _resolveYearLength(yearLength, yearType);
    final lagnaSign = Rashi.fromLongitude(chart.houses.ascendant);
    final seventhSign = Rashi.fromIndex((lagnaSign.number + 6) % 12);
    final lagnaStrength = _calculateSignSourceStrength(lagnaSign, chart);
    final seventhStrength = _calculateSignSourceStrength(seventhSign, chart);
    final startingSign = lagnaStrength >= seventhStrength
        ? lagnaSign
        : seventhSign;

    // Odd signs (0-based even index? Rashi.isOdd is 1-based odd: Aries=0 is odd)
    final isDirect = startingSign.isOdd;
    final sequence = <Rashi>[];
    for (var i = 0; i < 12; i++) {
      final idx = isDirect
          ? (startingSign.number + i) % 12
          : (startingSign.number - i + 12) % 12;
      sequence.add(Rashi.fromIndex(idx));
    }

    const yearsPerSign = 9.0;
    final mahadashas = <DashaPeriod>[];
    var currentDate = chart.dateTime;

    for (final sign in sequence) {
      final durationDays = yearsPerSign * resolvedYearLength;
      final duration = Duration(
        milliseconds: (durationDays * 86400000).round(),
      );
      final endDate = currentDate.add(duration);

      final subPeriods = levels >= 2
          ? _buildUniformSignAntardashas(
              startSign: sign,
              isDirect: isDirect,
              mahadashaStart: currentDate,
              mahadashaDays: durationDays,
            )
          : <DashaPeriod>[];

      mahadashas.add(
        DashaPeriod(
          rashi: sign,
          startDate: currentDate,
          endDate: endDate,
          duration: duration,
          level: 0,
          subPeriods: subPeriods,
        ),
      );
      currentDate = endDate;
    }

    final moonLon = chart.planets[Planet.moon]?.longitude ?? 0.0;
    final nakIdx = (moonLon / (360.0 / 27)).floor() % 27;
    return DashaResult(
      type: DashaType.shoola,
      birthDateTime: chart.dateTime,
      moonLongitude: moonLon,
      birthNakshatra: _nakshatraNames[nakIdx],
      birthPada: ((moonLon % (360.0 / 27)) / (360.0 / 108)).floor() + 1,
      balanceOfFirstDasha: yearsPerSign * resolvedYearLength,
      allMahadashas: mahadashas,
    );
  }

  /// Calculates **Drig Dasha** (Jaimini Rashi-aspect based spiritual dasha).
  ///
  /// Starts from the 9th house from Lagna and traverses signs receiving
  /// Jaimini Rashi Drishti (sign aspects) from the 9th, 10th, 11th, and 12th houses,
  /// using Narayana/Chara sign-duration rules.
  DashaResult getDrigDasha(
    VedicChart chart, {
    int levels = 2,
    double yearLength = defaultYearLength,
    DashaYearType? yearType,
  }) {
    final resolvedYearLength = _resolveYearLength(yearLength, yearType);
    final lagnaSign = Rashi.fromLongitude(chart.houses.ascendant);
    final ninthIndex = (lagnaSign.number + 8) % 12;

    // Build 12-sign Drig sequence: 9th house + signs aspected by 9th, 10th, 11th, 12th
    final visited = <int>{};
    final sequence = <Rashi>[];
    for (var offset = 0; offset < 4; offset++) {
      final seedIdx = (ninthIndex + offset) % 12;
      if (visited.add(seedIdx)) {
        sequence.add(Rashi.fromIndex(seedIdx));
      }
      final seedSign = Rashi.fromIndex(seedIdx);
      final aspected = _getRashiAspectedIndices(seedIdx);
      final ordered = seedSign.isOdd ? aspected : aspected.reversed;
      for (final target in ordered) {
        if (visited.add(target)) {
          sequence.add(Rashi.fromIndex(target));
        }
      }
    }
    for (var i = 0; i < 12; i++) {
      if (visited.add(i)) {
        sequence.add(Rashi.fromIndex(i));
      }
    }

    final mahadashas = <DashaPeriod>[];
    var currentDate = chart.dateTime;
    for (final sign in sequence) {
      final years = _calculateCharaDashaYears(sign, chart).toDouble();
      final durationDays = years * resolvedYearLength;
      final duration = Duration(
        milliseconds: (durationDays * 86400000).round(),
      );
      final endDate = currentDate.add(duration);

      final subPeriods = levels >= 2
          ? _buildUniformSignAntardashas(
              startSign: sign,
              isDirect: sign.isOdd,
              mahadashaStart: currentDate,
              mahadashaDays: durationDays,
            )
          : <DashaPeriod>[];

      mahadashas.add(
        DashaPeriod(
          rashi: sign,
          startDate: currentDate,
          endDate: endDate,
          duration: duration,
          level: 0,
          subPeriods: subPeriods,
        ),
      );
      currentDate = endDate;
    }

    final moonLon = chart.planets[Planet.moon]?.longitude ?? 0.0;
    final nakIdx = (moonLon / (360.0 / 27)).floor() % 27;
    return DashaResult(
      type: DashaType.drig,
      birthDateTime: chart.dateTime,
      moonLongitude: moonLon,
      birthNakshatra: _nakshatraNames[nakIdx],
      birthPada: ((moonLon % (360.0 / 27)) / (360.0 / 108)).floor() + 1,
      balanceOfFirstDasha:
          mahadashas.first.duration.inMilliseconds / 86400000.0,
      allMahadashas: mahadashas,
    );
  }

  List<DashaPeriod> _buildUniformSignAntardashas({
    required Rashi startSign,
    required bool isDirect,
    required DateTime mahadashaStart,
    required double mahadashaDays,
  }) {
    final subDays = mahadashaDays / 12.0;
    final subDuration = Duration(milliseconds: (subDays * 86400000).round());
    final subs = <DashaPeriod>[];
    var cur = mahadashaStart;
    for (var i = 0; i < 12; i++) {
      final idx = isDirect
          ? (startSign.number + i) % 12
          : (startSign.number - i + 12) % 12;
      final end = cur.add(subDuration);
      subs.add(
        DashaPeriod(
          rashi: Rashi.fromIndex(idx),
          startDate: cur,
          endDate: end,
          duration: subDuration,
          level: 1,
        ),
      );
      cur = end;
    }
    return subs;
  }

  List<int> _getRashiAspectedIndices(int signIdx) {
    final mod = signIdx % 3;
    if (mod == 0) {
      // Movable signs aspect all Fixed signs except adjacent
      final adjacent = (signIdx + 1) % 12;
      return [1, 4, 7, 10].where((s) => s != adjacent).toList();
    } else if (mod == 1) {
      // Fixed signs aspect all Movable signs except adjacent
      final adjacent = (signIdx + 11) % 12;
      return [0, 3, 6, 9].where((s) => s != adjacent).toList();
    } else {
      // Dual signs aspect all other Dual signs
      return [2, 5, 8, 11].where((s) => s != signIdx).toList();
    }
  }

  /// Calculates one of the 5 classical Parashari conditional Nakshatra Dashas
  /// (`shodashottari` 116y, `dwadashottari` 112y, `panchottari` 105y,
  /// `shatabdika` 100y, `chaturashitiSama` 84y).
  DashaResult calculateConditionalDasha({
    required VedicChart natalChart,
    required ConditionalDashaType type,
    int levels = 2,
    double yearLength = 365.25,
  }) {
    final moonPos = natalChart.planets[Planet.moon]?.position;
    if (moonPos == null) {
      throw StateError('Moon position not found in chart');
    }
    final moonLon = moonPos.longitude;
    const nakWidth = 360.0 / 27.0;
    final nakIndex = (moonLon / nakWidth).floor() % 27;
    final pada = ((moonLon % nakWidth) / (nakWidth / 4.0)).floor() + 1;
    final remainingFraction = (nakWidth - (moonLon % nakWidth)) / nakWidth;

    final spec = _conditionalSpecs[type]!;
    final lords = spec.lords;
    final years = spec.years;
    final count = lords.length;
    final offset = (nakIndex - spec.startNakshatra + 27) % 27;
    final startIdx = offset % count;

    final firstYears = years[startIdx];
    final balanceDays = firstYears * remainingFraction * yearLength;
    final mahadashas = <DashaPeriod>[];
    var currentStart = natalChart.dateTime;

    for (var i = 0; i < count; i++) {
      final idx = (startIdx + i) % count;
      final lord = lords[idx];
      final periodDays = i == 0 ? balanceDays : years[idx] * yearLength;
      final duration = Duration(milliseconds: (periodDays * 86400000).round());
      final endDate = currentStart.add(duration);

      final subPeriods = <DashaPeriod>[];
      if (levels > 1) {
        final totalCycle = spec.totalYears.toDouble();
        var subStart = currentStart;
        for (var j = 0; j < count; j++) {
          final subIdx = (idx + j) % count;
          final subDays = periodDays * (years[subIdx] / totalCycle);
          final subDur = Duration(milliseconds: (subDays * 86400000).round());
          final subEnd = subStart.add(subDur);
          subPeriods.add(
            DashaPeriod(
              lord: lords[subIdx],
              startDate: subStart,
              endDate: subEnd,
              duration: subDur,
              level: 1,
            ),
          );
          subStart = subEnd;
        }
      }

      mahadashas.add(
        DashaPeriod(
          lord: lord,
          startDate: currentStart,
          endDate: endDate,
          duration: duration,
          level: 0,
          subPeriods: subPeriods,
        ),
      );
      currentStart = endDate;
    }

    return DashaResult(
      type: DashaType.vimshottari,
      birthDateTime: natalChart.dateTime,
      moonLongitude: moonLon,
      birthNakshatra: _nakshatraNames[nakIndex],
      birthPada: pada,
      balanceOfFirstDasha: balanceDays,
      allMahadashas: mahadashas,
    );
  }

  static const _conditionalSpecs =
      <ConditionalDashaType, _ConditionalDashaSpec>{
        ConditionalDashaType.shodashottari: _ConditionalDashaSpec(
          totalYears: 116,
          startNakshatra: 7, // Pushya
          lords: [
            Planet.sun,
            Planet.mars,
            Planet.jupiter,
            Planet.saturn,
            Planet.ketu,
            Planet.moon,
            Planet.mercury,
            Planet.venus,
          ],
          years: [11, 12, 13, 14, 15, 16, 17, 18],
        ),
        ConditionalDashaType.dwadashottari: _ConditionalDashaSpec(
          totalYears: 112,
          startNakshatra: 26, // Revati
          lords: [
            Planet.sun,
            Planet.jupiter,
            Planet.ketu,
            Planet.mercury,
            Planet.meanNode,
            Planet.mars,
            Planet.saturn,
            Planet.moon,
          ],
          years: [7, 9, 11, 13, 15, 17, 19, 21],
        ),
        ConditionalDashaType.panchottari: _ConditionalDashaSpec(
          totalYears: 105,
          startNakshatra: 16, // Anuradha
          lords: [
            Planet.sun,
            Planet.mercury,
            Planet.saturn,
            Planet.mars,
            Planet.venus,
            Planet.moon,
            Planet.jupiter,
          ],
          years: [12, 13, 14, 15, 16, 17, 18],
        ),
        ConditionalDashaType.shatabdika: _ConditionalDashaSpec(
          totalYears: 100,
          startNakshatra: 26, // Revati
          lords: [
            Planet.sun,
            Planet.moon,
            Planet.venus,
            Planet.mercury,
            Planet.jupiter,
            Planet.mars,
            Planet.saturn,
          ],
          years: [5, 5, 10, 10, 20, 20, 30],
        ),
        ConditionalDashaType.chaturashitiSama: _ConditionalDashaSpec(
          totalYears: 84,
          startNakshatra: 14, // Swati
          lords: [
            Planet.sun,
            Planet.moon,
            Planet.mars,
            Planet.mercury,
            Planet.jupiter,
            Planet.venus,
            Planet.saturn,
          ],
          years: [12, 12, 12, 12, 12, 12, 12],
        ),
      };
}

/// Conditional Parashari Nakshatra Dasha systems.
enum ConditionalDashaType {
  shodashottari,
  dwadashottari,
  panchottari,
  shatabdika,
  chaturashitiSama,
}

class _ConditionalDashaSpec {
  const _ConditionalDashaSpec({
    required this.totalYears,
    required this.startNakshatra,
    required this.lords,
    required this.years,
  });

  final int totalYears;
  final int startNakshatra;
  final List<Planet> lords;
  final List<int> years;
}
