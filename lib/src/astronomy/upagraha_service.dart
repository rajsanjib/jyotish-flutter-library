import 'package:jyotish/src/astronomy/astrology_time_service.dart';
import 'package:jyotish/src/astronomy/ephemeris_service.dart';
import 'package:jyotish/src/models/calculation_flags.dart';
import 'package:jyotish/src/models/geographic_location.dart';
import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/models/upagrahas.dart';
import 'package:jyotish/src/models/vedic_chart.dart';
import 'package:jyotish/src/panchanga/nakshatra.dart';

/// Service for calculating Upagrahas (Aprakasha & time-based sub-planets) and
/// classical Special Points (Bhrigu Bindu, Yogi/Avayogi/Sahayogi, Beeja/Kshetra Sphuta).
class UpagrahaService {
  UpagrahaService(this._ephemerisService);

  final EphemerisService _ephemerisService;

  static const double _yogiOffset = 93.33333333333333; // 93° 20'
  static const double _avayogiOffset = 186.66666666666666; // 186° 40'
  static const double _dhoomaOffset = 133.33333333333334; // 133° 20'

  // Vimshottari Nakshatra lords (repeats every 9 nakshatras)
  static const List<Planet> _vimshottariLords = [
    Planet.ketu,
    Planet.venus,
    Planet.sun,
    Planet.moon,
    Planet.mars,
    Planet.meanNode, // Rahu
    Planet.jupiter,
    Planet.saturn,
    Planet.mercury,
  ];

  // 1-indexed 1/8th daytime segment indices by weekday (0=Sun..6=Sat)
  static const Map<UpagrahaType, List<int>> _daySegments = {
    UpagrahaType.kaala: [1, 7, 6, 5, 4, 3, 2],
    UpagrahaType.mrityu: [3, 2, 1, 7, 6, 5, 4],
    UpagrahaType.arthaPrahara: [4, 3, 2, 1, 7, 6, 5],
    UpagrahaType.yamaghantaka: [5, 4, 3, 2, 1, 7, 6],
    UpagrahaType.gulika: [7, 6, 5, 4, 3, 2, 1],
  };

  // 1-indexed 1/8th nighttime segment indices by weekday (0=Sun..6=Sat)
  static const Map<UpagrahaType, List<int>> _nightSegments = {
    UpagrahaType.kaala: [5, 4, 3, 2, 1, 7, 6],
    UpagrahaType.mrityu: [7, 6, 5, 4, 3, 2, 1],
    UpagrahaType.arthaPrahara: [1, 7, 6, 5, 4, 3, 2],
    UpagrahaType.yamaghantaka: [2, 1, 7, 6, 5, 4, 3],
    UpagrahaType.gulika: [3, 2, 1, 7, 6, 5, 4],
  };

  // BPHS Ch. 3 Mandi rise Ghatis (out of 30) after sunrise / sunset (0=Sun..6=Sat)
  static const List<double> _mandiDayGhatis = [26, 22, 18, 14, 10, 6, 2];
  static const List<double> _mandiNightGhatis = [10, 6, 2, 26, 22, 18, 14];

  /// Calculates all 11 Upagrahas and Special Points for [chart].
  Future<UpagrahaResult> calculateUpagrahas(VedicChart chart) async {
    final sunLon = chart.getPlanet(Planet.sun)!.longitude;
    final moonLon = chart.getPlanet(Planet.moon)!.longitude;
    final marsLon = chart.getPlanet(Planet.mars)!.longitude;
    final jupLon = chart.getPlanet(Planet.jupiter)!.longitude;
    final venLon = chart.getPlanet(Planet.venus)!.longitude;
    final rahuLon = chart.rahu.longitude;

    // 1. 5 Aprakasha (Solar) Grahas
    final dhooma = _norm(sunLon + _dhoomaOffset);
    final vyatipata = _norm(360.0 - dhooma);
    final parivesha = _norm(vyatipata + 180.0);
    final indrachapa = _norm(360.0 - parivesha);
    final upaketu = _norm(sunLon - 30.0);

    final upagrahas = <UpagrahaType, UpagrahaInfo>{
      UpagrahaType.dhooma: _buildInfo(UpagrahaType.dhooma, dhooma, chart),
      UpagrahaType.vyatipata: _buildInfo(
        UpagrahaType.vyatipata,
        vyatipata,
        chart,
      ),
      UpagrahaType.parivesha: _buildInfo(
        UpagrahaType.parivesha,
        parivesha,
        chart,
      ),
      UpagrahaType.indrachapa: _buildInfo(
        UpagrahaType.indrachapa,
        indrachapa,
        chart,
      ),
      UpagrahaType.upaketu: _buildInfo(UpagrahaType.upaketu, upaketu, chart),
    };

    // 2. 6 Time-based Upagrahas
    final location = GeographicLocation(
      latitude: chart.latitude,
      longitude: chart.longitudeCoord,
      altitude: chart.altitude,
      timezone: chart.timezone ?? 'UTC',
    );
    final (sunrise, sunset) = await _ephemerisService.getSunriseSunset(
      date: chart.dateTime,
      location: location,
      hinduRising: true,
    );

    if (sunrise != null && sunset != null) {
      final birthUtc = AstrologyTimeService.localToUtc(
        chart.dateTime,
        chart.timezone ?? 'UTC',
      );
      final isDay = !birthUtc.isBefore(sunrise) && birthUtc.isBefore(sunset);

      late final DateTime baseTime;
      late final int segmentDurationMs;
      late final int vedicWeekday;

      if (isDay) {
        baseTime = sunrise;
        segmentDurationMs = sunset.difference(sunrise).inMilliseconds;
        vedicWeekday = chart.dateTime.weekday % 7;
      } else if (birthUtc.isBefore(sunrise)) {
        // Pre-sunrise belongs to previous Vedic day's night
        final prevDate = chart.dateTime.subtract(const Duration(days: 1));
        final (_, prevSunset) = await _ephemerisService.getSunriseSunset(
          date: prevDate,
          location: location,
          hinduRising: true,
        );
        baseTime = prevSunset ?? sunrise.subtract(const Duration(hours: 12));
        segmentDurationMs = sunrise.difference(baseTime).inMilliseconds;
        vedicWeekday = prevDate.weekday % 7;
      } else {
        // Post-sunset belongs to current Vedic day's night
        final nextDate = chart.dateTime.add(const Duration(days: 1));
        final (nextSunrise, _) = await _ephemerisService.getSunriseSunset(
          date: nextDate,
          location: location,
          hinduRising: true,
        );
        final endNight = nextSunrise ?? sunset.add(const Duration(hours: 12));
        baseTime = sunset;
        segmentDurationMs = endNight.difference(sunset).inMilliseconds;
        vedicWeekday = chart.dateTime.weekday % 7;
      }

      // Compute ascendant at each 1/8th segment start for Kaala, Mrityu,
      // Artha Prahara, Yamaghantaka, and Gulika.
      final partMs = segmentDurationMs / 8.0;
      for (final type in _daySegments.keys) {
        final segIdx = isDay
            ? _daySegments[type]![vedicWeekday]
            : _nightSegments[type]![vedicWeekday];
        final instant = baseTime.add(
          Duration(milliseconds: ((segIdx - 1) * partMs).round()),
        );
        final lon = await _ascendantAtUtc(instant, location, chart.flags);
        upagrahas[type] = _buildInfo(type, lon, chart);
      }

      // Mandi (distinct from Gulika: BPHS 30-ghati rule)
      final mandiGhati = isDay
          ? _mandiDayGhatis[vedicWeekday]
          : _mandiNightGhatis[vedicWeekday];
      final mandiInstant = baseTime.add(
        Duration(
          milliseconds: (segmentDurationMs * (mandiGhati / 30.0)).round(),
        ),
      );
      final mandiLon = await _ascendantAtUtc(
        mandiInstant,
        location,
        chart.flags,
      );
      upagrahas[UpagrahaType.mandi] = _buildInfo(
        UpagrahaType.mandi,
        mandiLon,
        chart,
      );
    } else {
      // Polar fallback
      for (final type in [..._daySegments.keys, UpagrahaType.mandi]) {
        upagrahas[type] = _buildInfo(type, chart.ascendant, chart);
      }
    }

    // 3. Special Points
    final moonAdd = moonLon > rahuLon ? 0.0 : 360.0;
    final bhriguBindu = _norm((moonLon + moonAdd + rahuLon) / 2.0);
    final yogiSphuta = _norm(sunLon + moonLon + _yogiOffset);
    final avayogiSphuta = _norm(yogiSphuta + _avayogiOffset);
    final yogiPlanet = _nakshatraLord(yogiSphuta);
    final avayogiPlanet = _nakshatraLord(avayogiSphuta);
    final sahayogiPlanet = _signLord(Rashi.fromLongitude(yogiSphuta));
    final beejaSphuta = _norm(sunLon + jupLon + venLon);
    final kshetraSphuta = _norm(moonLon + jupLon + marsLon);

    return UpagrahaResult(
      upagrahas: upagrahas,
      specialPoints: SpecialPoints(
        bhriguBindu: bhriguBindu,
        yogiSphuta: yogiSphuta,
        yogiPlanet: yogiPlanet,
        avayogiSphuta: avayogiSphuta,
        avayogiPlanet: avayogiPlanet,
        sahayogiPlanet: sahayogiPlanet,
        beejaSphuta: beejaSphuta,
        kshetraSphuta: kshetraSphuta,
      ),
    );
  }

  Future<double> _ascendantAtUtc(
    DateTime utcTime,
    GeographicLocation location,
    CalculationFlags flags,
  ) async {
    final houses = await _ephemerisService.calculateHouses(
      dateTime: utcTime,
      location: location,
      houseSystem: 'W',
    );
    final ayanamsa = await _ephemerisService.getAyanamsa(
      dateTime: utcTime,
      mode: flags.siderealMode,
    );
    final tropicalAsc = houses['ascmc']![0];
    return _norm(tropicalAsc - ayanamsa);
  }

  UpagrahaInfo _buildInfo(
    UpagrahaType type,
    double longitude,
    VedicChart chart,
  ) {
    final normLon = _norm(longitude);
    const nakWidth = 360.0 / 27.0;
    final nakIdx = (normLon / nakWidth).floor() % 27;
    final pada = ((normLon % nakWidth) / (nakWidth / 4.0)).floor() + 1;
    return UpagrahaInfo(
      type: type,
      longitude: normLon,
      rashi: Rashi.fromLongitude(normLon),
      house: chart.houses.getHouseForLongitude(normLon),
      nakshatra: NakshatraInfo.nakshatraNames[nakIdx],
      pada: pada.clamp(1, 4),
    );
  }

  Planet _nakshatraLord(double longitude) {
    final nakIdx = (_norm(longitude) / (360.0 / 27.0)).floor() % 27;
    return _vimshottariLords[nakIdx % 9];
  }

  Planet _signLord(Rashi rashi) => switch (rashi) {
    Rashi.aries || Rashi.scorpio => Planet.mars,
    Rashi.taurus || Rashi.libra => Planet.venus,
    Rashi.gemini || Rashi.virgo => Planet.mercury,
    Rashi.cancer => Planet.moon,
    Rashi.leo => Planet.sun,
    Rashi.sagittarius || Rashi.pisces => Planet.jupiter,
    Rashi.capricorn || Rashi.aquarius => Planet.saturn,
  };

  double _norm(double deg) => (deg % 360.0 + 360.0) % 360.0;
}
