import 'package:jyotish/src/astronomy/ephemeris_service.dart';
import 'package:jyotish/src/models/calculation_flags.dart';
import 'package:jyotish/src/models/geographic_location.dart';
import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';

/// Represents a major mundane astrology event (Solar Ingress, Lunar New Year,
/// or Ardra Pravesha).
class MundaneEvent {
  const MundaneEvent({
    required this.name,
    required this.category,
    required this.dateTime,
    required this.sunLongitude,
    required this.sunRashi,
    required this.detail,
  });

  final String name;
  final String category;
  final DateTime dateTime;
  final double sunLongitude;
  final Rashi sunRashi;
  final String detail;
}

/// Computes major mundane astrology ingress dates for a given year using
/// high-speed targeted Sun/Moon ephemeris root finding:
/// - All 12 Solar Ingresses (Sankrantis)
/// - Ardra Pravesha (Sun entering 66°40')
/// - Chaitra Shukla Pratipada (Lunar New Year)
class MundaneService {
  const MundaneService(this._ephemeris);

  final EphemerisService _ephemeris;

  static const List<String> _sankrantiNames = [
    'Mesha Sankranti (Solar New Year)',
    'Vrishabha Sankranti',
    'Mithuna Sankranti',
    'Karka Sankranti (Dakshinayana)',
    'Simha Sankranti',
    'Kanya Sankranti',
    'Tula Sankranti',
    'Vrishchika Sankranti',
    'Dhanu Sankranti',
    'Makara Sankranti (Uttarayana)',
    'Kumbha Sankranti',
    'Meena Sankranti',
  ];

  static double _angleDiff(double a, double b) {
    var d = (a - b) % 360.0;
    if (d > 180) d -= 360;
    if (d < -180) d += 360;
    return d;
  }

  /// Finds the UTC instant near [approxDate] when the sidereal Sun crosses
  /// [targetLongitude].
  Future<DateTime> findSunLongitudeCrossing({
    required double targetLongitude,
    required DateTime approxDate,
    required GeographicLocation location,
    CalculationFlags? flags,
  }) async {
    final effectiveFlags = flags ?? CalculationFlags.defaultFlags();
    var lo = approxDate.subtract(const Duration(days: 6));
    var hi = approxDate.add(const Duration(days: 6));

    for (var i = 0; i < 18; i++) {
      final mid = lo.add(
        Duration(milliseconds: hi.difference(lo).inMilliseconds ~/ 2),
      );
      final sun = await _ephemeris.calculatePlanetPosition(
        planet: Planet.sun,
        dateTime: mid,
        location: location,
        flags: effectiveFlags,
      );
      if (_angleDiff(sun.longitude, targetLongitude) < 0) {
        lo = mid;
      } else {
        hi = mid;
      }
    }
    return lo.add(Duration(milliseconds: hi.difference(lo).inMilliseconds ~/ 2));
  }

  /// Calculates all 12 Sankrantis, Ardra Pravesha, and Chaitra Shukla
  /// Pratipada for [year].
  Future<List<MundaneEvent>> calculateYearEvents(
    int year, {
    GeographicLocation? location,
    CalculationFlags? flags,
  }) async {
    final loc =
        location ??
        const GeographicLocation(
          latitude: 28.6139,
          longitude: 77.2090,
          altitude: 0,
          timezone: 'Asia/Kolkata',
        );
    final effectiveFlags = flags ?? CalculationFlags.defaultFlags();
    final events = <MundaneEvent>[];

    for (var signIdx = 0; signIdx < 12; signIdx++) {
      final targetLon = signIdx * 30.0;
      final approxMonth = ((signIdx + 3) % 12) + 1;
      final ingress = await findSunLongitudeCrossing(
        targetLongitude: targetLon,
        approxDate: DateTime.utc(year, approxMonth, 14),
        location: loc,
        flags: effectiveFlags,
      );
      final rashi = Rashi.values[signIdx];
      events.add(
        MundaneEvent(
          name: _sankrantiNames[signIdx],
          category: 'Solar Ingress',
          dateTime: ingress.toUtc(),
          sunLongitude: targetLon,
          sunRashi: rashi,
          detail: 'Sun enters ${rashi.name} (${targetLon.toInt()}°)',
        ),
      );
    }

    final ardra = await findSunLongitudeCrossing(
      targetLongitude: 66.6667,
      approxDate: DateTime.utc(year, 6, 22),
      location: loc,
      flags: effectiveFlags,
    );
    events.add(
      MundaneEvent(
        name: 'Ardra Pravesha',
        category: 'Monsoon & Weather',
        dateTime: ardra.toUtc(),
        sunLongitude: 66.6667,
        sunRashi: Rashi.gemini,
        detail: 'Sun enters Ardra Nakshatra (66°40′) — rainfall & climate chart',
      ),
    );

    final lunarNewYear = await _findLunarNewYear(
      year: year,
      location: loc,
      flags: effectiveFlags,
    );
    if (lunarNewYear != null) {
      events.add(
        MundaneEvent(
          name: 'Chaitra Shukla Pratipada',
          category: 'Lunar New Year',
          dateTime: lunarNewYear.toUtc(),
          sunLongitude: 330.0,
          sunRashi: Rashi.pisces,
          detail: 'Sun–Moon conjunction in Meena (Pisces) marking new Samvatsara',
        ),
      );
    }

    events.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return events;
  }

  Future<DateTime?> _findLunarNewYear({
    required int year,
    required GeographicLocation location,
    required CalculationFlags flags,
  }) async {
    var cursor = DateTime.utc(year, 3, 10);
    DateTime? prev;
    double? prevDiff;

    for (var i = 0; i < 40; i++) {
      final sun = await _ephemeris.calculatePlanetPosition(
        planet: Planet.sun,
        dateTime: cursor,
        location: location,
        flags: flags,
      );
      final moon = await _ephemeris.calculatePlanetPosition(
        planet: Planet.moon,
        dateTime: cursor,
        location: location,
        flags: flags,
      );
      final diff = _angleDiff(moon.longitude, sun.longitude);

      if (prev != null && prevDiff != null && prevDiff < 0 && diff >= 0) {
        var lo = prev;
        var hi = cursor;
        for (var j = 0; j < 14; j++) {
          final mid = lo.add(
            Duration(milliseconds: hi.difference(lo).inMilliseconds ~/ 2),
          );
          final s = await _ephemeris.calculatePlanetPosition(
            planet: Planet.sun,
            dateTime: mid,
            location: location,
            flags: flags,
          );
          final m = await _ephemeris.calculatePlanetPosition(
            planet: Planet.moon,
            dateTime: mid,
            location: location,
            flags: flags,
          );
          if (_angleDiff(m.longitude, s.longitude) < 0) {
            lo = mid;
          } else {
            hi = mid;
          }
        }
        return lo;
      }
      prev = cursor;
      prevDiff = diff;
      cursor = cursor.add(const Duration(days: 1));
    }
    return null;
  }
}
