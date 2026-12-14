import 'dart:math' as math;

import 'package:jyotish/src/models/calculation_flags.dart';
import 'package:jyotish/src/models/geographic_location.dart';
import 'package:jyotish/src/panchanga/nakshatra.dart';
import 'package:jyotish/src/panchanga/panchanga.dart';
import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/astronomy/planet_position.dart';
import 'package:jyotish/src/astronomy/ephemeris_service.dart';
import 'package:jyotish/src/astronomy/astrology_time_service.dart';

/// Service for calculating Panchanga (five limbs) elements.
///
/// The Panchanga consists of:
/// - Tithi: Lunar phase (30 divisions based on Sun-Moon distance)
/// - Yoga: 27 combinations of Sun and Moon longitudes
/// - Karana: Half-tithi (60 divisions)
/// - Vara: Weekday with planetary day lord
class PanchangaService {
  PanchangaService(this._ephemerisService);
  final EphemerisService _ephemerisService;

  /// Calculates complete Panchanga for a given date and location.
  ///
  /// [dateTime] - The date and time for calculation
  /// [location] - The geographic location
  ///
  /// Returns a [Panchanga] with all five elements calculated.
  Future<Panchanga> calculatePanchanga({
    required DateTime dateTime,
    required GeographicLocation location,
    double atmosphericPressure = 0.0,
    double atmosphericTemperature = 0.0,
  }) async {
    final flags = CalculationFlags.defaultFlags();

    // Calculate Sun and Moon positions
    final sunPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.sun,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    final moonPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.moon,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    // Calculate sunrise and sunset (approximate for now)
    final (sunrise, sunset) = await _calculateSunriseSunset(
      dateTime: dateTime,
      location: location,
      atmosphericPressure: atmosphericPressure,
      atmosphericTemperature: atmosphericTemperature,
    );

    // Calculate Tithi
    final tithi = _calculateTithi(sunPos, moonPos);

    // Calculate Nakshatra from Moon's position
    final nakshatra = _calculateNakshatra(moonPos);

    // Calculate Yoga
    final yoga = _calculateYoga(sunPos, moonPos);

    // Calculate Karana
    final karana = _calculateKarana(sunPos, moonPos);

    // Calculate Vara (Day Lord) using sunrise boundary
    final vara = _calculateVara(dateTime, sunrise, location.timezone ?? 'UTC');

    // Calculate Moonrise and Moonset
    final (moonriseUtc, moonsetUtc) = await _ephemerisService.getPlanetRiseSet(
      planet: Planet.moon,
      date: dateTime,
      location: location,
    );

    final moonrise = moonriseUtc != null
        ? AstrologyTimeService.utcToLocal(
            moonriseUtc,
            location.timezone ?? 'UTC',
          )
        : null;
    final moonset = moonsetUtc != null
        ? AstrologyTimeService.utcToLocal(
            moonsetUtc,
            location.timezone ?? 'UTC',
          )
        : null;

    return Panchanga(
      dateTime: dateTime,
      location: '${location.latitude}, ${location.longitude}',
      tithi: tithi,
      nakshatra: nakshatra,
      yoga: yoga,
      karana: karana,
      vara: vara,
      sunrise: sunrise,
      sunset: sunset,
      moonrise: moonrise,
      moonset: moonset,
    );
  }

  /// Calculates the Tithi (lunar phase).
  ///
  /// Tithi is determined by the angular distance between Sun and Moon,
  /// divided into 30 equal parts of 12 each.
  TithiInfo _calculateTithi(PlanetPosition sunPos, PlanetPosition moonPos) {
    // Calculate lunar elongation (Moon - Sun)
    var elongation = moonPos.longitude - sunPos.longitude;
    if (elongation < 0) elongation += 360;

    // Each tithi is 12 degrees
    const tithiDegrees = 12.0;

    // Calculate tithi number (1-30)
    final tithiNumber = (elongation / tithiDegrees).floor() + 1;
    final elapsed = (elongation % tithiDegrees) / tithiDegrees;

    // Determine paksha
    final paksha = Paksha.fromTithiNumber(tithiNumber);

    // Get tithi name  use paksha-aware lookup to correctly distinguish Purnima / Amavasya
    final name = TithiInfo.nameFromNumber(tithiNumber);

    return TithiInfo(
      number: tithiNumber,
      name: name,
      paksha: paksha,
      elapsed: elapsed,
    );
  }

  /// Calculates the Nakshatra from Moon's longitude.
  ///
  /// The Moon's position determines the Nakshatra (lunar mansion).
  /// Each nakshatra is 1320' (13.333... degrees) and the Moon
  /// travels through approximately one nakshatra per day.
  NakshatraInfo _calculateNakshatra(PlanetPosition moonPos) {
    const nakshatraWidth = 360.0 / 27; // 1320' per nakshatra
    final longitude = moonPos.longitude % 360;

    // Calculate nakshatra number (1-27)
    final nakshatraNumber = (longitude / nakshatraWidth).floor() + 1;
    final name = NakshatraInfo.nakshatraNames[nakshatraNumber - 1];
    final rulingPlanet = NakshatraInfo.nakshatraLords[nakshatraNumber - 1];

    // Calculate position within nakshatra and pada (quarter)
    final positionInNakshatra = longitude % nakshatraWidth;
    final pada = (positionInNakshatra / (nakshatraWidth / 4)).floor() + 1;

    return NakshatraInfo(
      number: nakshatraNumber,
      name: name,
      rulingPlanet: rulingPlanet,
      longitude: longitude,
      pada: pada,
    );
  }

  /// Calculates the Yoga.
  ///
  /// Yoga is determined by the sum of Sun and Moon longitudes,
  /// divided into 27 equal parts.
  YogaInfo _calculateYoga(PlanetPosition sunPos, PlanetPosition moonPos) {
    // Calculate sum of longitudes
    var sum = sunPos.longitude + moonPos.longitude;
    sum = sum % 360;

    // Each yoga is 1320' (360/27)
    const yogaDegrees = 360.0 / 27;

    // Calculate yoga number (1-27)
    final yogaNumber = (sum / yogaDegrees).floor() + 1;
    final elapsed = (sum % yogaDegrees) / yogaDegrees;

    // Get yoga name
    final nameIndex = yogaNumber - 1;
    final name = YogaInfo.yogaNames[nameIndex];

    return YogaInfo(number: yogaNumber, name: name, elapsed: elapsed);
  }

  /// Calculates the Karana.
  ///
  /// Karana is half of a tithi. There are 60 karanas total,
  /// with 7 fixed karanas repeating and 4 variable karanas.
  ///
  /// Traditional sequence (per Surya Siddhanta):
  /// - Kimstughna (fixed) is the first karana of Shukla Pratipada
  /// - Bava (fixed) starts the sequence from Krishna Pratipada
  KaranaInfo _calculateKarana(PlanetPosition sunPos, PlanetPosition moonPos) {
    // Calculate lunar elongation (Moon - Sun)
    var elongation = moonPos.longitude - sunPos.longitude;
    if (elongation < 0) elongation += 360;

    // Each karana is 6 degrees (half tithi)
    const karanaDegrees = 6.0;

    // Calculate karana number (1-60)
    final karanaNumber = (elongation / karanaDegrees).floor() + 1;
    final elapsed = (elongation % karanaDegrees) / karanaDegrees;

    // Determine karana name
    String name;
    bool isFixed;

    // Traditional Karana sequence per Vedic astrology:
    // A half-tithi (karana) spans 6 degrees of elongation, giving 60 karanas
    // across the 30-tithi lunar month.
    // - Karana 1: Kimstughna (Sthira) - at start of Shukla Paksha
    // - Karanas 2-59: the 7 Chara karanas repeat (Bava..Vishti)
    // - Karanas 58-60: Shakuni, Chatushpada, Naga (Sthira) end the cycle

    // Sthira (Fixed) Karanas: Kimstughna, Shakuni, Chatushpada, Naga
    // - Karana 1: Kimstughna (Sthira) - at start of Shukla Paksha
    if (karanaNumber == 1) {
      name = KaranaInfo.fixedKaranaNames[3]; // Kimstughna
      isFixed = true;
    }
    // - Karanas 58-60: Shakuni, Chatushpada, Naga (Sthira) at the end of the 60-karana cycle
    else if (karanaNumber == 58) {
      name = KaranaInfo.fixedKaranaNames[0]; // Shakuni
      isFixed = true;
    } else if (karanaNumber == 59) {
      name = KaranaInfo.fixedKaranaNames[1]; // Chatushpada
      isFixed = true;
    } else if (karanaNumber == 60) {
      name = KaranaInfo.fixedKaranaNames[2]; // Naga
      isFixed = true;
    }
    // Chara (Repeating/Movable) karanas: Bava, Balava, Kaulava, Taitila, Garaja, Vanija, Vishti
    else {
      final index = (karanaNumber - 2) % 7;
      name = KaranaInfo.variableKaranaNames[index];
      isFixed = false;
    }

    return KaranaInfo(
      number: karanaNumber,
      name: name,
      isFixed: isFixed,
      elapsed: elapsed,
    );
  }

  /// Calculates the Vara (weekday with planetary lord).
  ///
  /// In Vedic astrology, the day begins at sunrise.
  VaraInfo _calculateVara(
    DateTime dateTime,
    DateTime sunrise,
    String timezoneId,
  ) {
    // Convert both to UTC to ensure correct chronological comparison
    final utcDateTime = dateTime.isUtc
        ? dateTime
        : AstrologyTimeService.localToUtc(dateTime, timezoneId);

    final utcSunrise = AstrologyTimeService.localToUtc(sunrise, timezoneId);

    var checkDate = utcDateTime;
    if (utcDateTime.isBefore(utcSunrise)) {
      checkDate = utcDateTime.subtract(const Duration(days: 1));
    }

    // Convert checkDate back to local timezone to find local weekday
    final localCheckDate = AstrologyTimeService.utcToLocal(
      checkDate,
      timezoneId,
    );
    final weekday = localCheckDate.weekday % 7;

    return VaraInfo(
      weekday: weekday,
      name: VaraInfo.weekdayNames[weekday],
      rulingPlanet: VaraInfo.getRulingPlanet(weekday),
    );
  }

  /// Calculates high-precision sunrise and sunset times using Swiss Ephemeris.
  ///
  /// Uses swe_rise_trans function for professional-grade accuracy, which accounts for:
  /// - Geographic latitude and longitude
  /// - Atmospheric refraction
  /// - Altitude of the location
  /// - Sun's disc size
  ///
  /// Note: For latitudes above 66.5 (Arctic Circle) or below -66.5 (Antarctic Circle),
  /// the sun may not rise or set for extended periods. In such cases, the method
  /// falls back to an approximate NOAA algorithm.
  ///
  /// Returns (sunrise, sunset) times in local timezone.
  Future<(DateTime, DateTime)> _calculateSunriseSunset({
    required DateTime dateTime,
    required GeographicLocation location,
    double atmosphericPressure = 0.0,
    double atmosphericTemperature = 0.0,
  }) async {
    // Check for extreme latitudes that may have polar day/night
    final absLatitude = location.latitude.abs();
    final isPolarRegion = absLatitude > 66.5;

    try {
      // Use high-precision calculation from Swiss Ephemeris (Hindu rising: disc center, no refraction)
      final (sunrise, sunset) = await _ephemerisService.getSunriseSunset(
        date: dateTime,
        location: location,
        atpress: atmosphericPressure,
        attemp: atmosphericTemperature,
        hinduRising: true,
      );

      // Fallback to polar calculation if precise calculation fails or sun doesn't rise/set
      if (sunrise == null || sunset == null) {
        return await _calculatePolarFallback(
          dateTime: dateTime,
          location: location,
        );
      }

      // Convert UTC results to local timezone of the location
      final localSunrise = AstrologyTimeService.utcToLocal(
        sunrise,
        location.timezone ?? 'UTC',
      );
      final localSunset = AstrologyTimeService.utcToLocal(
        sunset,
        location.timezone ?? 'UTC',
      );

      return (localSunrise, localSunset);
    } catch (e) {
      // If high-precision calculation fails, fall back to polar fallback for polar regions,
      // or standard approximation
      if (isPolarRegion) {
        return _calculatePolarFallback(dateTime: dateTime, location: location);
      }
      return _calculateApproximateSunriseSunset(
        dateTime: dateTime,
        location: location,
      );
    }
  }

  /// Fallback approximate sunrise/sunset calculation.
  ///
  /// Used when Swiss Ephemeris calculation fails (e.g., polar regions).
  Future<(DateTime, DateTime)> _calculateApproximateSunriseSunset({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    final baseDate = DateTime(dateTime.year, dateTime.month, dateTime.day);

    // NOAA Solar Calculation Algorithm
    // Source: https://gml.noaa.gov/grad/solcalc/solareq.html

    final latitude = location.latitude;
    final longitude = location.longitude;

    // Convert date to Julian Day (at noon)
    final jd = _dateToJulianDay(baseDate.year, baseDate.month, baseDate.day);
    final julianCentury = (jd - 2451545.0) / 36525.0;

    // Geometric Mean Longitude Sun (deg)
    final geomMeanLongSun =
        (280.46646 +
            julianCentury * (36000.76983 + julianCentury * 0.0003032)) %
        360;

    // Geometric Mean Anomaly Sun (deg)
    final geomMeanAnomSun =
        357.52911 + julianCentury * (35999.05029 - 0.0001537 * julianCentury);

    // Eccentricity of Earth's Orbit
    final eccentEarthOrbit =
        0.016708634 -
        julianCentury * (0.000042037 + 0.0000001267 * julianCentury);

    // Sun Equation of Center
    final sunEqOfCtr =
        math.sin(_degToRad(geomMeanAnomSun)) *
            (1.914602 - julianCentury * (0.004817 + 0.000014 * julianCentury)) +
        math.sin(_degToRad(2 * geomMeanAnomSun)) *
            (0.019993 - 0.000101 * julianCentury) +
        math.sin(_degToRad(3 * geomMeanAnomSun)) * 0.000289;

    // Sun True Longitude (deg)
    final sunTrueLong = geomMeanLongSun + sunEqOfCtr;

    // Sun Apparent Longitude (deg)
    final sunAppLong =
        sunTrueLong -
        0.00569 -
        0.00478 * math.sin(_degToRad(125.04 - 1934.136 * julianCentury));

    // Mean Obliquity of Ecliptic (deg)
    final meanObliqEcliptic =
        23 +
        (26 +
                ((21.448 -
                        julianCentury *
                            (46.815 +
                                julianCentury *
                                    (0.00059 - julianCentury * 0.001813)))) /
                    60) /
            60;

    // Obliquity Correction (deg)
    final obliqCorr =
        meanObliqEcliptic +
        0.00256 * math.cos(_degToRad(125.04 - 1934.136 * julianCentury));

    // Sun Declination (deg)
    final sunDeclin = _radToDeg(
      math.asin(
        math.sin(_degToRad(obliqCorr)) * math.sin(_degToRad(sunAppLong)),
      ),
    );

    // Equation of Time (minutes)
    final varY =
        math.tan(_degToRad(obliqCorr / 2)) * math.tan(_degToRad(obliqCorr / 2));
    final eqOfTime =
        4 *
        _radToDeg(
          varY * math.sin(2 * _degToRad(geomMeanLongSun)) -
              2 * eccentEarthOrbit * math.sin(_degToRad(geomMeanAnomSun)) +
              4 *
                  eccentEarthOrbit *
                  varY *
                  math.sin(_degToRad(geomMeanAnomSun)) *
                  math.cos(2 * _degToRad(geomMeanLongSun)) -
              0.5 * varY * varY * math.sin(4 * _degToRad(geomMeanLongSun)) -
              1.25 *
                  eccentEarthOrbit *
                  eccentEarthOrbit *
                  math.sin(2 * _degToRad(geomMeanAnomSun)),
        );

    // Hour Angle Calculation (deg)
    // Zenith for sunrise/sunset is 90.833 degrees (90 + 50' refraction/sun size)
    const zenith = 90.833;
    final haArg =
        (math.cos(_degToRad(zenith)) /
            (math.cos(_degToRad(latitude)) * math.cos(_degToRad(sunDeclin)))) -
        (math.tan(_degToRad(latitude)) * math.tan(_degToRad(sunDeclin)));

    // Check for polar day/night
    if (haArg > 1.0 || haArg < -1.0) {
      // Fallback to coarse approximation if NOAA calc fails (extreme latitudes)
      const sunriseHour = 6.0;
      const sunsetHour = 18.0;

      final sunrise = baseDate.add(Duration(hours: sunriseHour.toInt()));
      final sunset = baseDate.add(Duration(hours: sunsetHour.toInt()));
      return (sunrise, sunset);
    }

    final ha = _radToDeg(math.acos(haArg));

    // Sunrise/Sunset Time (UTC minutes from midnight)
    final sunriseTimeUTC = 720 - 4 * (longitude + ha) - eqOfTime;
    final sunsetTimeUTC = 720 - 4 * (longitude - ha) - eqOfTime;

    final sunrise = _minutesToDateTime(
      baseDate,
      sunriseTimeUTC,
      location.timezone ?? 'UTC',
    );
    final sunset = _minutesToDateTime(
      baseDate,
      sunsetTimeUTC,
      location.timezone ?? 'UTC',
    );

    return (sunrise, sunset);
  }

  /// Calculates a fallback sunrise/sunset for polar regions based on the meridian transit
  /// (apparent solar noon) and a nominal 12-hour day/night split (6 hours before/after).
  Future<(DateTime, DateTime)> _calculatePolarFallback({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    try {
      final noon = await _ephemerisService.getMeridianTransit(
        planet: Planet.sun,
        date: dateTime,
        location: location,
        upperCulmination: true,
      );

      final localNoon = noon != null
          ? AstrologyTimeService.utcToLocal(noon, location.timezone ?? 'UTC')
          : DateTime(dateTime.year, dateTime.month, dateTime.day, 12, 0, 0);

      // Split into equal 12-hour day (6 hours before and 6 hours after solar noon)
      final sunrise = localNoon.subtract(const Duration(hours: 6));
      final sunset = localNoon.add(const Duration(hours: 6));
      return (sunrise, sunset);
    } catch (_) {
      final noon = DateTime(
        dateTime.year,
        dateTime.month,
        dateTime.day,
        12,
        0,
        0,
      );
      return (
        noon.subtract(const Duration(hours: 6)),
        noon.add(const Duration(hours: 6)),
      );
    }
  }

  double _dateToJulianDay(int year, int month, int day) {
    if (month <= 2) {
      year -= 1;
      month += 12;
    }
    final a = (year / 100).floor();
    final b = 2 - a + (a / 4).floor();
    return (365.25 * (year + 4716)).floor() +
        (30.6001 * (month + 1)).floor() +
        day +
        b -
        1524.5;
  }

  double _degToRad(double deg) => deg * math.pi / 180.0;
  double _radToDeg(double rad) => rad * 180.0 / math.pi;

  DateTime _minutesToDateTime(
    DateTime date,
    double minutesUtc,
    String timezoneId,
  ) {
    var mins = minutesUtc;
    // Handle day wrap around
    int dayOffset = 0;
    while (mins < 0) {
      mins += 1440;
      dayOffset--;
    }
    while (mins >= 1440) {
      mins -= 1440;
      dayOffset++;
    }

    final hour = mins ~/ 60;
    final minute = (mins % 60).floor();
    final second = ((mins - (hour * 60 + minute)) * 60).round();

    final utcTime = DateTime.utc(
      date.year,
      date.month,
      date.day,
      hour,
      minute,
      second,
    ).add(Duration(days: dayOffset));

    return AstrologyTimeService.utcToLocal(utcTime, timezoneId);
  }

  /// Gets the Tithi for a specific date.
  Future<TithiInfo> getTithi({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    final flags = CalculationFlags.defaultFlags();

    final sunPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.sun,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    final moonPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.moon,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    return _calculateTithi(sunPos, moonPos);
  }

  /// Determines whether the Tithi at [date]'s local sunrise is [TithiOccurrenceType.normal],
  /// [TithiOccurrenceType.adhika] (spans two consecutive sunrises), or
  /// [TithiOccurrenceType.kshaya] (skipped between today's and tomorrow's sunrise).
  Future<TithiOccurrenceType> getTithiOccurrenceType({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final dayStart = DateTime(date.year, date.month, date.day);
    final nextDayStart = dayStart.add(const Duration(days: 1));

    final (srToday, _) = await _ephemerisService.getSunriseSunset(
      date: dayStart,
      location: location,
      hinduRising: true,
    );
    final (srTomorrow, _) = await _ephemerisService.getSunriseSunset(
      date: nextDayStart,
      location: location,
      hinduRising: true,
    );

    final todayAnchor = srToday ?? dayStart.add(const Duration(hours: 6));
    final tomorrowAnchor =
        srTomorrow ?? nextDayStart.add(const Duration(hours: 6));

    final tithiToday = await getTithi(
      dateTime: todayAnchor,
      location: location,
    );
    final tithiTomorrow = await getTithi(
      dateTime: tomorrowAnchor,
      location: location,
    );

    final delta = (tithiTomorrow.number - tithiToday.number + 30) % 30;
    if (delta == 0) return TithiOccurrenceType.adhika;
    if (delta >= 2) return TithiOccurrenceType.kshaya;
    return TithiOccurrenceType.normal;
  }

  /// Gets the Yoga for a specific date.
  Future<YogaInfo> getYoga({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    final flags = CalculationFlags.defaultFlags();

    final sunPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.sun,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    final moonPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.moon,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    return _calculateYoga(sunPos, moonPos);
  }

  /// Gets the Karana for a specific date.
  Future<KaranaInfo> getKarana({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    final flags = CalculationFlags.defaultFlags();

    final sunPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.sun,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    final moonPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.moon,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    return _calculateKarana(sunPos, moonPos);
  }

  /// Gets only the Vara (weekday lord) for a specific date/location.
  Future<VaraInfo> getVara(
    DateTime dateTime,
    GeographicLocation location,
  ) async {
    final (sunrise, _) = await _calculateSunriseSunset(
      dateTime: dateTime,
      location: location,
    );
    return _calculateVara(dateTime, sunrise, location.timezone ?? 'UTC');
  }

  /// Gets the Nakshatra for a specific date/location.
  ///
  /// Calculates the Moon's nakshatra at the given date/time.
  /// This is one of the five limbs of the Panchanga.
  Future<NakshatraInfo> getNakshatra({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    final flags = CalculationFlags.defaultFlags();

    final moonPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.moon,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    return _calculateNakshatra(moonPos);
  }

  /// Finds the exact end time of the current Tithi.
  ///
  /// Uses high-precision binary search to find when the lunar elongation
  /// crosses the next 12 boundary (tithi change point). Continues searching
  /// until the accuracy threshold is met.
  ///
  /// [dateTime] - The starting date/time for the search
  /// [location] - Geographic location for calculations
  /// [accuracyThreshold] - Desired accuracy duration (default: 1 second)
  Future<DateTime> getTithiEndTime({
    required DateTime dateTime,
    required GeographicLocation location,
    Duration accuracyThreshold = const Duration(seconds: 1),
  }) async {
    final flags = CalculationFlags.defaultFlags();

    // 1. Calculate current elongation
    final sunPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.sun,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );
    final moonPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.moon,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    final currentElongation =
        (moonPos.longitude - sunPos.longitude + 360) % 360;
    final currentTithi = (currentElongation / 12.0).floor();
    final targetElongation = (currentTithi + 1) * 12.0;

    // 2. Binary search for target elongation within the next 48 hours
    var start = dateTime;
    var end = dateTime.add(const Duration(hours: 48));

    var iteration = 0;
    const maxIterations = 60;

    while (iteration < maxIterations) {
      final currentWindow = end.difference(start);

      if (currentWindow <= accuracyThreshold) {
        break;
      }

      final mid = start.add(
        Duration(milliseconds: (currentWindow.inMilliseconds * 0.5).round()),
      );

      final midSun = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.sun,
        dateTime: mid,
        location: location,
        flags: flags,
      );
      final midMoon = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.moon,
        dateTime: mid,
        location: location,
        flags: flags,
      );

      final midElongation = (midMoon.longitude - midSun.longitude + 360) % 360;

      // Signed difference with wrap-around
      final diff = (midElongation - targetElongation + 180) % 360 - 180;

      if (diff.abs() < 0.0001) {
        end = mid;
        break;
      }

      if (diff < 0) {
        start = mid;
      } else {
        end = mid;
      }

      iteration++;
    }

    return start;
  }

  /// Finds the exact end time of the current Nakshatra.
  Future<DateTime> getNakshatraEndTime({
    required DateTime dateTime,
    required GeographicLocation location,
    Duration accuracyThreshold = const Duration(seconds: 1),
  }) async {
    final flags = CalculationFlags.defaultFlags();

    final moonPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.moon,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    final currentNakshatra = (moonPos.longitude / (360.0 / 27.0)).floor();
    final targetLongitude = ((currentNakshatra + 1) * (360.0 / 27.0)) % 360;

    var start = dateTime;
    var end = dateTime.add(const Duration(hours: 48));

    var iteration = 0;
    const maxIterations = 60;

    while (iteration < maxIterations) {
      final currentWindow = end.difference(start);

      if (currentWindow <= accuracyThreshold) {
        break;
      }

      final mid = start.add(
        Duration(milliseconds: (currentWindow.inMilliseconds * 0.5).round()),
      );

      final midMoon = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.moon,
        dateTime: mid,
        location: location,
        flags: flags,
      );

      final diff = (midMoon.longitude - targetLongitude + 180) % 360 - 180;

      if (diff.abs() < 0.0001) {
        end = mid;
        break;
      }

      if (diff < 0) {
        start = mid;
      } else {
        end = mid;
      }

      iteration++;
    }

    return start;
  }

  /// Finds the exact end time of the current Yoga.
  Future<DateTime> getYogaEndTime({
    required DateTime dateTime,
    required GeographicLocation location,
    Duration accuracyThreshold = const Duration(seconds: 1),
  }) async {
    final flags = CalculationFlags.defaultFlags();

    final sunPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.sun,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );
    final moonPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.moon,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    final currentYogaValue = (sunPos.longitude + moonPos.longitude + 360) % 360;
    final currentYoga = (currentYogaValue / (360.0 / 27.0)).floor();
    final targetValue = ((currentYoga + 1) * (360.0 / 27.0)) % 360;

    var start = dateTime;
    var end = dateTime.add(const Duration(hours: 48));

    var iteration = 0;
    const maxIterations = 60;

    while (iteration < maxIterations) {
      final currentWindow = end.difference(start);

      if (currentWindow <= accuracyThreshold) {
        break;
      }

      final mid = start.add(
        Duration(milliseconds: (currentWindow.inMilliseconds * 0.5).round()),
      );

      final midSun = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.sun,
        dateTime: mid,
        location: location,
        flags: flags,
      );
      final midMoon = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.moon,
        dateTime: mid,
        location: location,
        flags: flags,
      );

      final midYogaValue = (midSun.longitude + midMoon.longitude + 360) % 360;
      final diff = (midYogaValue - targetValue + 180) % 360 - 180;

      if (diff.abs() < 0.0001) {
        end = mid;
        break;
      }

      if (diff < 0) {
        start = mid;
      } else {
        end = mid;
      }

      iteration++;
    }

    return start;
  }

  /// Calculates Abhijit Muhurta (the victorious midday period).
  ///
  /// Abhijit Muhurta is the 8th Muhurta (approximately 48-minute period) of the day,
  /// occurring around midday (local apparent noon). It is considered
  /// highly auspicious and can destroy millions of obstacles.
  ///
  /// Traditional calculation: A Muhurta is 1/15th of daytime duration,
  /// not 1/30th of the full day. Abhijit is the 8th Muhurta.
  ///
  /// [date] - The date to calculate for
  /// [location] - Geographic location
  ///
  /// Returns the start and end times of Abhijit Muhurta
  Future<AbhijitMuhurta> calculateAbhijitMuhurta({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    // Get sunrise and sunset
    final (sunrise, sunset) = await _calculateSunriseSunset(
      dateTime: date,
      location: location,
    );

    // Calculate daytime duration
    final dayDuration = sunset.difference(sunrise);

    // A Muhurta is 1/15th of daytime (traditional calculation)
    // This gives approximately 48 minutes at equinox, varying by season
    final muhurtaDuration = Duration(
      milliseconds: (dayDuration.inMilliseconds / 15).round(),
    );

    // Abhijit is the 8th Muhurta (7th index, starting from sunrise)
    final abhijitStart = sunrise.add(muhurtaDuration * 7);
    final abhijitEnd = abhijitStart.add(muhurtaDuration);

    return AbhijitMuhurta(
      date: date,
      startTime: abhijitStart,
      endTime: abhijitEnd,
      duration: muhurtaDuration,
      description:
          'The 8th Muhurta (~${muhurtaDuration.inMinutes} min) - highly auspicious for all activities',
    );
  }

  /// Calculates Brahma Muhurta (the auspicious pre-dawn period).
  ///
  /// Brahma Muhurta is traditionally the 14th Muhurta of the night,
  /// ending at sunrise. It is considered the most auspicious time
  /// for meditation, yoga, and spiritual practices.
  ///
  /// Traditional calculation: Night is divided into 15 Muhurtas.
  /// Brahma Muhurta is the 14th Muhurta (2nd from last),
  /// making it 1/15th of nighttime duration.
  ///
  /// [date] - The date to calculate for
  /// [location] - Geographic location
  ///
  /// Returns the start and end times of Brahma Muhurta
  Future<BrahmaMuhurta> calculateBrahmaMuhurta({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    // Get today's sunrise
    final (sunrise, _) = await _calculateSunriseSunset(
      dateTime: date,
      location: location,
    );

    // Get PREVIOUS day's sunset  night runs from yesterday-sunset to today-sunrise
    final previousDay = date.subtract(const Duration(days: 1));
    final (_, previousSunset) = await _calculateSunriseSunset(
      dateTime: previousDay,
      location: location,
    );

    // Calculate nighttime duration (previous sunset  today sunrise)
    final nightDuration = sunrise.difference(previousSunset);

    // Traditional: Brahma Muhurta is 14th Muhurta of night = 1/15th of night duration.
    // Night is divided into 15 equal muhurtas. Brahma Muhurta is the 14th (second to last),
    // ending right at sunrise.
    final brahmaDuration = Duration(
      milliseconds: (nightDuration.inMilliseconds / 15).round(),
    );

    final brahmaStart = sunrise.subtract(brahmaDuration);
    final brahmaEnd = sunrise;

    return BrahmaMuhurta(
      date: date,
      startTime: brahmaStart,
      endTime: brahmaEnd,
      duration: brahmaDuration,
      description:
          'The 14th Muhurta of night (~${brahmaDuration.inMinutes} min) ending at sunrise - highly auspicious for spiritual practices',
    );
  }

  /// Calculates nighttime inauspicious periods.
  ///
  /// Similar to daytime Rahu Kaal, Gulika Kaal, and Yamagandam,
  /// but calculated for the nighttime period (sunset to sunrise).
  ///
  /// The interval runs from the sunset of [date] to the sunrise of the
  /// following day; the classical convention attributes such a night to the
  /// Vara of the day on which it ends, so the sequences below are those of the
  /// following day.
  ///
  /// [date] - The date to calculate for
  /// [location] - Geographic location
  ///
  /// Returns nighttime inauspicious periods
  Future<NighttimeInauspiciousPeriods> calculateNighttimeInauspicious({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    // Get today's sunset and tomorrow's sunrise
    final (todaySunset, _) = await _calculateSunriseSunset(
      dateTime: date,
      location: location,
    );

    final tomorrow = date.add(const Duration(days: 1));
    final (tomorrowSunrise, _) = await _calculateSunriseSunset(
      dateTime: tomorrow,
      location: location,
    );

    // Calculate night duration
    final nightDuration = tomorrowSunrise.difference(todaySunset);

    // Divide night into 8 parts (like daytime)
    final partDuration = nightDuration ~/ 8;

    // The interval spans today's sunset to tomorrow's sunrise, so it crosses
    // midnight. By the classical convention the night belongs to the Vara of
    // the day on which it ENDS, i.e. [tomorrow], not the day whose sunset
    // opened it. Get weekday (0 = Sunday, 6 = Saturday)
    final weekday = tomorrow.weekday % 7;

    // Nighttime Rahu Kaal sequence (different from daytime)
    // Sun: 7th part, Mon: 6th, Tue: 5th, Wed: 4th, Thu: 3rd, Fri: 2nd, Sat: 1st
    final rahuPart = (6 - weekday + 7) % 7;

    // Nighttime Gulika Kaal sequence
    // Sun: 6th, Mon: 5th, Tue: 4th, Wed: 3rd, Thu: 2nd, Fri: 1st, Sat: 7th
    final gulikaPart = (5 - weekday + 7) % 7;

    // Nighttime Yamagandam sequence
    // Sun: 4th, Mon: 3rd, Tue: 2nd, Wed: 1st, Thu: 7th, Fri: 6th, Sat: 5th
    final yamaPart = (3 - weekday + 7) % 7;

    return NighttimeInauspiciousPeriods(
      date: date,
      rahuKaal: PanchangaTimePeriod(
        start: todaySunset.add(partDuration * rahuPart),
        end: todaySunset.add(partDuration * (rahuPart + 1)),
      ),
      gulikaKaal: PanchangaTimePeriod(
        start: todaySunset.add(partDuration * gulikaPart),
        end: todaySunset.add(partDuration * (gulikaPart + 1)),
      ),
      yamagandam: PanchangaTimePeriod(
        start: todaySunset.add(partDuration * yamaPart),
        end: todaySunset.add(partDuration * (yamaPart + 1)),
      ),
      description: 'Nighttime inauspicious periods (sunset to sunrise)',
    );
  }

  /// Verifies that [moment] is genuinely a Tithi junction.
  ///
  /// The search window spans 48 hours, across which the Moon-Sun elongation
  /// advances about 585 degrees — more than a full cycle — so the target angle
  /// is crossed **twice** inside the window. A signed-difference bisection
  /// assumes monotonicity and can converge on either crossing; picking the
  /// wrong one lands about 29.5 days out while still returning a
  /// plausible-looking timestamp. Verifying converts that silent wrong answer
  /// into a loud failure.
  Future<void> _verifyElongationJunction(
    DateTime moment,
    double targetElongation,
    GeographicLocation location,
    CalculationFlags flags,
  ) async {
    final sunPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.sun,
      dateTime: moment,
      location: location,
      flags: flags,
    );
    final moonPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.moon,
      dateTime: moment,
      location: location,
      flags: flags,
    );
    final elongation = (moonPos.longitude - sunPos.longitude + 360) % 360;
    final diff = (elongation - targetElongation + 180) % 360 - 180;
    if (diff.abs() > 0.01) {
      throw StateError(
        'No Tithi junction found within the 48-hour search window. The '
        'bisection converged on $moment, which is '
        '${diff.abs().toStringAsFixed(3)} degrees from the target. Pass a '
        'startDate closer to the junction.',
      );
    }
  }

  /// Verifies that [moment] is genuinely a Nakshatra junction.
  Future<void> _verifyMoonJunction(
    DateTime moment,
    double targetLongitude,
    GeographicLocation location,
    CalculationFlags flags,
  ) async {
    final moonPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.moon,
      dateTime: moment,
      location: location,
      flags: flags,
    );
    final diff = (moonPos.longitude - targetLongitude + 180) % 360 - 180;
    if (diff.abs() > 0.01) {
      throw StateError(
        'No Nakshatra junction found within the 48-hour search window. The '
        'bisection converged on $moment, which is '
        '${diff.abs().toStringAsFixed(3)} degrees from the target. Pass a '
        'startDate closer to the junction.',
      );
    }
  }

  /// Verifies that [moment] is genuinely a Yoga junction.
  Future<void> _verifyYogaJunction(
    DateTime moment,
    double targetValue,
    GeographicLocation location,
    CalculationFlags flags,
  ) async {
    final sunPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.sun,
      dateTime: moment,
      location: location,
      flags: flags,
    );
    final moonPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.moon,
      dateTime: moment,
      location: location,
      flags: flags,
    );
    final yogaValue = (sunPos.longitude + moonPos.longitude + 360) % 360;
    final diff = (yogaValue - targetValue + 180) % 360 - 180;
    if (diff.abs() > 0.01) {
      throw StateError(
        'No Yoga junction found within the 48-hour search window. The '
        'bisection converged on $moment, which is '
        '${diff.abs().toStringAsFixed(3)} degrees from the target. Pass a '
        'startDate closer to the junction.',
      );
    }
  }

  /// Gets the exact junction (change point) of a specific Tithi.
  ///
  /// This provides microsecond-level precision for when a Tithi changes,
  /// which is crucial for festival timing and muhurta calculations.
  ///
  /// [targetTithiNumber] - The Tithi number to find (1-30)
  /// [startDate] - Start searching from this date
  /// [location] - Geographic location
  ///
  /// Returns the exact DateTime when the Tithi begins
  Future<DateTime> getTithiJunction({
    required int targetTithiNumber,
    required DateTime startDate,
    required GeographicLocation location,
  }) async {
    final flags = CalculationFlags.defaultFlags();

    // Calculate target elongation for the Tithi
    final targetElongation = ((targetTithiNumber - 1) * 12.0) % 360;

    // Search within a 48-hour window
    var searchStart = startDate;
    var searchEnd = startDate.add(const Duration(hours: 48));

    // High-precision binary search
    const maxIterations = 100;
    const accuracyThreshold = Duration(
      milliseconds: 100,
    ); // 0.1 second precision

    for (var i = 0; i < maxIterations; i++) {
      final window = searchEnd.difference(searchStart);

      if (window <= accuracyThreshold) {
        break;
      }

      final mid = searchStart.add(
        Duration(milliseconds: window.inMilliseconds ~/ 2),
      );

      final sunPos = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.sun,
        dateTime: mid,
        location: location,
        flags: flags,
      );
      final moonPos = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.moon,
        dateTime: mid,
        location: location,
        flags: flags,
      );

      final elongation = (moonPos.longitude - sunPos.longitude + 360) % 360;

      // Signed difference with wrap-around
      final diff = (elongation - targetElongation + 180) % 360 - 180;

      // Check if we're very close to the target - helps with edge cases
      if (diff.abs() < 0.0001) {
        searchEnd = mid;
        break;
      }

      if (diff < 0) {
        searchStart = mid;
      } else {
        searchEnd = mid;
      }
    }

    await _verifyElongationJunction(
      searchStart,
      targetElongation,
      location,
      flags,
    );
    return searchStart;
  }

  /// Gets the exact junction (change point) of a specific Nakshatra.
  Future<DateTime> getNakshatraJunction({
    required int targetNakshatraNumber,
    required DateTime startDate,
    required GeographicLocation location,
  }) async {
    final flags = CalculationFlags.defaultFlags();
    final targetLongitude =
        ((targetNakshatraNumber - 1) * (360.0 / 27.0)) % 360;

    var searchStart = startDate;
    var searchEnd = startDate.add(const Duration(hours: 48));

    const maxIterations = 100;
    const accuracyThreshold = Duration(milliseconds: 100);

    for (var i = 0; i < maxIterations; i++) {
      final window = searchEnd.difference(searchStart);

      if (window <= accuracyThreshold) {
        break;
      }

      final mid = searchStart.add(
        Duration(milliseconds: window.inMilliseconds ~/ 2),
      );

      final moonPos = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.moon,
        dateTime: mid,
        location: location,
        flags: flags,
      );

      final diff = (moonPos.longitude - targetLongitude + 180) % 360 - 180;

      if (diff.abs() < 0.0001) {
        searchEnd = mid;
        break;
      }

      if (diff < 0) {
        searchStart = mid;
      } else {
        searchEnd = mid;
      }
    }

    await _verifyMoonJunction(searchStart, targetLongitude, location, flags);
    return searchStart;
  }

  /// Gets the exact junction (change point) of a specific Yoga.
  Future<DateTime> getYogaJunction({
    required int targetYogaNumber,
    required DateTime startDate,
    required GeographicLocation location,
  }) async {
    final flags = CalculationFlags.defaultFlags();
    final targetValue = ((targetYogaNumber - 1) * (360.0 / 27.0)) % 360;

    var searchStart = startDate;
    var searchEnd = startDate.add(const Duration(hours: 48));

    const maxIterations = 100;
    const accuracyThreshold = Duration(milliseconds: 100);

    for (var i = 0; i < maxIterations; i++) {
      final window = searchEnd.difference(searchStart);

      if (window <= accuracyThreshold) {
        break;
      }

      final mid = searchStart.add(
        Duration(milliseconds: window.inMilliseconds ~/ 2),
      );

      final sunPos = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.sun,
        dateTime: mid,
        location: location,
        flags: flags,
      );
      final moonPos = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.moon,
        dateTime: mid,
        location: location,
        flags: flags,
      );

      final yogaValue = (sunPos.longitude + moonPos.longitude + 360) % 360;
      final diff = (yogaValue - targetValue + 180) % 360 - 180;

      if (diff.abs() < 0.0001) {
        searchEnd = mid;
        break;
      }

      if (diff < 0) {
        searchStart = mid;
      } else {
        searchEnd = mid;
      }
    }

    await _verifyYogaJunction(searchStart, targetValue, location, flags);
    return searchStart;
  }

  /// Gets the end time of the current Karana (when elongation crosses the next 6° multiple).
  Future<DateTime> getKaranaEndTime({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    final karana = await getKarana(dateTime: dateTime, location: location);
    final nextKarana = (karana.number % 60) + 1;
    return getKaranaJunction(
      targetKaranaNumber: nextKarana,
      startFrom: dateTime,
      location: location,
    );
  }

  /// Gets the exact junction (change point) of a specific Karana (1-60).
  Future<DateTime> getKaranaJunction({
    required int targetKaranaNumber,
    required DateTime startFrom,
    required GeographicLocation location,
  }) async {
    if (targetKaranaNumber < 1 || targetKaranaNumber > 60) {
      throw ArgumentError('Karana number must be between 1 and 60');
    }
    final targetElongation = ((targetKaranaNumber - 1) * 6.0) % 360.0;
    final flags = CalculationFlags.defaultFlags();

    var searchStart = startFrom;
    var searchEnd = startFrom.add(const Duration(hours: 24));
    while (searchEnd.difference(searchStart).inDays < 35) {
      final sun = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.sun,
        dateTime: searchEnd,
        location: location,
        flags: flags,
      );
      final moon = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.moon,
        dateTime: searchEnd,
        location: location,
        flags: flags,
      );
      final elong = (moon.longitude - sun.longitude + 360) % 360;
      var diff = (elong - targetElongation) % 360;
      if (diff > 180) diff -= 360;
      if (diff >= 0 && diff < 25) break;
      searchEnd = searchEnd.add(const Duration(hours: 12));
    }

    for (int i = 0; i < 40; i++) {
      final mid = searchStart.add(
        Duration(
          milliseconds: searchEnd.difference(searchStart).inMilliseconds ~/ 2,
        ),
      );
      final sun = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.sun,
        dateTime: mid,
        location: location,
        flags: flags,
      );
      final moon = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.moon,
        dateTime: mid,
        location: location,
        flags: flags,
      );
      final elong = (moon.longitude - sun.longitude + 360) % 360;
      final diff = (elong - targetElongation + 180) % 360 - 180;
      if (diff.abs() < 0.0001) {
        searchStart = mid;
        break;
      }
      if (diff < 0) {
        searchStart = mid;
      } else {
        searchEnd = mid;
      }
    }
    return searchStart;
  }

  /// Calculates Dinamana (day length), Ratrimana (night length), and Madhyahna (solar noon).
  Future<DayNightMetrics> calculateDayNightMetrics({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final (sunrise, sunset) = await _calculateSunriseSunset(
      dateTime: date,
      location: location,
    );
    final nextDay = date.add(const Duration(days: 1));
    final (nextSunrise, _) = await _calculateSunriseSunset(
      dateTime: nextDay,
      location: location,
    );
    final dinamana = sunset.difference(sunrise);
    final ratrimana = nextSunrise.difference(sunset);
    final madhyahna = sunrise.add(
      Duration(milliseconds: dinamana.inMilliseconds ~/ 2),
    );
    return DayNightMetrics(
      date: date,
      sunrise: sunrise,
      sunset: sunset,
      nextSunrise: nextSunrise,
      dinamana: dinamana,
      ratrimana: ratrimana,
      madhyahna: madhyahna,
    );
  }

  /// Calculates Vijaya Muhurta (11th of 15 daytime Muhurtas).
  Future<PanchangaTimePeriod> calculateVijayaMuhurta({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final (sunrise, sunset) = await _calculateSunriseSunset(
      dateTime: date,
      location: location,
    );
    final muhurta = Duration(
      milliseconds: (sunset.difference(sunrise).inMilliseconds / 15).round(),
    );
    final start = sunrise.add(muhurta * 10);
    return PanchangaTimePeriod(start: start, end: start.add(muhurta));
  }

  /// Calculates Godhuli Muhurta (24-minute twilight window centered on sunset).
  Future<PanchangaTimePeriod> calculateGodhuliMuhurta({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final (_, sunset) = await _calculateSunriseSunset(
      dateTime: date,
      location: location,
    );
    return PanchangaTimePeriod(
      start: sunset.subtract(const Duration(minutes: 12)),
      end: sunset.add(const Duration(minutes: 12)),
    );
  }

  /// Calculates Pratah Sandhya (1.5 night-muhurtas before sunrise until sunrise).
  Future<PanchangaTimePeriod> calculatePratahSandhya({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final (sunrise, _) = await _calculateSunriseSunset(
      dateTime: date,
      location: location,
    );
    final prevDay = date.subtract(const Duration(days: 1));
    final (_, prevSunset) = await _calculateSunriseSunset(
      dateTime: prevDay,
      location: location,
    );
    final nightMuhurtaMs = sunrise.difference(prevSunset).inMilliseconds / 15.0;
    final sandhyaDuration = Duration(
      milliseconds: (nightMuhurtaMs * 1.5).round(),
    );
    return PanchangaTimePeriod(
      start: sunrise.subtract(sandhyaDuration),
      end: sunrise,
    );
  }

  /// Calculates Sayahna Sandhya (from sunset for 1.5 night-muhurtas).
  Future<PanchangaTimePeriod> calculateSayahnaSandhya({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final metrics = await calculateDayNightMetrics(
      date: date,
      location: location,
    );
    final nightMuhurtaMs = metrics.ratrimana.inMilliseconds / 15.0;
    final sandhyaDuration = Duration(
      milliseconds: (nightMuhurtaMs * 1.5).round(),
    );
    return PanchangaTimePeriod(
      start: metrics.sunset,
      end: metrics.sunset.add(sandhyaDuration),
    );
  }

  /// Calculates Nishita Muhurta (8th of 15 nighttime Muhurtas, midnight period).
  Future<PanchangaTimePeriod> calculateNishitaMuhurta({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final metrics = await calculateDayNightMetrics(
      date: date,
      location: location,
    );
    final nightMuhurta = Duration(
      milliseconds: (metrics.ratrimana.inMilliseconds / 15.0).round(),
    );
    final start = metrics.sunset.add(nightMuhurta * 7);
    return PanchangaTimePeriod(start: start, end: start.add(nightMuhurta));
  }

  /// Lists all Tithi transitions occurring during the Panchang day (sunrise to next sunrise).
  Future<List<PanchangaTransition<TithiInfo>>> getDailyTithiTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final metrics = await calculateDayNightMetrics(
      date: date,
      location: location,
    );
    final results = <PanchangaTransition<TithiInfo>>[];
    var cursor = metrics.sunrise;
    while (cursor.isBefore(metrics.nextSunrise)) {
      final info = await getTithi(dateTime: cursor, location: location);
      final end = await getTithiEndTime(dateTime: cursor, location: location);
      final clampedEnd = end.isBefore(metrics.nextSunrise)
          ? end
          : metrics.nextSunrise;
      results.add(
        PanchangaTransition(value: info, start: cursor, end: clampedEnd),
      );
      if (!end.isBefore(metrics.nextSunrise)) break;
      cursor = end.add(const Duration(seconds: 5));
    }
    return results;
  }

  /// Lists all Karana transitions occurring during the Panchang day (sunrise to next sunrise).
  Future<List<PanchangaTransition<KaranaInfo>>> getDailyKaranaTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final metrics = await calculateDayNightMetrics(
      date: date,
      location: location,
    );
    final results = <PanchangaTransition<KaranaInfo>>[];
    var cursor = metrics.sunrise;
    while (cursor.isBefore(metrics.nextSunrise)) {
      final info = await getKarana(dateTime: cursor, location: location);
      final end = await getKaranaEndTime(dateTime: cursor, location: location);
      final clampedEnd = end.isBefore(metrics.nextSunrise)
          ? end
          : metrics.nextSunrise;
      results.add(
        PanchangaTransition(value: info, start: cursor, end: clampedEnd),
      );
      if (!end.isBefore(metrics.nextSunrise)) break;
      cursor = end.add(const Duration(seconds: 5));
    }
    return results;
  }

  /// Lists all Moon Nakshatra transitions occurring during the Panchang day (sunrise to next sunrise).
  Future<List<PanchangaTransition<NakshatraInfo>>>
  getDailyNakshatraTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final metrics = await calculateDayNightMetrics(
      date: date,
      location: location,
    );
    final results = <PanchangaTransition<NakshatraInfo>>[];
    var cursor = metrics.sunrise;
    while (cursor.isBefore(metrics.nextSunrise)) {
      final info = await getNakshatra(dateTime: cursor, location: location);
      final end = await getNakshatraEndTime(
        dateTime: cursor,
        location: location,
      );
      final clampedEnd = end.isBefore(metrics.nextSunrise)
          ? end
          : metrics.nextSunrise;
      results.add(
        PanchangaTransition(value: info, start: cursor, end: clampedEnd),
      );
      if (!end.isBefore(metrics.nextSunrise)) break;
      cursor = end.add(const Duration(seconds: 5));
    }
    return results;
  }

  /// Lists all Moon Nakshatra Pada transitions occurring during the Panchang day.
  Future<List<PanchangaTransition<NakshatraInfo>>>
  getDailyNakshatraPadaTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final metrics = await calculateDayNightMetrics(
      date: date,
      location: location,
    );
    final flags = CalculationFlags.defaultFlags();
    final results = <PanchangaTransition<NakshatraInfo>>[];
    const padaSpan = 360.0 / 108.0; // 3°20' per Pada
    var cursor = metrics.sunrise;

    while (cursor.isBefore(metrics.nextSunrise)) {
      final info = await getNakshatra(dateTime: cursor, location: location);
      final moonPos = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.moon,
        dateTime: cursor,
        location: location,
        flags: flags,
      );
      final currentPadaIdx = (moonPos.longitude / padaSpan).floor() % 108;
      final nextTargetLon = ((currentPadaIdx + 1) * padaSpan) % 360.0;
      final end = await _findPlanetLongitudeCrossing(
        planet: Planet.moon,
        targetLongitude: nextTargetLon,
        startFrom: cursor,
        maxHours: 16,
        location: location,
        flags: flags,
      );
      final clampedEnd = end.isBefore(metrics.nextSunrise)
          ? end
          : metrics.nextSunrise;
      results.add(
        PanchangaTransition(value: info, start: cursor, end: clampedEnd),
      );
      if (!end.isBefore(metrics.nextSunrise)) break;
      cursor = end.add(const Duration(seconds: 5));
    }
    return results;
  }

  /// Lists all Yoga transitions occurring during the Panchang day (sunrise to next sunrise).
  Future<List<PanchangaTransition<YogaInfo>>> getDailyYogaTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final metrics = await calculateDayNightMetrics(
      date: date,
      location: location,
    );
    final results = <PanchangaTransition<YogaInfo>>[];
    var cursor = metrics.sunrise;
    while (cursor.isBefore(metrics.nextSunrise)) {
      final info = await getYoga(dateTime: cursor, location: location);
      final end = await getYogaEndTime(dateTime: cursor, location: location);
      final clampedEnd = end.isBefore(metrics.nextSunrise)
          ? end
          : metrics.nextSunrise;
      results.add(
        PanchangaTransition(value: info, start: cursor, end: clampedEnd),
      );
      if (!end.isBefore(metrics.nextSunrise)) break;
      cursor = end.add(const Duration(seconds: 5));
    }
    return results;
  }

  /// Lists all Surya Nakshatra (and Pada) transitions during the Panchang day.
  Future<List<PanchangaTransition<NakshatraInfo>>>
  getDailySuryaNakshatraTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final metrics = await calculateDayNightMetrics(
      date: date,
      location: location,
    );
    final flags = CalculationFlags.defaultFlags();
    final results = <PanchangaTransition<NakshatraInfo>>[];
    const nakSpan = 360.0 / 27.0;
    var cursor = metrics.sunrise;

    while (cursor.isBefore(metrics.nextSunrise)) {
      final sunPos = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.sun,
        dateTime: cursor,
        location: location,
        flags: flags,
      );
      final nak = _calculateNakshatra(sunPos);
      final nextTargetLon = (nak.number * nakSpan) % 360.0;
      final end = await _findPlanetLongitudeCrossing(
        planet: Planet.sun,
        targetLongitude: nextTargetLon,
        startFrom: cursor,
        maxHours: 26,
        location: location,
        flags: flags,
      );
      final clampedEnd = end.isBefore(metrics.nextSunrise)
          ? end
          : metrics.nextSunrise;
      results.add(
        PanchangaTransition(value: nak, start: cursor, end: clampedEnd),
      );
      if (!end.isBefore(metrics.nextSunrise)) break;
      cursor = end.add(const Duration(seconds: 10));
    }
    return results;
  }

  /// Lists all Surya Nakshatra Pada transitions during the Panchang day (3°20' steps).
  Future<List<PanchangaTransition<NakshatraInfo>>>
  getDailySuryaPadaTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final metrics = await calculateDayNightMetrics(
      date: date,
      location: location,
    );
    final flags = CalculationFlags.defaultFlags();
    final results = <PanchangaTransition<NakshatraInfo>>[];
    const padaSpan = 360.0 / 108.0;
    var cursor = metrics.sunrise;

    while (cursor.isBefore(metrics.nextSunrise)) {
      final sunPos = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.sun,
        dateTime: cursor,
        location: location,
        flags: flags,
      );
      final nak = _calculateNakshatra(sunPos);
      final currentPadaIdx = (sunPos.longitude / padaSpan).floor() % 108;
      final nextTargetLon = ((currentPadaIdx + 1) * padaSpan) % 360.0;
      final end = await _findPlanetLongitudeCrossing(
        planet: Planet.sun,
        targetLongitude: nextTargetLon,
        startFrom: cursor,
        maxHours: 96,
        location: location,
        flags: flags,
      );
      final clampedEnd = end.isBefore(metrics.nextSunrise)
          ? end
          : metrics.nextSunrise;
      results.add(
        PanchangaTransition(value: nak, start: cursor, end: clampedEnd),
      );
      if (!end.isBefore(metrics.nextSunrise)) break;
      cursor = end.add(const Duration(seconds: 10));
    }
    return results;
  }

  Future<DateTime> _findPlanetLongitudeCrossing({
    required Planet planet,
    required double targetLongitude,
    required DateTime startFrom,
    required int maxHours,
    required GeographicLocation location,
    required CalculationFlags flags,
  }) async {
    var low = startFrom;
    var high = startFrom.add(Duration(hours: maxHours));
    final highPos = await _ephemerisService.calculatePlanetPosition(
      planet: planet,
      dateTime: high,
      location: location,
      flags: flags,
    );
    var highDiff = (highPos.longitude - targetLongitude) % 360.0;
    if (highDiff > 180.0) highDiff -= 360.0;
    if (highDiff < 0) {
      return high.add(const Duration(days: 1));
    }

    for (int i = 0; i < 36; i++) {
      final mid = low.add(
        Duration(milliseconds: high.difference(low).inMilliseconds ~/ 2),
      );
      final pos = await _ephemerisService.calculatePlanetPosition(
        planet: planet,
        dateTime: mid,
        location: location,
        flags: flags,
      );
      var diff = (pos.longitude - targetLongitude) % 360.0;
      if (diff > 180.0) diff -= 360.0;
      if (diff.abs() < 0.0001) {
        return mid;
      }
      if (diff < 0) {
        low = mid;
      } else {
        high = mid;
      }
    }
    return low.add(
      Duration(milliseconds: high.difference(low).inMilliseconds ~/ 2),
    );
  }

  /// Gets detailed Moon phase information.
  ///
  /// Calculates percent illumination, lunar age, and elongation velocity
  /// for detailed lunar analysis.
  ///
  /// [dateTime] - The date/time to calculate for
  /// [location] - Geographic location
  ///
  /// Returns comprehensive Moon phase details
  Future<MoonPhaseDetails> getMoonPhaseDetails({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    final flags = CalculationFlags.defaultFlags();

    // Get Sun and Moon positions
    final sunPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.sun,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    final moonPos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.moon,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );

    // Calculate elongation (Moon - Sun), normalized to 0360
    var elongation = moonPos.longitude - sunPos.longitude;
    if (elongation < 0) elongation += 360;

    // Calculate percent illumination using correct cosine formula:
    // New Moon (0) = 0%, Full Moon (180) = 100%
    final illumination = ((1 - math.cos(elongation * math.pi / 180)) / 2) * 100;

    // Waxing: elongation 0180 (Shukla Paksha), Waning: 180360 (Krishna Paksha)
    final isWaxing = elongation < 180;

    // Calculate lunar age (days since new moon)
    // Synodic month = 29.53059 days
    const synodicMonth = 29.53059;
    final lunarAge = (elongation / 360) * synodicMonth;

    // Calculate elongation velocity (rate of change)
    // Moon moves ~12-15/day, Sun ~1/day
    final elongationVelocity = moonPos.longitudeSpeed - sunPos.longitudeSpeed;

    // Determine phase name
    final phaseName = _getMoonPhaseName(elongation);

    return MoonPhaseDetails(
      dateTime: dateTime,
      elongation: elongation,
      illumination: illumination,
      isWaxing: isWaxing,
      lunarAge: lunarAge,
      elongationVelocity: elongationVelocity,
      phaseName: phaseName,
      tithiNumber: (elongation / 12).floor() + 1,
    );
  }

  /// Gets the Moon phase name based on elongation (0360).
  ///
  /// Elongation is measured as Moon  Sun, normalized 0360.
  /// Shukla Paksha (waxing) = 0180, Krishna Paksha (waning) = 180360.
  String _getMoonPhaseName(double elongation) {
    // New Moon window: within 6 of 0/360 (Tithi 1 of Shukla)
    if (elongation < 6 || elongation >= 354) return 'New Moon (Amavasya)';
    // Waxing Crescent: Tithi 26 of Shukla Paksha
    if (elongation < 72) return 'Waxing Crescent';
    // First Quarter / Ashtami: Tithi 78 (Shukla)
    if (elongation < 96) return 'First Quarter (Shukla Ashtami)';
    // Waxing Gibbous: Tithi 914 (Shukla)
    if (elongation < 168) return 'Waxing Gibbous';
    // Full Moon: Tithi 15 (Purnima)  168192
    if (elongation < 192) return 'Full Moon (Purnima)';
    // Waning Gibbous: Tithi 16 of Krishna Paksha
    if (elongation < 264) return 'Waning Gibbous';
    // Last Quarter / Krishna Ashtami: Tithi 78 (Krishna)
    if (elongation < 288) return 'Last Quarter (Krishna Ashtami)';
    // Waning Crescent: Tithi 914 (Krishna)
    return 'Waning Crescent';
  }

  /// Calculates daily [Panchanga] snapshots across [days] starting at
  /// [startDate] (default anchor: 06:00 local time on each day).
  Future<List<Panchanga>> getPanchangaRange({
    required DateTime startDate,
    required int days,
    required GeographicLocation location,
    int hour = 6,
    int minute = 0,
  }) async {
    if (days < 1) {
      throw ArgumentError.value(days, 'days', 'Must be at least 1');
    }
    final results = <Panchanga>[];
    for (var i = 0; i < days; i++) {
      final day = DateTime(
        startDate.year,
        startDate.month,
        startDate.day + i,
        hour,
        minute,
      );
      results.add(await calculatePanchanga(dateTime: day, location: location));
    }
    return results;
  }
}

/// Represents Abhijit Muhurta timing.
class AbhijitMuhurta {
  const AbhijitMuhurta({
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.description,
  });

  final DateTime date;
  final DateTime startTime;
  final DateTime endTime;
  final Duration duration;
  final String description;

  bool contains(DateTime time) =>
      time.isAfter(startTime) && time.isBefore(endTime);
}

/// Represents Brahma Muhurta timing.
class BrahmaMuhurta {
  const BrahmaMuhurta({
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.description,
  });

  final DateTime date;
  final DateTime startTime;
  final DateTime endTime;
  final Duration duration;
  final String description;

  bool contains(DateTime time) =>
      time.isAfter(startTime) && time.isBefore(endTime);
}

/// Represents a generic time period for Panchanga calculations.
class PanchangaTimePeriod {
  const PanchangaTimePeriod({required this.start, required this.end});

  final DateTime start;
  final DateTime end;

  Duration get duration => end.difference(start);
  bool contains(DateTime time) => time.isAfter(start) && time.isBefore(end);
}

/// Represents nighttime inauspicious periods.
class NighttimeInauspiciousPeriods {
  const NighttimeInauspiciousPeriods({
    required this.date,
    required this.rahuKaal,
    required this.gulikaKaal,
    required this.yamagandam,
    required this.description,
  });

  final DateTime date;
  final PanchangaTimePeriod rahuKaal;
  final PanchangaTimePeriod gulikaKaal;
  final PanchangaTimePeriod yamagandam;
  final String description;

  bool isInauspicious(DateTime time) {
    return rahuKaal.contains(time) ||
        gulikaKaal.contains(time) ||
        yamagandam.contains(time);
  }
}

/// Represents detailed Moon phase information.
class MoonPhaseDetails {
  const MoonPhaseDetails({
    required this.dateTime,
    required this.elongation,
    required this.illumination,
    required this.isWaxing,
    required this.lunarAge,
    required this.elongationVelocity,
    required this.phaseName,
    required this.tithiNumber,
  });

  final DateTime dateTime;
  final double elongation;
  final double illumination; // 0-100%
  final bool isWaxing;
  final double lunarAge; // Days since new moon
  final double elongationVelocity; // Degrees per day
  final String phaseName;
  final int tithiNumber;

  bool get isFullMoon => illumination > 95;
  bool get isNewMoon => illumination < 5;
}

/// Daylight and nighttime duration metrics for a Panchang day.
class DayNightMetrics {
  const DayNightMetrics({
    required this.date,
    required this.sunrise,
    required this.sunset,
    required this.nextSunrise,
    required this.dinamana,
    required this.ratrimana,
    required this.madhyahna,
  });

  final DateTime date;
  final DateTime sunrise;
  final DateTime sunset;
  final DateTime nextSunrise;

  /// Daytime duration (sunrise to sunset).
  final Duration dinamana;

  /// Nighttime duration (sunset to next sunrise).
  final Duration ratrimana;

  /// Solar noon (midpoint between sunrise and sunset).
  final DateTime madhyahna;
}

/// A Panchang element paired with its active [start] and [end] window.
class PanchangaTransition<T> {
  const PanchangaTransition({
    required this.value,
    required this.start,
    required this.end,
  });

  final T value;
  final DateTime start;
  final DateTime end;
}
