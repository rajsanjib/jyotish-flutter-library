import 'package:jyotish/src/models/geographic_location.dart';
import 'package:jyotish/src/muhurta/muhurta.dart';
import 'package:jyotish/src/panchanga/nakshatra.dart';
import 'package:jyotish/src/models/planet.dart';

/// Service for calculating Muhurta (auspicious periods).
///
/// Includes Hora (planetary hours), Choghadiya, and
/// inauspicious periods like Rahukalam, Gulikalam, and Yamagandam.
class MuhurtaService {
  /// Calculates complete Muhurta for a day.
  ///
  /// [date] - The date for calculation
  /// [sunrise] - Sunrise time
  /// [sunset] - Sunset time
  /// [location] - Geographic location
  /// [tithiPeriods] - Optional list of Tithi numbers and their start/end times
  /// [nakshatraPeriods] - Optional list of Nakshatra numbers and their start/end times
  Muhurta calculateMuhurta({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
    required GeographicLocation location,
    List<(int tithiNumber, DateTime start, DateTime end)>? tithiPeriods,
    List<(int nakshatraNumber, DateTime start, DateTime end)>? nakshatraPeriods,
    List<(int nakshatraNumber, DateTime start, DateTime end)>?
    sunNakshatraPeriods,
    List<(int lagnaRashiIndex, DateTime start, DateTime end)>? lagnaPeriods,
  }) {
    // Calculate Hora periods
    final horaPeriods = _calculateHoraPeriods(
      date: date,
      sunrise: sunrise,
      sunset: sunset,
    );

    // Calculate Choghadiya periods
    final choghadiya = _calculateChoghadiya(
      date: date,
      sunrise: sunrise,
      sunset: sunset,
    );

    // Calculate inauspicious periods
    final inauspiciousPeriods = _calculateInauspiciousPeriods(
      date: date,
      sunrise: sunrise,
      sunset: sunset,
      nakshatraPeriods: nakshatraPeriods,
    );

    // Calculate special yogas if periods are provided
    final specialYogas = <SpecialYoga>[];
    if (tithiPeriods != null && nakshatraPeriods != null) {
      specialYogas.addAll(
        calculateSpecialYogas(
          date: date,
          sunrise: sunrise,
          tithiPeriods: tithiPeriods,
          nakshatraPeriods: nakshatraPeriods,
          sunNakshatraPeriods: sunNakshatraPeriods,
          lagnaPeriods: lagnaPeriods,
        ),
      );
    }

    // Get current active periods
    final currentPeriods = <MuhurtaPeriod>[
      ...horaPeriods.where((h) => h.contains(DateTime.now())),
      ...choghadiya.allPeriods.where((c) => c.contains(DateTime.now())),
      ...specialYogas.where(
        (y) =>
            DateTime.now().isAfter(y.startTime) &&
            DateTime.now().isBefore(y.endTime),
      ),
    ];

    return Muhurta(
      date: date,
      location: '${location.latitude}, ${location.longitude}',
      horaPeriods: horaPeriods,
      choghadiya: choghadiya,
      inauspiciousPeriods: inauspiciousPeriods,
      currentPeriods: currentPeriods,
      specialYogas: specialYogas,
    );
  }

  /// Calculates special Muhurta Yogas (Sarvartha Siddhi, Guru Pushya, Ravi Yoga,
  /// Jwalamukhi Yoga, etc.) based on weekday, tithi, and nakshatra combinations.
  List<SpecialYoga> calculateSpecialYogas({
    required DateTime date,
    required DateTime sunrise,
    required List<(int tithiNumber, DateTime start, DateTime end)> tithiPeriods,
    required List<(int nakshatraNumber, DateTime start, DateTime end)>
    nakshatraPeriods,
    List<(int nakshatraNumber, DateTime start, DateTime end)>?
    sunNakshatraPeriods,
    List<(int lagnaRashiIndex, DateTime start, DateTime end)>? lagnaPeriods,
  }) {
    final yogas = <SpecialYoga>[];
    final weekday = _getVedicWeekday(date, sunrise);
    final nextSunrise = sunrise.add(const Duration(days: 1));

    // 1. Sarvartha Siddhi & Amrit Siddhi (Weekday + Nakshatra)
    final allowedNakshatras =
        MuhurtaConstants.sarvarthaSiddhiWeekdayNakshatras[weekday] ?? [];
    final amritNakshatra =
        MuhurtaConstants.amritSiddhiWeekdayNakshatra[weekday];

    for (final nak in nakshatraPeriods) {
      // Find intersection with the Vedic day (sunrise to sunrise)
      final start = nak.$2.isAfter(sunrise) ? nak.$2 : sunrise;
      final end = nak.$3.isBefore(nextSunrise) ? nak.$3 : nextSunrise;

      if (start.isBefore(end)) {
        // Sarvartha Siddhi
        if (allowedNakshatras.contains(nak.$1)) {
          yogas.add(
            SpecialYoga(
              type: SpecialYogaType.sarvarthaSiddhi,
              startTime: start,
              endTime: end,
            ),
          );
        }

        // Amrit Siddhi
        if (nak.$1 == amritNakshatra) {
          yogas.add(
            SpecialYoga(
              type: SpecialYogaType.amritSiddhi,
              startTime: start,
              endTime: end,
            ),
          );

          // Guru Pushya special case
          if (weekday == 4 && nak.$1 == 8) {
            yogas.add(
              SpecialYoga(
                type: SpecialYogaType.guruPushya,
                startTime: start,
                endTime: end,
              ),
            );
          }
          // Ravi Pushya special case
          else if (weekday == 0 && nak.$1 == 8) {
            yogas.add(
              SpecialYoga(
                type: SpecialYogaType.raviPushya,
                startTime: start,
                endTime: end,
              ),
            );
          }
        }
      }
    }

    // 2. Dwi Pushkar & Tri Pushkar (Weekday + Tithi + Nakshatra)
    // Only on Sunday, Tuesday, Saturday
    if (weekday == 0 || weekday == 2 || weekday == 6) {
      for (final tithi in tithiPeriods) {
        // Bhadra Tithis: 2, 7, 12 of either Paksha
        final tNum = tithi.$1;
        final isBhadraTithi =
            (tNum == 2 ||
            tNum == 7 ||
            tNum == 12 ||
            tNum == 17 ||
            tNum == 22 ||
            tNum == 27);

        if (isBhadraTithi) {
          for (final nak in nakshatraPeriods) {
            // Find intersection of Weekday (sunrise-sunrise), Tithi, and Nakshatra
            var start = tithi.$2.isAfter(nak.$2) ? tithi.$2 : nak.$2;
            start = start.isAfter(sunrise) ? start : sunrise;

            var end = tithi.$3.isBefore(nak.$3) ? tithi.$3 : nak.$3;
            end = end.isBefore(nextSunrise) ? end : nextSunrise;

            if (start.isBefore(end)) {
              // Dwi Pushkar
              if (MuhurtaConstants.dwiPushkarNakshatras.contains(nak.$1)) {
                yogas.add(
                  SpecialYoga(
                    type: SpecialYogaType.dwiPushkar,
                    startTime: start,
                    endTime: end,
                  ),
                );
              }

              // Tri Pushkar
              if (MuhurtaConstants.triPushkarNakshatras.contains(nak.$1)) {
                yogas.add(
                  SpecialYoga(
                    type: SpecialYogaType.triPushkar,
                    startTime: start,
                    endTime: end,
                  ),
                );
              }
            }
          }
        }
      }
    }

    // Jwalamukhi Yoga: (Pratipada+Mula, Panchami+Bharani, Ashtami+Krittika,
    // Navami+Rohini, Dashami+Ashlesha) — using 1-based Tithi (1-15) & Nakshatra (1-27).
    const jwalamukhiPairs = <int, int>{
      1: 19, // Pratipada + Mula
      5: 2, // Panchami + Bharani
      8: 3, // Ashtami + Krittika
      9: 4, // Navami + Rohini
      10: 9, // Dashami + Ashlesha
    };
    for (final tithi in tithiPeriods) {
      final tithiInPaksha = ((tithi.$1 - 1) % 15) + 1;
      final reqNak = jwalamukhiPairs[tithiInPaksha];
      if (reqNak == null) continue;
      for (final nak in nakshatraPeriods) {
        if (nak.$1 != reqNak) continue;
        final start = tithi.$2.isAfter(nak.$2) ? tithi.$2 : nak.$2;
        final end = tithi.$3.isBefore(nak.$3) ? tithi.$3 : nak.$3;
        if (start.isBefore(end)) {
          yogas.add(
            SpecialYoga(
              type: SpecialYogaType.jwalamukhi,
              startTime: start,
              endTime: end,
            ),
          );
        }
      }
    }

    // Ravi Yoga: Moon's Nakshatra is 4th, 6th, 9th, 10th, 13th, or 20th from Sun's Nakshatra.
    if (sunNakshatraPeriods != null) {
      const raviOffsets = {4, 6, 9, 10, 13, 20};
      for (final sunNak in sunNakshatraPeriods) {
        for (final moonNak in nakshatraPeriods) {
          final offset = ((moonNak.$1 - sunNak.$1) % 27 + 27) % 27 + 1;
          if (!raviOffsets.contains(offset)) continue;
          final start = sunNak.$2.isAfter(moonNak.$2) ? sunNak.$2 : moonNak.$2;
          final end = sunNak.$3.isBefore(moonNak.$3) ? sunNak.$3 : moonNak.$3;
          if (start.isBefore(end)) {
            yogas.add(
              SpecialYoga(
                type: SpecialYogaType.raviYoga,
                startTime: start,
                endTime: end,
              ),
            );
          }
        }
      }

      // Gajachchhaya Yoga (Pitru Paksha):
      // 1) Sun in Hasta (13) + Krishna Trayodashi (28) + Moon in Magha (10)
      // 2) Sun in Hasta (13) + Amavasya (30) + Moon in Hasta (13)
      for (final sunNak in sunNakshatraPeriods) {
        if (sunNak.$1 != 13) continue;
        for (final tithi in tithiPeriods) {
          final int? reqMoonNak = switch (tithi.$1) {
            28 => 10,
            30 => 13,
            _ => null,
          };
          if (reqMoonNak == null) continue;
          for (final moonNak in nakshatraPeriods) {
            if (moonNak.$1 != reqMoonNak) continue;
            var start = sunNak.$2.isAfter(tithi.$2) ? sunNak.$2 : tithi.$2;
            if (moonNak.$2.isAfter(start)) start = moonNak.$2;
            var end = sunNak.$3.isBefore(tithi.$3) ? sunNak.$3 : tithi.$3;
            if (moonNak.$3.isBefore(end)) end = moonNak.$3;
            if (start.isBefore(end)) {
              yogas.add(
                SpecialYoga(
                  type: SpecialYogaType.gajachchhaya,
                  startTime: start,
                  endTime: end,
                ),
              );
            }
          }
        }
      }
    }

    // Maitreya Yoga: Tuesday (2) + (Ashwini(1) & Mesha Lagna(0)) OR (Anuradha(17) & Vrishchika Lagna(7))
    if (weekday == 2 && lagnaPeriods != null) {
      for (final moonNak in nakshatraPeriods) {
        final int? reqLagna = switch (moonNak.$1) {
          1 => 0,
          17 => 7,
          _ => null,
        };
        if (reqLagna == null) continue;
        for (final lagna in lagnaPeriods) {
          if (lagna.$1 != reqLagna) continue;
          final start = moonNak.$2.isAfter(lagna.$2) ? moonNak.$2 : lagna.$2;
          final end = moonNak.$3.isBefore(lagna.$3) ? moonNak.$3 : lagna.$3;
          if (start.isBefore(end)) {
            yogas.add(
              SpecialYoga(
                type: SpecialYogaType.maitreya,
                startTime: start,
                endTime: end,
              ),
            );
          }
        }
      }
    }

    return yogas;
  }

  /// Helper to calculate the Vedic weekday (day begins at local sunrise).
  int _getVedicWeekday(DateTime date, DateTime sunrise) {
    final isDateOnly =
        date.hour == 0 &&
        date.minute == 0 &&
        date.second == 0 &&
        date.millisecond == 0;
    if (!isDateOnly && date.isBefore(sunrise)) {
      return (date.subtract(const Duration(days: 1)).weekday) % 7;
    }
    return date.weekday % 7;
  }

  /// Calculates Hora (planetary hour) periods.
  List<HoraPeriod> _calculateHoraPeriods({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
  }) {
    final periods = <HoraPeriod>[];
    final weekday = _getVedicWeekday(date, sunrise);

    // Calculate daytime duration
    final dayDuration = sunset.difference(sunrise);
    final dayHoraDuration = Duration(
      milliseconds: dayDuration.inMilliseconds ~/ 12,
    );

    // Calculate daytime horas
    final dayStartLord = _getDayStartLord(weekday);
    const horaSequence = MuhurtaConstants.horaLordsSequence;

    var startIndex = horaSequence.indexOf(dayStartLord);
    var currentTime = sunrise;

    for (var i = 0; i < 12; i++) {
      final lord = horaSequence[(startIndex + i) % 7];
      final endTime = currentTime.add(dayHoraDuration);

      periods.add(
        HoraPeriod(
          startTime: currentTime,
          endTime: endTime,
          lord: lord,
          hourNumber: i,
          isDaytime: true,
        ),
      );

      currentTime = endTime;
    }

    // Calculate nighttime horas
    final nightStart = sunset;
    final nextSunrise = sunrise.add(const Duration(days: 1));
    final nightDuration = nextSunrise.difference(nightStart);
    final nightHoraDuration = Duration(
      milliseconds: nightDuration.inMilliseconds ~/ 12,
    );

    // Night hora 1 is the 13th lord in sequence: (startIndex + 12) % 7 = (startIndex + 5) % 7
    startIndex = (startIndex + 5) % 7;
    currentTime = nightStart;

    for (var i = 0; i < 12; i++) {
      final lord = horaSequence[(startIndex + i) % 7];
      final endTime = currentTime.add(nightHoraDuration);

      periods.add(
        HoraPeriod(
          startTime: currentTime,
          endTime: endTime,
          lord: lord,
          hourNumber: i,
          isDaytime: false,
        ),
      );

      currentTime = endTime;
    }

    return periods;
  }

  /// Gets the planet that rules the first hour of the day.
  Planet _getDayStartLord(int weekday) {
    // Sunday = Sun, Monday = Moon, Tuesday = Mars, etc.
    switch (weekday) {
      case 0:
        return Planet.sun;
      case 1:
        return Planet.moon;
      case 2:
        return Planet.mars;
      case 3:
        return Planet.mercury;
      case 4:
        return Planet.jupiter;
      case 5:
        return Planet.venus;
      case 6:
        return Planet.saturn;
      default:
        return Planet.sun;
    }
  }

  /// Calculates Choghadiya periods.
  ChoghadiyaPeriods _calculateChoghadiya({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
  }) {
    final weekday = _getVedicWeekday(date, sunrise);

    // Calculate daytime Choghadiya
    final dayDuration = sunset.difference(sunrise);
    final dayChoghadiyaDuration = Duration(
      milliseconds: dayDuration.inMilliseconds ~/ 8,
    );

    final daytimeTypes = MuhurtaConstants.daytimeChoghadiyaSequence[weekday]!;
    final daytimePeriods = <Choghadiya>[];

    var currentTime = sunrise;
    for (var i = 0; i < 8; i++) {
      final endTime = currentTime.add(dayChoghadiyaDuration);
      daytimePeriods.add(
        Choghadiya(
          startTime: currentTime,
          endTime: endTime,
          type: daytimeTypes[i],
          isDaytime: true,
          periodNumber: i + 1,
        ),
      );
      currentTime = endTime;
    }

    // Calculate nighttime Choghadiya
    final nightStart = sunset;
    final nextSunrise = sunrise.add(const Duration(days: 1));
    final nightDuration = nextSunrise.difference(nightStart);
    final nightChoghadiyaDuration = Duration(
      milliseconds: nightDuration.inMilliseconds ~/ 8,
    );

    final nighttimeTypes =
        MuhurtaConstants.nighttimeChoghadiyaSequence[weekday]!;
    final nighttimePeriods = <Choghadiya>[];

    currentTime = nightStart;
    for (var i = 0; i < 8; i++) {
      final endTime = currentTime.add(nightChoghadiyaDuration);
      nighttimePeriods.add(
        Choghadiya(
          startTime: currentTime,
          endTime: endTime,
          type: nighttimeTypes[i],
          isDaytime: false,
          periodNumber: i + 1,
        ),
      );
      currentTime = endTime;
    }

    return ChoghadiyaPeriods(
      daytimePeriods: daytimePeriods,
      nighttimePeriods: nighttimePeriods,
    );
  }

  /// Calculates inauspicious periods (Rahukalam, Gulikalam, Yamagandam).
  InauspiciousPeriods _calculateInauspiciousPeriods({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
    bool useSouthIndianMethodForDurMuhurta = false,
    List<(int nakshatraNumber, DateTime start, DateTime end)>? nakshatraPeriods,
  }) {
    final weekday = _getVedicWeekday(date, sunrise);

    // Calculate Rahukalam
    final rahuKalam = _calculateTimePeriod(
      sunrise: sunrise,
      sunset: sunset,
      periods: MuhurtaConstants.rahuKalamByWeekday[weekday]!,
    );

    // Calculate Gulikalam
    final gulikaKalam = _calculateTimePeriod(
      sunrise: sunrise,
      sunset: sunset,
      periods: MuhurtaConstants.gulikaKalamByWeekday[weekday]!,
    );

    // Calculate Yamagandam
    final yamaGandam = _calculateTimePeriod(
      sunrise: sunrise,
      sunset: sunset,
      periods: MuhurtaConstants.yamaGandamByWeekday[weekday]!,
    );

    final durMuhurtam = calculateDurmuhurtam(
      date: date,
      sunrise: sunrise,
      sunset: sunset,
    );

    TimePeriod? varjyam;
    if (nakshatraPeriods != null && nakshatraPeriods.isNotEmpty) {
      final first = nakshatraPeriods.first;
      varjyam = _calculateVarjyamForNumber(
        nakshatraNumber: first.$1,
        nakshatraStart: first.$2,
        nakshatraEnd: first.$3,
      );
    }

    return InauspiciousPeriods(
      rahukalam: rahuKalam,
      gulikalam: gulikaKalam,
      yamagandam: yamaGandam,
      durMuhurtam: durMuhurtam,
      varjyam: varjyam,
    );
  }

  /// Calculates a time period based on 8ths of daytime.
  TimePeriod? _calculateTimePeriod({
    required DateTime sunrise,
    required DateTime sunset,
    required (int, int) periods,
  }) {
    final dayDuration = sunset.difference(sunrise);
    final eighthDuration = Duration(
      milliseconds: dayDuration.inMilliseconds ~/ 8,
    );

    final startEighth = periods.$1 - 1;
    final endEighth = periods.$2 - 1;

    final startTime = sunrise.add(eighthDuration * startEighth);
    final endTime = sunrise.add(eighthDuration * endEighth);

    return TimePeriod(start: startTime, end: endTime);
  }

  /// Gets Hora periods for a specific date.
  List<HoraPeriod> getHoraPeriods({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
  }) {
    return _calculateHoraPeriods(date: date, sunrise: sunrise, sunset: sunset);
  }

  /// Gets Choghadiya periods for a specific date.
  ChoghadiyaPeriods getChoghadiya({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
  }) {
    return _calculateChoghadiya(date: date, sunrise: sunrise, sunset: sunset);
  }

  /// Gets inauspicious periods for a specific date.
  InauspiciousPeriods getInauspiciousPeriods({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
    bool useSouthIndianMethodForDurMuhurta = false,
    List<(int nakshatraNumber, DateTime start, DateTime end)>? nakshatraPeriods,
  }) {
    return _calculateInauspiciousPeriods(
      date: date,
      sunrise: sunrise,
      sunset: sunset,
      useSouthIndianMethodForDurMuhurta: useSouthIndianMethodForDurMuhurta,
      nakshatraPeriods: nakshatraPeriods,
    );
  }

  /// Finds the best Muhurta for a specific activity.
  List<MuhurtaPeriod> findBestMuhurta({
    required Muhurta muhurta,
    required String activity,
  }) {
    final favorable = <MuhurtaPeriod>[];

    // Check Hora periods
    for (final hora in muhurta.horaPeriods) {
      if (hora.isFavorableFor(activity) && hora.isAuspicious) {
        favorable.add(hora);
      }
    }

    // Check Choghadiya periods
    for (final choghadiya in muhurta.choghadiya.allPeriods) {
      if (choghadiya.isFavorable && choghadiya.isFavorableFor(activity)) {
        favorable.add(choghadiya);
      }
    }

    // Remove inauspicious periods
    return favorable.where((p) {
      if (p is HoraPeriod) {
        return !muhurta.inauspiciousPeriods.isInauspicious(p.startTime);
      }
      return true;
    }).toList();
  }

  /// Gets the Hora lord for a specific hour of the day.
  Planet getHoraLordForHour(DateTime dateTime, DateTime sunrise) {
    final weekday = _getVedicWeekday(dateTime, sunrise);
    final dayStartLord = _getDayStartLord(weekday);
    const horaSequence = MuhurtaConstants.horaLordsSequence;
    final startIndex = horaSequence.indexOf(dayStartLord);

    // Calculate which hour it is
    final elapsed = dateTime.difference(sunrise);
    final hourNumber = elapsed.inHours % 12;

    return horaSequence[(startIndex + hourNumber) % 7];
  }

  /// Calculates Dur Muhurtam (inauspicious daytime periods)
  /// By default, uses the BPHS / Northern method (1/8th daytime divisions).
  /// Set [useSouthIndianMethod] to true to use the alternative 1/15th daytime
  /// division method.
  @Deprecated(
    'Use calculateDurmuhurtam (1/15th-day Muhurta Chintamani) instead',
  )
  List<TimePeriod> calculateDurMuhurtam({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
    bool useSouthIndianMethod = false,
  }) {
    final weekday = _getVedicWeekday(date, sunrise);
    final dayDurationMs = sunset.difference(sunrise).inMilliseconds;
    final periods = <TimePeriod>[];

    if (useSouthIndianMethod) {
      // Daytime is divided into 15 equal parts
      final muhurtaDuration = Duration(milliseconds: dayDurationMs ~/ 15);

      // 1-indexed Muhurta numbers (from authoritative Vedic texts)
      const southDurMuhurtaByWeekday = {
        0: [5, 6], // Sunday
        1: [7, 8], // Monday
        2: [2, 12], // Tuesday
        3: [3, 10], // Wednesday
        4: [4, 9], // Thursday
        5: [6, 13], // Friday
        6: [8, 9], // Saturday
      };

      final badMuhurtas = southDurMuhurtaByWeekday[weekday] ?? [];

      for (final number in badMuhurtas) {
        final start = sunrise.add(muhurtaDuration * (number - 1));
        final end = start.add(muhurtaDuration);
        periods.add(TimePeriod(start: start, end: end));
      }
    } else {
      // Default: BPHS / Northern method (8 equal parts of daytime)
      final eighthDuration = Duration(milliseconds: dayDurationMs ~/ 8);

      // 1-indexed Muhurta number rules for the 1/8th day system (as seen in Drik Panchang)
      // Usually mapped based on the day's specific planetary ownership logic, but standard references:
      // Sunday: 8th part
      // Monday: <varies, sometimes 6th>
      // Tuesday: <varies, sometimes 4th>
      // Wednesday: 5th part
      // Thursday: <varies>
      // Friday: <varies>
      // Saturday: <varies>
      // *Note:* These numbers strictly follow standard regional 1/8 allocations.
      const northDurMuhurtaByWeekday = {
        0: [8], // Sunday: 8th part
        1: [6], // Monday: 6th part
        2: [4], // Tuesday: 4th part
        3: [5], // Wednesday: 5th part
        4: [6], // Thursday: 6th part (can vary, 6th often cited)
        5: [4], // Friday: 4th part  (can vary, 4th often cited)
        6: [2], // Saturday: 2nd part (can vary, 2nd often cited)
      };

      final badMuhurtas = northDurMuhurtaByWeekday[weekday] ?? [];

      for (final number in badMuhurtas) {
        final start = sunrise.add(eighthDuration * (number - 1));
        final end = start.add(eighthDuration);
        periods.add(TimePeriod(start: start, end: end));
      }
    }

    return periods;
  }

  /// Gets the unfavorable direction for travel for a given date.
  DishashoolInfo getDishashool({required DateTime date}) {
    final weekday = date.weekday % 7;
    final direction = DishashoolInfo.dishashoolByWeekday[weekday] ?? 'Unknown';
    return DishashoolInfo(direction: direction, weekday: weekday);
  }

  /// Gets Rahu's residence (Rahu Vasa) based on the current Nakshatra.
  RahuVasaInfo getRahuVasa({required NakshatraInfo nakshatra}) {
    // A simplified standard mapping logic for Rahu Vasa
    final n = nakshatra.number;
    String location = 'Earth';
    if (n >= 1 && n <= 9) {
      location = 'Sky';
    } else if (n >= 10 && n <= 18) {
      location = 'Earth';
    } else if (n >= 19 && n <= 27) {
      location = 'Underworld';
    }

    return RahuVasaInfo(location: location);
  }

  /// Gets Moon's residence (Chandra Vasa) based on the Moon's Rashi.
  ChandraVasaInfo getChandraVasa({required double moonLongitude}) {
    // Rashi index from longitude
    final rashiIndex = (moonLongitude / 30).floor();

    // Chandra Vasa is based on Rashi
    // 0, 4, 8 (Aries, Leo, Sagittarius) -> East
    // 1, 5, 9 (Taurus, Virgo, Capricorn) -> South
    // 2, 6, 10 (Gemini, Libra, Aquarius) -> West
    // 3, 7, 11 (Cancer, Scorpio, Pisces) -> North
    const groups = ['East', 'South', 'West', 'North'];
    final location = groups[rashiIndex % 4];

    return ChandraVasaInfo(location: location);
  }

  /// Calculates Varjyam (Thyajya) inauspicious window within a Nakshatra transit.
  TimePeriod? calculateVarjyam({
    required NakshatraInfo nakshatra,
    required DateTime nakshatraStart,
    required DateTime nakshatraEnd,
  }) {
    return _calculateVarjyamForNumber(
      nakshatraNumber: nakshatra.number,
      nakshatraStart: nakshatraStart,
      nakshatraEnd: nakshatraEnd,
    );
  }

  TimePeriod? _calculateVarjyamForNumber({
    required int nakshatraNumber,
    required DateTime nakshatraStart,
    required DateTime nakshatraEnd,
  }) {
    // Thyajya starts at a specific ghati (out of 60) for each Nakshatra
    const offsetGhatisTable = [
      50,
      24,
      30,
      4,
      14,
      11,
      30,
      20,
      32,
      30,
      20,
      18,
      22,
      20,
      14,
      14,
      10,
      14,
      20,
      24,
      20,
      10,
      10,
      18,
      16,
      24,
      30,
    ];

    final index = nakshatraNumber - 1;
    if (index < 0 || index >= offsetGhatisTable.length) return null;

    final offsetGhatis = offsetGhatisTable[index];

    final durationMs = nakshatraEnd.difference(nakshatraStart).inMilliseconds;

    // Convert Ghatis to proportion (1 ghati = 1/60th of total duration)
    final startMs = durationMs * (offsetGhatis / 60.0);
    // Varjyam lasts exactly 4 Ghatis
    final varjyamDurationMs = durationMs * (4.0 / 60.0);

    final start = nakshatraStart.add(Duration(milliseconds: startMs.round()));
    final end = start.add(Duration(milliseconds: varjyamDurationMs.round()));

    return TimePeriod(start: start, end: end);
  }

  /// Calculates **Durmuhurtam** (inauspicious daytime Muhurta windows).
  ///
  /// Daytime (`sunrise` to `sunset`) is divided into 15 equal Muhurtas (~48 min
  /// each). Classical *Muhurta Chintamani* / JHora weekday indices (1-based):
  /// - Sunday: 14
  /// - Monday: 9, 12
  /// - Tuesday: 4
  /// - Wednesday: 8
  /// - Thursday: 4, 7
  /// - Friday: 2, 9
  /// - Saturday: 1, 2
  List<TimePeriod> calculateDurmuhurtam({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
  }) {
    final dayDurationMs = sunset.difference(sunrise).inMilliseconds;
    if (dayDurationMs <= 0) return const [];

    final vedicWeekday = _getVedicWeekday(date, sunrise);
    final muhurtaMs = dayDurationMs / 15.0;
    final indices = switch (vedicWeekday) {
      0 => const [14], // Sunday
      1 => const [9, 12], // Monday
      2 => const [4], // Tuesday
      3 => const [8], // Wednesday
      4 => const [4, 7], // Thursday
      5 => const [2, 9], // Friday
      6 => const [1, 2], // Saturday
      _ => const <int>[],
    };

    return indices.map((idx) {
      final start = sunrise.add(
        Duration(milliseconds: ((idx - 1) * muhurtaMs).round()),
      );
      final end = sunrise.add(
        Duration(milliseconds: (idx * muhurtaMs).round()),
      );
      return TimePeriod(start: start, end: end);
    }).toList();
  }

  /// Calculates **Amrit Kalam** (auspicious 4-Ghati window within a Nakshatra).
  ///
  /// Each Nakshatra's Amrit Kalam starts at a classical Ghati offset (out of 60)
  /// and lasts 4 Ghatis.
  TimePeriod? calculateAmritKalam({
    required NakshatraInfo nakshatra,
    required DateTime nakshatraStart,
    required DateTime nakshatraEnd,
  }) {
    // Classical Amrit Kalam start offsets in Ghatis (out of 60) per Nakshatra
    const amritOffsetGhatis = [
      42, 48, 54, 28, 38, 35, 54, 44, 56, // Ashwini..Ashlesha
      54, 44, 42, 46, 44, 38, 38, 34, 38, // Magha..Jyeshtha
      44, 48, 44, 34, 34, 42, 40, 48, 54, // Mula..Revati
    ];

    final index = nakshatra.number - 1;
    if (index < 0 || index >= amritOffsetGhatis.length) return null;

    final durationMs = nakshatraEnd.difference(nakshatraStart).inMilliseconds;
    if (durationMs <= 0) return null;

    final startMs = durationMs * (amritOffsetGhatis[index] / 60.0);
    final amritDurationMs = durationMs * (4.0 / 60.0);

    final start = nakshatraStart.add(Duration(milliseconds: startMs.round()));
    final end = start.add(Duration(milliseconds: amritDurationMs.round()));
    return TimePeriod(start: start, end: end);
  }

  /// Evaluates **Panchaka Rahita** suitability for a Muhurta.
  ///
  /// Uses the classical formula:
  /// `(tithiNumber + weekday + nakshatraNumber + lagnaNumber) % 9`
  /// where `weekday` is 1 (Sun)..7 (Sat) and `lagnaNumber` is `lagnaRashiIndex + 1`
  /// (1 = Aries..12 = Pisces).
  /// Remainders 1, 2, 4, 6, 8 yield Mrityu, Agni, Raja, Chora, Roga Panchaka
  /// respectively; 0, 3, 5, 7 are Shubha (Panchaka-free).
  PanchakaResult calculatePanchakaRahita({
    required int tithiNumber,
    required int weekday,
    required int nakshatraNumber,
    required int lagnaRashiIndex,
  }) {
    // Convert Dart DateTime.weekday (Mon=1..Sun=7) if needed? Keep explicit:
    // Accept 1..7 (Sun=1..Sat=7) or normalize lagnaRashiIndex (0..11 -> 1..12).
    final lagnaNumber = (lagnaRashiIndex % 12) + 1;
    final sum = tithiNumber + weekday + nakshatraNumber + lagnaNumber;
    final remainder = sum % 9;

    final type = switch (remainder) {
      1 => PanchakaType.mrityu,
      2 => PanchakaType.agni,
      4 => PanchakaType.raja,
      6 => PanchakaType.chora,
      8 => PanchakaType.roga,
      _ => PanchakaType.shubha,
    };

    return PanchakaResult(type: type, remainder: remainder, sum: sum);
  }

  /// Calculates **Aadal Yoga** and **Vidaal Yoga** windows from Sun and Moon
  /// 28-Nakshatra periods (0-27 indices, including Abhijit at index 21).
  ///
  /// Counting 1-based from Sun's 28-Nakshatra to Moon's 28-Nakshatra:
  /// - Aadal Yoga: 2, 7, 9, 14, 16, 21, 23, 28
  /// - Vidaal Yoga: 3, 6, 10, 13, 17, 20, 24, 27
  List<AadalVidaalYogaPeriod> calculateAadalVidaalYogas({
    required List<(int nakshatra28Index, DateTime start, DateTime end)>
    sunNakshatra28Periods,
    required List<(int nakshatra28Index, DateTime start, DateTime end)>
    moonNakshatra28Periods,
  }) {
    const aadalPositions = {2, 7, 9, 14, 16, 21, 23, 28};
    const vidaalPositions = {3, 6, 10, 13, 17, 20, 24, 27};
    final periods = <AadalVidaalYogaPeriod>[];

    for (final sun in sunNakshatra28Periods) {
      for (final moon in moonNakshatra28Periods) {
        final start = sun.$2.isAfter(moon.$2) ? sun.$2 : moon.$2;
        final end = sun.$3.isBefore(moon.$3) ? sun.$3 : moon.$3;
        if (!start.isBefore(end)) continue;

        final pos = ((moon.$1 - sun.$1) % 28 + 28) % 28 + 1;
        final AadalVidaalYogaType type;
        if (aadalPositions.contains(pos)) {
          type = AadalVidaalYogaType.aadal;
        } else if (vidaalPositions.contains(pos)) {
          type = AadalVidaalYogaType.vidaal;
        } else {
          continue;
        }
        periods.add(
          AadalVidaalYogaPeriod(type: type, startTime: start, endTime: end),
        );
      }
    }
    return periods;
  }

  /// Evaluates **Baana** (Pancha-baana) using the classical 4-factor modulo-9 formula.
  BaanaInfo calculateBaana({
    required int tithiNumber,
    required int weekday,
    required int nakshatraNumber,
    required int lagnaRashiIndex,
  }) {
    final res = calculatePanchakaRahita(
      tithiNumber: tithiNumber,
      weekday: weekday,
      nakshatraNumber: nakshatraNumber,
      lagnaRashiIndex: lagnaRashiIndex,
    );
    final type = switch (res.remainder) {
      1 => BaanaType.mrityu,
      2 => BaanaType.agni,
      4 => BaanaType.nripa,
      6 => BaanaType.chora,
      8 => BaanaType.roga,
      _ => BaanaType.shubha,
    };
    return BaanaInfo(type: type, remainder: res.remainder, sum: res.sum);
  }

  /// Evaluates the 5-day monthly **Panchaka** (Moon between 300° and 360°, i.e.,
  /// Dhanishta 3rd pada through Revati) and classifies by weekday (0=Sun..6=Sat).
  MonthlyPanchakaInfo calculateMonthlyPanchaka({
    required double moonLongitude,
    required int weekday,
  }) {
    final lon = moonLongitude % 360.0;
    if (lon < 293.3333333333333) {
      return const MonthlyPanchakaInfo(isActive: false);
    }
    final type = switch (weekday % 7) {
      0 => PanchakaType.roga,
      1 => PanchakaType.raja,
      2 => PanchakaType.agni,
      5 => PanchakaType.chora,
      6 => PanchakaType.mrityu,
      _ => PanchakaType.shubha, // Wed / Thu: mild / non-dosha Panchaka
    };
    return MonthlyPanchakaInfo(isActive: true, type: type);
  }

  /// Checks whether the Moon is in **Vinchhudo** (Vrishchika Rashi, 210°–240°).
  bool isVinchhudo({required double moonLongitude}) {
    final lon = moonLongitude % 360.0;
    return lon >= 210.0 && lon < 240.0;
  }

  /// Checks whether a 1-based Nakshatra (1-27) is a **Ganda Moola** Nakshatra
  /// (Ashwini 1, Ashlesha 9, Magha 10, Jyeshtha 18, Mula 19, Revati 27).
  bool isGandaMoolaNakshatra({required int nakshatraNumber}) {
    return const {1, 9, 10, 18, 19, 27}.contains(nakshatraNumber);
  }

  /// Calculates **Surya Baana** from the Sun's sidereal longitude (0-360°),
  /// using the classical Sun-degree-in-sign modulo-9 formula:
  /// `(floor(sunDegInSign) + constant) % 9 == 5`:
  /// - remainder 1 -> Mrityu, 2 -> Agni, 4 -> Nripa, 6 -> Chora, 8 -> Roga.
  BaanaInfo calculateSuryaBaana({required double sunLongitude}) {
    final degInSign = ((sunLongitude % 30.0) + 30.0) % 30.0;
    final rem = degInSign.floor() % 9;
    final type = switch (rem) {
      1 => BaanaType.mrityu,
      2 => BaanaType.agni,
      4 => BaanaType.nripa,
      6 => BaanaType.chora,
      8 => BaanaType.roga,
      _ => BaanaType.shubha,
    };
    return BaanaInfo(type: type, remainder: rem, sum: degInSign.floor());
  }
}
