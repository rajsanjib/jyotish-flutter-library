import 'package:jyotish/src/astronomy/astrology_time_service.dart';
import 'package:jyotish/src/astronomy/ephemeris_service.dart';
import 'package:jyotish/src/models/geographic_location.dart';
import 'package:jyotish/src/muhurta/pancha_pakshi.dart';
import 'package:jyotish/src/panchanga/panchanga.dart';
import 'package:jyotish/src/panchanga/panchanga_service.dart';

/// Service for Pancha Pakshi Shastra (Tamil 5-bird Muhurta & activity system).
///
/// Aligned with PyJHora's `pancha_paksha` activity tables and Hindu-rising
/// sunrise/sunset boundaries.
class PanchaPakshiService {
  PanchaPakshiService(this._ephemerisService, this._panchangaService);

  final EphemerisService _ephemerisService;
  final PanchangaService _panchangaService;

  // Shukla Paksha: 0-based Nakshatra (0..26) -> Bird index (0..4)
  // Ashwini-Ardra(0..4): Vulture(0), Punarvasu-U.Phalguni(5..10): Owl(1),
  // Hasta-Jyeshtha(11..16): Crow(2), Mula-Shatabhisha(17..21): Cock(3),
  // P.Bhadrapada-Revati(22..26): Peacock(4)
  static const List<int> _shuklaBirdByNak = [
    0, 0, 0, 0, 0, // 1-5: Ashwini..Mrigashira
    1, 1, 1, 1, 1, 1, // 6-11: Ardra..P.Phalguni
    2, 2, 2, 2, 2, 2, // 12-17: U.Phalguni..Anuradha
    3, 3, 3, 3, 3, // 18-22: Jyeshtha..Shravana
    4, 4, 4, 4, 4, // 23-27: Dhanishta..Revati
  ];

  // Krishna Paksha: reversed mapping per classical Pancha Pakshi
  static const List<int> _krishnaBirdByNak = [
    4, 4, 4, 4, 4, // 1-5: Peacock
    3, 3, 3, 3, 3, 3, // 6-11: Cock
    2, 2, 2, 2, 2, 2, // 12-17: Crow
    1, 1, 1, 1, 1, // 18-22: Owl
    0, 0, 0, 0, 0, // 23-27: Vulture
  ];

  // Activity tables [paksha 0=Shukla,1=Krishna][weekday 0=Sun..6=Sat][bird 0..4][5 yamas]
  static const List<List<List<List<int>>>> _dayTables = [
    // Shukla Paksha
    [
      [
        [1, 2, 0, 3, 4],
        [2, 0, 3, 4, 1],
        [0, 3, 4, 1, 2],
        [3, 4, 1, 2, 0],
        [4, 1, 2, 0, 3],
      ], // Sun
      [
        [4, 1, 2, 0, 3],
        [1, 2, 0, 3, 4],
        [2, 0, 3, 4, 1],
        [0, 3, 4, 1, 2],
        [3, 4, 1, 2, 0],
      ], // Mon
      [
        [1, 2, 0, 3, 4],
        [2, 0, 3, 4, 1],
        [0, 3, 4, 1, 2],
        [3, 4, 1, 2, 0],
        [4, 1, 2, 0, 3],
      ], // Tue
      [
        [4, 1, 2, 0, 3],
        [1, 2, 0, 3, 4],
        [2, 0, 3, 4, 1],
        [0, 3, 4, 1, 2],
        [3, 4, 1, 2, 0],
      ], // Wed
      [
        [3, 4, 1, 2, 0],
        [4, 1, 2, 0, 3],
        [1, 2, 0, 3, 4],
        [2, 0, 3, 4, 1],
        [0, 3, 4, 1, 2],
      ], // Thu
      [
        [0, 3, 4, 1, 2],
        [3, 4, 1, 2, 0],
        [4, 1, 2, 0, 3],
        [1, 2, 0, 3, 4],
        [2, 0, 3, 4, 1],
      ], // Fri
      [
        [2, 0, 3, 4, 1],
        [0, 3, 4, 1, 2],
        [3, 4, 1, 2, 0],
        [4, 1, 2, 0, 3],
        [1, 2, 0, 3, 4],
      ], // Sat
    ],
    // Krishna Paksha
    [
      [
        [2, 1, 4, 3, 0],
        [4, 3, 0, 2, 1],
        [0, 2, 1, 4, 3],
        [1, 4, 3, 0, 2],
        [3, 0, 2, 1, 4],
      ], // Sun
      [
        [3, 0, 2, 1, 4],
        [2, 1, 4, 3, 0],
        [4, 3, 0, 2, 1],
        [0, 2, 1, 4, 3],
        [1, 4, 3, 0, 2],
      ], // Mon
      [
        [2, 1, 4, 3, 0],
        [4, 3, 0, 2, 1],
        [0, 2, 1, 4, 3],
        [1, 4, 3, 0, 2],
        [3, 0, 2, 1, 4],
      ], // Tue
      [
        [4, 3, 0, 2, 1],
        [0, 2, 1, 4, 3],
        [1, 4, 3, 0, 2],
        [3, 0, 2, 1, 4],
        [2, 1, 4, 3, 0],
      ], // Wed
      [
        [0, 2, 1, 4, 3],
        [1, 4, 3, 0, 2],
        [3, 0, 2, 1, 4],
        [2, 1, 4, 3, 0],
        [4, 3, 0, 2, 1],
      ], // Thu
      [
        [1, 4, 3, 0, 2],
        [3, 0, 2, 1, 4],
        [2, 1, 4, 3, 0],
        [4, 3, 0, 2, 1],
        [0, 2, 1, 4, 3],
      ], // Fri
      [
        [3, 0, 2, 1, 4],
        [2, 1, 4, 3, 0],
        [4, 3, 0, 2, 1],
        [0, 2, 1, 4, 3],
        [1, 4, 3, 0, 2],
      ], // Sat
    ],
  ];

  static const List<List<List<List<int>>>> _nightTables = [
    // Shukla Paksha
    [
      [
        [4, 2, 3, 1, 0],
        [0, 4, 2, 3, 1],
        [1, 0, 4, 2, 3],
        [3, 1, 0, 4, 2],
        [2, 3, 1, 0, 4],
      ], // Sun
      [
        [2, 3, 1, 0, 4],
        [4, 2, 3, 1, 0],
        [0, 4, 2, 3, 1],
        [1, 0, 4, 2, 3],
        [3, 1, 0, 4, 2],
      ], // Mon
      [
        [4, 2, 3, 1, 0],
        [0, 4, 2, 3, 1],
        [1, 0, 4, 2, 3],
        [3, 1, 0, 4, 2],
        [2, 3, 1, 0, 4],
      ], // Tue
      [
        [2, 3, 1, 0, 4],
        [4, 2, 3, 1, 0],
        [0, 4, 2, 3, 1],
        [1, 0, 4, 2, 3],
        [3, 1, 0, 4, 2],
      ], // Wed
      [
        [3, 1, 0, 4, 2],
        [2, 3, 1, 0, 4],
        [4, 2, 3, 1, 0],
        [0, 4, 2, 3, 1],
        [1, 0, 4, 2, 3],
      ], // Thu
      [
        [1, 0, 4, 2, 3],
        [3, 1, 0, 4, 2],
        [2, 3, 1, 0, 4],
        [4, 2, 3, 1, 0],
        [0, 4, 2, 3, 1],
      ], // Fri
      [
        [0, 4, 2, 3, 1],
        [1, 0, 4, 2, 3],
        [3, 1, 0, 4, 2],
        [2, 3, 1, 0, 4],
        [4, 2, 3, 1, 0],
      ], // Sat
    ],
    // Krishna Paksha
    [
      [
        [1, 3, 2, 4, 0],
        [0, 1, 3, 2, 4],
        [4, 0, 1, 3, 2],
        [2, 4, 0, 1, 3],
        [3, 2, 4, 0, 1],
      ], // Sun
      [
        [4, 0, 1, 3, 2],
        [2, 4, 0, 1, 3],
        [3, 2, 4, 0, 1],
        [1, 3, 2, 4, 0],
        [0, 1, 3, 2, 4],
      ], // Mon
      [
        [1, 3, 2, 4, 0],
        [0, 1, 3, 2, 4],
        [4, 0, 1, 3, 2],
        [2, 4, 0, 1, 3],
        [3, 2, 4, 0, 1],
      ], // Tue
      [
        [3, 2, 4, 0, 1],
        [1, 3, 2, 4, 0],
        [0, 1, 3, 2, 4],
        [4, 0, 1, 3, 2],
        [2, 4, 0, 1, 3],
      ], // Wed
      [
        [2, 4, 0, 1, 3],
        [3, 2, 4, 0, 1],
        [1, 3, 2, 4, 0],
        [0, 1, 3, 2, 4],
        [4, 0, 1, 3, 2],
      ], // Thu
      [
        [0, 1, 3, 2, 4],
        [4, 0, 1, 3, 2],
        [2, 4, 0, 1, 3],
        [3, 2, 4, 0, 1],
        [1, 3, 2, 4, 0],
      ], // Fri
      [
        [4, 0, 1, 3, 2],
        [2, 4, 0, 1, 3],
        [3, 2, 4, 0, 1],
        [1, 3, 2, 4, 0],
        [0, 1, 3, 2, 4],
      ], // Sat
    ],
  ];

  /// Determines the natal birth bird from [nakshatraNumber] (1..27) and [paksha].
  PakshiBird getBirthBird({
    required int nakshatraNumber,
    required Paksha paksha,
  }) {
    final idx = (nakshatraNumber - 1).clamp(0, 26);
    final birdIdx = paksha == Paksha.shukla
        ? _shuklaBirdByNak[idx]
        : _krishnaBirdByNak[idx];
    return PakshiBird.values[birdIdx];
  }

  /// Calculates the 24-hour (sunrise-to-sunrise) Pancha Pakshi schedule for
  /// [dateTime] and [birthBird].
  Future<PanchaPakshiSchedule> calculateSchedule({
    required DateTime dateTime,
    required GeographicLocation location,
    required PakshiBird birthBird,
  }) async {
    final tz = location.timezone ?? 'UTC';
    final (srTodayUtc, ssTodayUtc) = await _ephemerisService.getSunriseSunset(
      date: dateTime,
      location: location,
      hinduRising: true,
    );
    if (srTodayUtc == null || ssTodayUtc == null) {
      throw StateError('Unable to determine sunrise/sunset for Pancha Pakshi');
    }

    final srTodayLocal = AstrologyTimeService.utcToLocal(srTodayUtc, tz);
    var anchorDate = DateTime(dateTime.year, dateTime.month, dateTime.day);
    var sunrise = srTodayLocal;
    var sunset = AstrologyTimeService.utcToLocal(ssTodayUtc, tz);

    if (dateTime.isBefore(srTodayLocal)) {
      anchorDate = anchorDate.subtract(const Duration(days: 1));
      final (srPrev, ssPrev) = await _ephemerisService.getSunriseSunset(
        date: anchorDate,
        location: location,
        hinduRising: true,
      );
      if (srPrev != null && ssPrev != null) {
        sunrise = AstrologyTimeService.utcToLocal(srPrev, tz);
        sunset = AstrologyTimeService.utcToLocal(ssPrev, tz);
      }
    }

    final nextDate = anchorDate.add(const Duration(days: 1));
    final (srNext, _) = await _ephemerisService.getSunriseSunset(
      date: nextDate,
      location: location,
      hinduRising: true,
    );
    final nextSunrise = srNext != null
        ? AstrologyTimeService.utcToLocal(srNext, tz)
        : sunrise.add(const Duration(hours: 24));

    final tithi = await _panchangaService.getTithi(
      dateTime: sunrise.add(const Duration(minutes: 1)),
      location: location,
    );
    final pakshaIdx = tithi.paksha == Paksha.shukla ? 0 : 1;
    final weekdayIdx = anchorDate.weekday % 7; // 0=Sun..6=Sat
    final birdIdx = birthBird.index;

    final dayActs = _dayTables[pakshaIdx][weekdayIdx][birdIdx];
    final nightActs = _nightTables[pakshaIdx][weekdayIdx][birdIdx];

    final dayMs = sunset.difference(sunrise).inMilliseconds / 5.0;
    final nightMs = nextSunrise.difference(sunset).inMilliseconds / 5.0;

    final yamas = <PakshiYama>[];
    for (var i = 0; i < 5; i++) {
      final start = sunrise.add(Duration(milliseconds: (i * dayMs).round()));
      final end = sunrise.add(
        Duration(milliseconds: ((i + 1) * dayMs).round()),
      );
      yamas.add(
        PakshiYama(
          yamaNumber: i + 1,
          isDaytime: true,
          startTime: start,
          endTime: end,
          bird: birthBird,
          activity: PakshiActivity.values[dayActs[i]],
        ),
      );
    }
    for (var i = 0; i < 5; i++) {
      final start = sunset.add(Duration(milliseconds: (i * nightMs).round()));
      final end = sunset.add(
        Duration(milliseconds: ((i + 1) * nightMs).round()),
      );
      yamas.add(
        PakshiYama(
          yamaNumber: i + 1,
          isDaytime: false,
          startTime: start,
          endTime: end,
          bird: birthBird,
          activity: PakshiActivity.values[nightActs[i]],
        ),
      );
    }

    PakshiYama? current;
    for (final y in yamas) {
      if (y.contains(dateTime)) {
        current = y;
        break;
      }
    }

    return PanchaPakshiSchedule(
      date: anchorDate,
      paksha: tithi.paksha,
      birthBird: birthBird,
      sunrise: sunrise,
      sunset: sunset,
      nextSunrise: nextSunrise,
      yamas: yamas,
      currentYama: current,
    );
  }

  /// Convenience method returning the active [PakshiYama] at [dateTime].
  Future<PakshiYama> getCurrentActivity({
    required DateTime dateTime,
    required GeographicLocation location,
    required PakshiBird birthBird,
  }) async {
    final schedule = await calculateSchedule(
      dateTime: dateTime,
      location: location,
      birthBird: birthBird,
    );
    return schedule.currentYama ?? schedule.yamas.first;
  }
}
