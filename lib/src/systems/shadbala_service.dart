import 'dart:math' as math;

import 'package:jyotish/src/models/calculation_flags.dart';
import 'package:jyotish/src/models/divisional_chart_type.dart';
import 'package:jyotish/src/models/geographic_location.dart';
import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/vedic_chart.dart';
import 'package:jyotish/src/analysis/divisional_chart_service.dart';
import 'package:jyotish/src/analysis/graha_yuddha_service.dart';
import 'package:jyotish/src/astronomy/astrology_time_service.dart';
import 'package:jyotish/src/astronomy/ephemeris_service.dart';

/// The five friendship classes used by Saptavargaja Bala (BPHS Ch. 27).
///
/// Declared at library scope because Dart does not permit nested enums inside a
/// class. Collapsing the two "great" tiers reproduces the library's existing
/// three-tier Naisargika friendship table exactly, which is how this table was
/// cross-checked.
enum _SaptavargajaClass { greatFriend, friend, neutral, enemy, greatEnemy }

/// Service for calculating Shadbala (Six-fold Strength) of planets.
///
/// Shadbala consists of six types of strength:
/// 1. Sthana Bala (Positional Strength)
/// 2. Dig Bala (Directional Strength)
/// 3. Kala Bala (Temporal Strength)
/// 4. Chesta Bala (Motional Strength)
/// 5. Naisargika Bala (Natural Strength)
/// 6. Drik Bala (Aspectual Strength)
class ShadbalaService {
  ShadbalaService(this._ephemerisService);
  final EphemerisService _ephemerisService;

  GeographicLocation _chartLocation(VedicChart chart) => GeographicLocation(
    latitude: chart.latitude,
    longitude: chart.longitudeCoord,
    altitude: chart.altitude,
    timezone: chart.timezone,
  );

  DateTime _chartLocalDate(VedicChart chart) {
    if (chart.timezone != null && chart.dateTime.isUtc) {
      return AstrologyTimeService.utcToLocal(chart.dateTime, chart.timezone!);
    }
    return chart.dateTime;
  }

  final DivisionalChartService _divisionalChartService =
      DivisionalChartService();

  /// Calculates complete Shadbala for all planets in a chart.
  Future<Map<Planet, ShadbalaResult>> calculateShadbala(
    VedicChart chart,
  ) async {
    final results = <Planet, ShadbalaResult>{};

    for (final planet in chart.planets.keys) {
      results[planet] = await _calculatePlanetShadbala(
        planet: planet,
        planetInfo: chart.planets[planet]!,
        chart: chart,
      );
    }

    return results;
  }

  /// Calculates Shadbala for a single planet.
  Future<ShadbalaResult> _calculatePlanetShadbala({
    required Planet planet,
    required VedicPlanetInfo planetInfo,
    required VedicChart chart,
  }) async {
    // 1. Sthana Bala (Positional Strength)
    final sthanaBala = _calculateSthanaBala(planet, planetInfo, chart);

    // 2. Dig Bala (Directional Strength)
    final digBala = _calculateDigBala(planet, planetInfo, chart);

    // 3. Kala Bala (Temporal Strength)
    final kalaBala = await _calculateKalaBala(planet, planetInfo, chart);

    // 4. Chesta Bala (Motional Strength - per BPHS: Sun = Ayana Bala, Moon = 0 to avoid double counting Paksha Bala in Kala Bala)
    final double chestaBala;
    if (planet == Planet.sun) {
      chestaBala = await _calculateAyanaBala(
        planet,
        planetInfo.position.longitude,
        planetInfo.position.declination,
        chart.dateTime,
      );
    } else if (planet == Planet.moon) {
      chestaBala = 0.0;
    } else {
      chestaBala = _calculateChestaBala(planet, planetInfo);
    }

    // 5. Naisargika Bala (Natural Strength)
    final naisargikaBala = _calculateNaisargikaBala(planet);

    // 6. Drik Bala (Aspectual Strength)
    final drikBala = _calculateDrikBala(planet, planetInfo, chart);

    // Calculate total Shadbala
    final totalBala =
        (sthanaBala +
                digBala +
                kalaBala +
                chestaBala +
                naisargikaBala +
                drikBala)
            .clamp(0.0, double.infinity);

    // Determine strength category
    final strengthCategory = _getStrengthCategory(totalBala, planet);

    // 7. Uchcha Bala (Exaltation Strength - needed for Phala calculation)
    final uchchaBala = _calculateUchchaBala(
      planet,
      planetInfo.position.longitude,
    );

    // 8. Ishta & Kashta Phala (BPHS exact formula uses square root)
    final ishtaPhala = math.sqrt(uchchaBala * chestaBala);
    final kashtaPhala = math.sqrt((60.0 - uchchaBala) * (60.0 - chestaBala));
    final netPhala = ishtaPhala - kashtaPhala;

    return ShadbalaResult(
      planet: planet,
      sthanaBala: sthanaBala,
      digBala: digBala,
      kalaBala: kalaBala,
      chestaBala: chestaBala,
      naisargikaBala: naisargikaBala,
      drikBala: drikBala,
      totalBala: totalBala,
      ishtaPhala: ishtaPhala,
      kashtaPhala: kashtaPhala,
      netPhala: netPhala,
      strengthCategory: strengthCategory,
    );
  }

  /// Calculates Uchcha Bala for external use.
  double getUchchaBalaOnly(Planet planet, double longitude) =>
      _calculateUchchaBala(planet, longitude);

  /// Calculates Vimshopaka Bala (Strength in 20/16/10/7 vargas).
  ///
  /// This is a skeleton implementation for Phase 3.
  double calculateVimshopakaBala(Planet planet, VedicChart chart) {
    // Vimshopaka Bala (20-point strength)
    // Using Shad Varga (6 charts) scheme as standard base:
    // Rashi (6), Hora (2), Drekkana (4), Navamsa (5), Dwadasamsa (2), Trimsamsa (1)
    // Total Weights = 20.

    // Check if Nodes (often excluded or treated differently, but usually calculated)
    if (Planet.lunarNodes.contains(planet)) {
      return 0.0; // Or standard default mid-range
    }

    double totalWeightedScore = 0.0;
    // The weights themselves sum to 20.
    // If a planet is Exalted (20 points) in ALL vargas, it gets:
    // (6*20 + 2*20 + ... ) / 20 = 20.
    // So we sum (Weight * Points) / 20.

    final vargas = _getShadvargaCharts();

    for (final vargaType in vargas) {
      final weight = _getVimshopakaWeight(vargaType);

      // Calculate/Get the D-Chart
      final divChart = _divisionalChartService.calculateDivisionalChart(
        chart,
        vargaType,
      );
      final planetInfo = divChart.getPlanet(planet);

      if (planetInfo != null) {
        final points = _getVimshopakaPoints(planetInfo.dignity);
        totalWeightedScore += (weight * points);
      }
    }

    return totalWeightedScore / 20.0;
  }

  List<DivisionalChartType> _getShadvargaCharts() {
    return [
      DivisionalChartType.d1, // Rashi
      DivisionalChartType.d2, // Hora
      DivisionalChartType.d3, // Drekkana
      DivisionalChartType.d9, // Navamsa
      DivisionalChartType.d12, // Dwadasamsa
      DivisionalChartType.d30, // Trimsamsa
    ];
  }

  double _getVimshopakaWeight(DivisionalChartType type) {
    return switch (type) {
      DivisionalChartType.d1 => 6.0,
      DivisionalChartType.d2 => 2.0,
      DivisionalChartType.d3 => 4.0,
      DivisionalChartType.d9 => 5.0,
      DivisionalChartType.d12 => 2.0,
      DivisionalChartType.d30 => 1.0,
      _ => 0.0,
    };
  }

  double _getVimshopakaPoints(PlanetaryDignity dignity) {
    return switch (dignity) {
      PlanetaryDignity.exalted => 20.0,
      PlanetaryDignity.moolaTrikona => 18.0,
      PlanetaryDignity.ownSign => 15.0,
      PlanetaryDignity.greatFriend => 10.0,
      PlanetaryDignity.friendSign => 7.0,
      PlanetaryDignity.neutralSign => 5.0,
      PlanetaryDignity.enemySign => 4.0,
      PlanetaryDignity.greatEnemy => 2.0,
      PlanetaryDignity.debilitated => 0.0,
    };
  }

  double _calculateSthanaBala(
    Planet planet,
    VedicPlanetInfo planetInfo,
    VedicChart chart,
  ) {
    var strength = 0.0;

    // 1. Precise Uchcha Bala (Exaltation Strength)
    strength += _calculateUchchaBala(planet, planetInfo.position.longitude);

    // 2. Saptavargaja Bala (Seven-fold divisional dignity)
    strength += _calculateSaptavargajaBala(planet, chart);

    // 3. Ojayugmarasyamsa Bala (Odd/Even sign and Navamsa)
    strength += _calculateOjayugmarasyamsaBala(
      planet,
      planetInfo.position.longitude,
      chart,
    );

    // 4. Drekkana Bala
    strength += _calculateDrekkanaBala(planet, planetInfo.position.longitude);

    // 5. Kendra Bala (House placement)
    strength += _calculateKendraBala(planetInfo.house);

    return strength;
  }

  /// Calculates precise Uchcha Bala (Exaltation Strength).
  double _calculateUchchaBala(Planet planet, double longitude) {
    final deepExaltation = _deepExaltationPoints[planet];
    if (deepExaltation == null) return 0.0;

    final deepDebilitation = (deepExaltation + 180) % 360;
    final elongation = (longitude - deepDebilitation + 360) % 360;
    return (elongation > 180 ? (360 - elongation) : elongation) / 180.0 * 60.0;
  }

  /// Calculates Saptavargaja Bala (Strength in 7 divisional charts).
  ///
  /// BPHS Ch. 27 v.2-4 scores the planet against the *lord of the sign it
  /// occupies in each varga* — not against exaltation, which plays no part in
  /// this bala. The seven classes and their values are:
  /// Moolatrikona 45, own sign 30, great friend 20, friend 15, neutral 10,
  /// enemy 4, great enemy 2 Virupas. The theoretical maximum is therefore
  /// 7 x 45 = 315 Virupas, not 420.
  double _calculateSaptavargajaBala(Planet planet, VedicChart rashiChart) {
    if (Planet.lunarNodes.contains(planet)) return 0.0;

    const charts = [
      DivisionalChartType.d1,
      DivisionalChartType.d2,
      DivisionalChartType.d3,
      DivisionalChartType.d7,
      DivisionalChartType.d9,
      DivisionalChartType.d12,
      DivisionalChartType.d30,
    ];

    var totalStrength = 0.0;
    for (final type in charts) {
      final vargaChart = _divisionalChartService.calculateDivisionalChart(
        rashiChart,
        type,
      );
      final info = vargaChart.getPlanet(planet);
      if (info == null) continue;

      totalStrength += _getSaptavargajaScore(planet, info.longitude);
    }

    return totalStrength;
  }

  /// Scores [planet] against the lord of the sign at [longitude] using the
  /// BPHS Saptavargaja classes.
  double _getSaptavargajaScore(Planet planet, double longitude) {
    final signLord = _getSignLordForLongitude(longitude);

    if (planet == signLord) {
      // Own sign, but a Moolatrikona placement scores higher than an ordinary
      // own-sign placement.
      return _isInMoolaTrikonaRange(planet, longitude) ? 45.0 : 30.0;
    }

    final friendship = _naturalFriendship(planet, signLord);
    return switch (friendship) {
      _SaptavargajaClass.greatFriend => 20.0,
      _SaptavargajaClass.friend => 15.0,
      _SaptavargajaClass.neutral => 10.0,
      _SaptavargajaClass.enemy => 4.0,
      _SaptavargajaClass.greatEnemy => 2.0,
    };
  }

  /// Returns the sign (Rashi) lord for a zodiac longitude.
  Planet _getSignLordForLongitude(double longitude) {
    final index = ((longitude % 360.0) / 30.0).floor() % 12;
    const lords = [
      Planet.mars, // Aries
      Planet.venus, // Taurus
      Planet.mercury, // Gemini
      Planet.moon, // Cancer
      Planet.sun, // Leo
      Planet.mercury, // Virgo
      Planet.venus, // Libra
      Planet.mars, // Scorpio
      Planet.jupiter, // Sagittarius
      Planet.saturn, // Capricorn
      Planet.saturn, // Aquarius
      Planet.jupiter, // Pisces
    ];
    return lords[index];
  }

  /// Moolatrikona degree ranges per BPHS (sign index, from-degree, to-degree).
  /// Half-open [from, to). Mirrors the verified ranges in the Vedic chart
  /// service — note the Moon's Moolatrikona is Taurus 4-20, not Cancer, since
  /// Taurus 0-3 is the exaltation point.
  bool _isInMoolaTrikonaRange(Planet planet, double longitude) {
    const ranges = <Planet, (int, double, double)>{
      Planet.sun: (4, 0.0, 20.0), // Leo 0-20
      Planet.moon: (1, 4.0, 20.0), // Taurus 4-20
      Planet.mars: (0, 0.0, 12.0), // Aries 0-12
      Planet.mercury: (5, 16.0, 20.0), // Virgo 16-20
      Planet.jupiter: (8, 0.0, 10.0), // Sagittarius 0-10
      Planet.venus: (6, 0.0, 15.0), // Libra 0-15
      Planet.saturn: (10, 0.0, 20.0), // Aquarius 0-20
    };
    final range = ranges[planet];
    if (range == null) return false;
    final (signIndex, from, to) = range;
    final degreeInSign = ((longitude % 360.0) % 30.0);
    final currentSign = ((longitude % 360.0) / 30.0).floor() % 12;
    return currentSign == signIndex &&
        degreeInSign >= from &&
        degreeInSign < to;
  }

  /// Natural (Naisargika) friendship from [planet] towards [other].
  ///
  /// This is the five-tier Parashari table. Collapsing the two "great" tiers
  /// reproduces the library's existing three-tier Naisargika friendship table
  /// exactly, which is how this table was cross-checked.
  _SaptavargajaClass _naturalFriendship(Planet planet, Planet other) {
    if (planet == other) return _SaptavargajaClass.greatFriend;

    const table = <Planet, Map<Planet, _SaptavargajaClass>>{
      Planet.sun: {
        Planet.moon: _SaptavargajaClass.friend,
        Planet.mars: _SaptavargajaClass.friend,
        Planet.jupiter: _SaptavargajaClass.greatFriend,
        Planet.mercury: _SaptavargajaClass.neutral,
        Planet.venus: _SaptavargajaClass.enemy,
        Planet.saturn: _SaptavargajaClass.enemy,
      },
      Planet.moon: {
        Planet.sun: _SaptavargajaClass.greatFriend,
        Planet.mercury: _SaptavargajaClass.friend,
        Planet.mars: _SaptavargajaClass.neutral,
        Planet.jupiter: _SaptavargajaClass.neutral,
        Planet.venus: _SaptavargajaClass.neutral,
        Planet.saturn: _SaptavargajaClass.neutral,
      },
      Planet.mars: {
        Planet.sun: _SaptavargajaClass.friend,
        Planet.moon: _SaptavargajaClass.friend,
        Planet.jupiter: _SaptavargajaClass.greatFriend,
        Planet.mercury: _SaptavargajaClass.greatEnemy,
        Planet.venus: _SaptavargajaClass.neutral,
        Planet.saturn: _SaptavargajaClass.neutral,
      },
      Planet.mercury: {
        Planet.sun: _SaptavargajaClass.friend,
        Planet.venus: _SaptavargajaClass.friend,
        Planet.moon: _SaptavargajaClass.greatEnemy,
        Planet.mars: _SaptavargajaClass.neutral,
        Planet.jupiter: _SaptavargajaClass.neutral,
        Planet.saturn: _SaptavargajaClass.neutral,
      },
      Planet.jupiter: {
        Planet.sun: _SaptavargajaClass.greatFriend,
        Planet.moon: _SaptavargajaClass.friend,
        Planet.mars: _SaptavargajaClass.greatFriend,
        Planet.mercury: _SaptavargajaClass.greatEnemy,
        Planet.venus: _SaptavargajaClass.greatEnemy,
        Planet.saturn: _SaptavargajaClass.neutral,
      },
      Planet.venus: {
        Planet.mercury: _SaptavargajaClass.friend,
        Planet.saturn: _SaptavargajaClass.greatFriend,
        Planet.sun: _SaptavargajaClass.greatEnemy,
        Planet.moon: _SaptavargajaClass.greatEnemy,
        Planet.mars: _SaptavargajaClass.neutral,
        Planet.jupiter: _SaptavargajaClass.neutral,
      },
      Planet.saturn: {
        Planet.mercury: _SaptavargajaClass.friend,
        Planet.venus: _SaptavargajaClass.greatFriend,
        Planet.sun: _SaptavargajaClass.greatEnemy,
        Planet.moon: _SaptavargajaClass.greatEnemy,
        Planet.mars: _SaptavargajaClass.greatEnemy,
        Planet.jupiter: _SaptavargajaClass.neutral,
      },
    };

    // Nodes act like Saturn (Rahu) and Mars (Ketu) for friendship purposes.
    final resolved = switch (planet) {
      Planet.meanNode || Planet.trueNode => Planet.saturn,
      Planet.ketu => Planet.mars,
      _ => planet,
    };
    final resolvedOther = switch (other) {
      Planet.meanNode || Planet.trueNode => Planet.saturn,
      Planet.ketu => Planet.mars,
      _ => other,
    };
    if (resolved == resolvedOther) return _SaptavargajaClass.greatFriend;

    return table[resolved]?[resolvedOther] ?? _SaptavargajaClass.neutral;
  }

  double _calculateOjayugmarasyamsaBala(
    Planet planet,
    double rashiLong,
    VedicChart rashiChart,
  ) {
    final rashiSignIndex = (rashiLong / 30).floor() % 12;
    final rashiIsOdd = (rashiSignIndex + 1) % 2 != 0;

    final navamsaChart = _divisionalChartService.calculateDivisionalChart(
      rashiChart,
      DivisionalChartType.d9,
    );
    final navamsaInfo = navamsaChart.getPlanet(planet);
    if (navamsaInfo == null) return 0.0;

    final navamsaSignIndex = (navamsaInfo.longitude / 30).floor() % 12;
    final navamsaIsOdd = (navamsaSignIndex + 1) % 2 != 0;

    final isFemale = [Planet.moon, Planet.venus].contains(planet);
    final isMale = [Planet.sun, Planet.mars, Planet.jupiter].contains(planet);
    final isNeuter = [Planet.mercury, Planet.saturn].contains(planet);

    var strength = 0.0;
    if (isMale) {
      if (rashiIsOdd) strength += 15.0;
      if (navamsaIsOdd) strength += 15.0;
    } else if (isFemale) {
      if (!rashiIsOdd) strength += 15.0;
      if (!navamsaIsOdd) strength += 15.0;
    } else if (isNeuter) {
      if (rashiIsOdd) strength += 15.0;
      if (navamsaIsOdd) strength += 15.0;
    }

    return strength;
  }

  double _calculateDrekkanaBala(Planet planet, double longitude) {
    final degInSign = longitude % 30;
    final decanate = (degInSign / 10).floor(); // 0, 1, 2

    final isMale = [Planet.sun, Planet.mars, Planet.jupiter].contains(planet);
    final isFemale = [Planet.moon, Planet.venus].contains(planet);
    final isNeutral = [Planet.mercury, Planet.saturn].contains(planet);

    if (isMale && decanate == 0) return 15.0;
    if (isNeutral && decanate == 1) return 15.0;
    if (isFemale && decanate == 2) return 15.0;

    return 0.0;
  }

  double _calculateKendraBala(int house) {
    if (_kendraHouses.contains(house)) return 60.0;
    if ([2, 5, 8, 11].contains(house)) return 30.0;
    return 15.0;
  }

  double _calculateDigBala(
    Planet planet,
    VedicPlanetInfo planetInfo,
    VedicChart chart,
  ) {
    final ascendant = chart.ascendant;
    final mc = chart.houses.midheaven;
    final ic = (mc + 180.0) % 360.0;
    final optimalLongitude = switch (planet) {
      Planet.mercury || Planet.jupiter => ascendant,
      Planet.moon || Planet.venus => ic,
      Planet.saturn => (ascendant + 180.0) % 360.0,
      Planet.sun || Planet.mars => mc,
      _ => ascendant,
    };

    var distance =
        (planetInfo.position.longitude - optimalLongitude).abs() % 360.0;
    if (distance > 180.0) distance = 360.0 - distance;
    final strength = (180.0 - distance) / 180.0 * 60.0;
    return strength.clamp(0.0, 60.0);
  }

  Future<double> _calculateKalaBala(
    Planet planet,
    VedicPlanetInfo planetInfo,
    VedicChart chart,
  ) async {
    final natonnata = await _calculateNatonnataBala(planet, chart);
    final paksha = _calculatePakshaBala(planet, planetInfo, chart);
    final tribhaga = await _calculateTribhagaBala(planet, chart);
    final vmdh = await _calculateVMDHBala(planet, chart);
    final ayana = await _calculateAyanaBala(
      planet,
      planetInfo.position.longitude,
      planetInfo.position.declination,
      chart.dateTime,
    );
    final yuddha = _calculateYuddhaBala(planet, chart);
    return natonnata + paksha + tribhaga + vmdh + ayana + yuddha;
  }

  /// Calculates Yuddha Bala (Planetary War Strength) per BPHS.
  /// When two true planets are within 1° longitude, the winner gains
  /// strength and the loser suffers a corresponding deduction.
  double _calculateYuddhaBala(Planet planet, VedicChart chart) {
    final war = const GrahaYuddhaService().checkGrahaYuddha(chart);
    if (war == null) return 0.0;
    if (war.winner == planet) return 30.0;
    if (war.loser == planet) return -30.0;
    return 0.0;
  }

  /// Calculates Natonnata Bala (Day/Night Strength).
  ///
  /// Natonnata Bala measures the strength of planets based on whether
  /// the birth occurred during day or night. This implementation uses
  /// actual sunrise/sunset times for accurate determination.
  ///
  /// Day births (Sunrise to Sunset):
  /// - Strong: Sun, Jupiter, Saturn (60 virupas)
  /// - Weak: Moon, Mars, Venus (0 virupas)
  ///
  /// Night births (Sunset to Sunrise):
  /// - Strong: Moon, Mars, Venus (60 virupas)
  /// - Weak: Sun, Jupiter, Saturn (0 virupas)
  ///
  /// Mercury: Always gets 60 virupas (neutral)
  Future<double> _calculateNatonnataBala(
    Planet planet,
    VedicChart chart,
  ) async {
    // Mercury is always strong regardless of day/night
    if (planet == Planet.mercury) return 60.0;

    // Get accurate sunrise/sunset times for the location
    final location = _chartLocation(chart);
    final localDate = _chartLocalDate(chart);

    final sunriseSunset = await _ephemerisService.getSunriseSunset(
      date: localDate,
      location: location,
      hinduRising: true,
    );

    final sunrise = sunriseSunset.$1;
    final sunset = sunriseSunset.$2;

    // If we can't get sunrise/sunset, fall back to house-based calculation
    if (sunrise == null || sunset == null) {
      return _calculateNatonnataBalaFallback(planet, chart);
    }

    // Determine if birth time is during day or night
    final birthTime = chart.dateTime.toUtc();

    final noon = sunrise.add(
      Duration(seconds: (sunset.difference(sunrise).inSeconds / 2).round()),
    );

    var distFromNoon = birthTime.difference(noon).inSeconds.abs().toDouble();
    if (distFromNoon > 43200.0) {
      distFromNoon = 86400.0 - distFromNoon; // Wrap around 24 hours
    }

    final isDayPowerful = [
      Planet.sun,
      Planet.jupiter,
      Planet.venus,
    ].contains(planet);
    final isNightPowerful = [
      Planet.moon,
      Planet.mars,
      Planet.saturn,
    ].contains(planet);

    if (isDayPowerful) {
      return 60.0 * (1.0 - (distFromNoon / 43200.0));
    } else if (isNightPowerful) {
      return 60.0 * (distFromNoon / 43200.0);
    }

    return 30.0;
  }

  /// Fallback calculation using house position when sunrise/sunset unavailable.
  /// This is less accurate and should only be used as a last resort.
  double _calculateNatonnataBalaFallback(Planet planet, VedicChart chart) {
    final sunHouse = chart.getPlanet(Planet.sun)?.house ?? 1;

    if (planet == Planet.mercury) return 60.0;

    final isDayPowerful = [
      Planet.sun,
      Planet.jupiter,
      Planet.saturn,
    ].contains(planet);
    final isNightPowerful = [
      Planet.moon,
      Planet.mars,
      Planet.venus,
    ].contains(planet);

    // Sun in 10th house = Noon (0 distance from noon).
    // Sun in 4th house = Midnight (6 houses away from noon).
    final sunDistFrom10th = (sunHouse - 10).abs();
    final circularDist = sunDistFrom10th > 6
        ? 12 - sunDistFrom10th
        : sunDistFrom10th; // 0 to 6
    if (isDayPowerful) {
      return 60.0 * (1.0 - (circularDist / 6.0));
    } else if (isNightPowerful) {
      return 60.0 * (circularDist / 6.0);
    }
    return 30.0;
  }

  double _calculatePakshaBala(
    Planet planet,
    VedicPlanetInfo planetInfo,
    VedicChart chart,
  ) {
    final sunInfo = chart.getPlanet(Planet.sun);
    final moonInfo = chart.getPlanet(Planet.moon);
    if (sunInfo == null || moonInfo == null) return 0.0;

    // Elongation: 0 = New Moon, 180 = Full Moon
    final elongation = (moonInfo.longitude - sunInfo.longitude + 360) % 360;

    // Moon's Paksha Bala: peaks at Full Moon regardless of benefic/malefic status
    if (planet == Planet.moon) {
      final shuklaStrength = elongation <= 180
          ? elongation
          : (360 - elongation);
      return (shuklaStrength / 180.0) * 60.0;
    }

    // Benefics (Jupiter, Venus, waxing-period Moon) gain in Shukla Paksha (Full Moon)
    // Malefics (Sun, Mars, Saturn) gain in Krishna Paksha (New Moon)
    // Per BPHS: Shukla Paksha (Moon waxing, elongation 0180) benefits benefics.
    //           Krishna Paksha (Moon waning, elongation 180360) benefits malefics.
    final isBenefic = [Planet.jupiter, Planet.venus].contains(planet);
    final isMalefic = [Planet.sun, Planet.mars, Planet.saturn].contains(planet);

    if (isBenefic) {
      // Peaks at elongation 180 (Full Moon)
      final shuklaStrength = elongation <= 180
          ? elongation
          : (360 - elongation);
      return (shuklaStrength / 180.0) * 60.0;
    } else if (isMalefic) {
      // Peaks at elongation 0/360 (New Moon)
      final krishnaStrength = elongation <= 180
          ? (180 - elongation)
          : (elongation - 180);
      return (krishnaStrength / 180.0) * 60.0;
    }

    // Mercury is always strong in both phases
    return 30.0;
  }

  Future<double> _calculateTribhagaBala(Planet planet, VedicChart chart) async {
    // Per BPHS: Jupiter is all-time powerful and always gets 60 virupas
    if (planet == Planet.jupiter) return 60.0;

    // Assignment:
    // Day (Sunrise-Sunset): 1st 1/3 Mercury, 2nd 1/3 Sun, 3rd 1/3 Saturn
    // Night (Sunset-Sunrise): 1st 1/3 Moon, 2nd 1/3 Venus, 3rd 1/3 Mars

    final date = _chartLocalDate(chart);
    final location = _chartLocation(chart);

    final sunriseSunset = await _ephemerisService.getSunriseSunset(
      date: date,
      location: location,
      hinduRising: true,
    );
    final sunrise = sunriseSunset.$1;
    final sunset = sunriseSunset.$2;

    if (sunrise == null || sunset == null) return 0.0;

    final birthTime = chart.dateTime.toUtc();
    final isDay = birthTime.isAfter(sunrise) && birthTime.isBefore(sunset);

    if (isDay) {
      final dayDuration = sunset.difference(sunrise).inSeconds;
      final partDuration = dayDuration / 3;
      final secondsSinceSunrise = birthTime.difference(sunrise).inSeconds;
      final partIndex = (secondsSinceSunrise / partDuration).floor().clamp(
        0,
        2,
      );

      final lords = [Planet.mercury, Planet.sun, Planet.saturn];
      return planet == lords[partIndex] ? 60.0 : 0.0;
    } else {
      // Find previous sunset and next sunrise for accurate night division
      final prevDate = date.subtract(const Duration(days: 1));
      final prevSunriseSunset = await _ephemerisService.getSunriseSunset(
        date: prevDate,
        location: location,
        hinduRising: true,
      );
      final prevSunset = prevSunriseSunset.$2;

      final nextDate = date.add(const Duration(days: 1));
      final nextSunriseSunset = await _ephemerisService.getSunriseSunset(
        date: nextDate,
        location: location,
        hinduRising: true,
      );
      final nextSunrise = nextSunriseSunset.$1;

      // Determine which night segment we are in
      DateTime nightStart;
      DateTime nightEnd;

      if (birthTime.isAfter(sunset)) {
        nightStart = sunset;
        nightEnd = nextSunrise ?? sunset.add(const Duration(hours: 12));
      } else {
        nightStart = prevSunset ?? sunrise.subtract(const Duration(hours: 12));
        nightEnd = sunrise;
      }

      final nightDuration = nightEnd.difference(nightStart).inSeconds;
      final partDuration = nightDuration / 3;
      final secondsSinceNightStart = birthTime.difference(nightStart).inSeconds;
      final partIndex = (secondsSinceNightStart / partDuration).floor().clamp(
        0,
        2,
      );

      final lords = [Planet.moon, Planet.venus, Planet.mars];
      return planet == lords[partIndex] ? 60.0 : 0.0;
    }
  }

  Future<double> _calculateAyanaBala(
    Planet planet,
    double longitude,
    double decl,
    DateTime dateTime,
  ) async {
    // Ayana Bala = 60 * (2327'  Kranti) / 4654'
    // Where Kranti = declination of the planet
    // Correct formula from Parashara Hora Shastra:
    // ayanabala = 60 * (2327'  kranti) / 4654' = (2327'  kranti) * 1.2793

    final julianDay = _ephemerisService.dateTimeToJulianDay(dateTime);
    final (trueObliquity, _) = await _ephemerisService.getObliquity(julianDay);

    final obliquityOfEcliptic = trueObliquity;
    final denominator = 2 * trueObliquity;

    if ([
      Planet.sun,
      Planet.mars,
      Planet.jupiter,
      Planet.venus,
    ].contains(planet)) {
      // Sun, Mars, Jupiter, Venus: + for Northern declination, - for Southern
      return (obliquityOfEcliptic + decl) / denominator * 60;
    } else if ([Planet.moon, Planet.saturn].contains(planet)) {
      // Moon, Saturn: - for Northern declination, + for Southern
      return (obliquityOfEcliptic - decl) / denominator * 60;
    } else {
      // Mercury: Always plus (absolute declination)
      return (obliquityOfEcliptic + decl.abs()) / denominator * 60;
    }
  }

  /// Calculates VMDH Bala (Vara-Maasa-Varsha-Hora Bala).
  ///
  /// Total: 150 virupas (60 Rupas)
  /// - Vara Bala: 45 virupas (Weekday lord)
  /// - Maasa Bala: 30 virupas (Month lord)
  /// - Varsha Bala: 15 virupas (Year lord)
  /// - Hora Bala: 60 virupas (Planetary hour lord)
  Future<double> _calculateVMDHBala(Planet planet, VedicChart chart) async {
    final varaBala = await _calculateVaraBala(planet, chart);
    final maasaBala = await _calculateMaasaBala(planet, chart);
    final varshaBala = await _calculateVarshaBala(planet, chart);
    final horaBala = await _calculateHoraBala(planet, chart);

    return varaBala + maasaBala + varshaBala + horaBala;
  }

  /// Vara Bala: 45 virupas for the weekday lord.
  /// Weekday: Sun (1), Mon (2), Tue (3), Wed (4), Thu (5), Fri (6), Sat (7)
  ///
  /// IMPORTANT: In Vedic astrology, the weekday changes at sunrise, not at midnight.
  /// If the birth time is before sunrise, it belongs to the previous weekday.
  Future<double> _calculateVaraBala(Planet planet, VedicChart chart) async {
    final dateTime = chart.dateTime;

    // Get sunrise time for the location
    final location = _chartLocation(chart);
    final localDate = _chartLocalDate(chart);

    final sunriseSunset = await _ephemerisService.getSunriseSunset(
      date: localDate,
      location: location,
      hinduRising: true,
    );

    final sunrise = sunriseSunset.$1;

    // Determine the effective weekday
    // In Vedic astrology, day changes at sunrise, not at midnight
    final birthUtc = dateTime.toUtc();
    int weekday;
    if (sunrise != null && birthUtc.isBefore(sunrise)) {
      // Before sunrise - use previous day
      final previousDay = localDate.subtract(const Duration(days: 1));
      weekday = previousDay.weekday;
    } else {
      // After sunrise - use current day
      weekday = localDate.weekday;
    }

    final varaLord = switch (weekday) {
      7 => Planet.sun, // Sunday
      1 => Planet.moon, // Monday
      2 => Planet.mars, // Tuesday
      3 => Planet.mercury, // Wednesday
      4 => Planet.jupiter, // Thursday
      5 => Planet.venus, // Friday
      6 => Planet.saturn, // Saturday
      _ => Planet.sun,
    };

    return planet == varaLord ? 45.0 : 0.0;
  }

  /// Maasa Bala: 30 virupas for the month lord.
  /// Based on the Hindu solar month determined by the weekday of the Sun's ingress
  /// (Sankranti) into the current zodiac sign.
  ///
  /// Per BPHS, the lord of the month is the ruler of the weekday on which
  /// the Sun entered the current sign.
  Future<double> _calculateMaasaBala(Planet planet, VedicChart chart) async {
    // Get Sun's position and the time of birth
    final sunInfo = chart.getPlanet(Planet.sun);
    if (sunInfo == null) return 0.0;

    final location = _chartLocation(chart);

    // Calculate the month lord dynamically
    final monthLord = await _getDynamicMonthLord(
      sunInfo.longitude,
      chart.dateTime,
      location,
    );

    return planet == monthLord ? 30.0 : 0.0;
  }

  /// Calculates the lord of the month by finding the weekday of the Sun's
  /// latest ingress (Sankranti) into the current sign.
  Future<Planet> _getDynamicMonthLord(
    double currentSunLongitude,
    DateTime currentDateTime,
    GeographicLocation location,
  ) async {
    final flags = CalculationFlags.defaultFlags();

    // The current sign the Sun is in (e.g., 0 for Aries, 1 for Taurus)
    final signIndex = (currentSunLongitude / 30).floor();

    // The exact longitude where this sign started (e.g., Aries = 0, Taurus = 30)
    final signStartLongitude = signIndex * 30.0;

    // Degrees the Sun has travelled in the current sign
    var travelledDegrees = currentSunLongitude - signStartLongitude;
    if (travelledDegrees < 0) travelledDegrees += 360.0;

    // Approximate days since the Sun entered this sign (Sun travels ~0.9856 / day)
    final approxDaysSinceIngress = travelledDegrees / 0.9856;

    // Set a search window for the exact ingress time
    final searchTime = currentDateTime.subtract(
      Duration(hours: (approxDaysSinceIngress * 24).toInt()),
    );

    // Binary search to find the exact moment the Sun crossed the sign boundary
    var start = searchTime.subtract(const Duration(days: 3));
    var end = searchTime.add(const Duration(days: 3));

    int iteration = 0;
    const maxIterations = 40; // Precision up to ~1 second

    while (iteration < maxIterations) {
      final window = end.difference(start);
      if (window.inSeconds <= 1) break;

      final mid = start.add(Duration(seconds: window.inSeconds ~/ 2));

      final midSunPos = await _ephemerisService.calculatePlanetPosition(
        planet: Planet.sun,
        dateTime: mid,
        location: location,
        flags: flags,
      );

      // We must handle the 360 wrap-around if checking Aries (0)
      var midLong = midSunPos.longitude;
      final targetLong = signStartLongitude;

      if (targetLong == 0 && midLong > 340) {
        midLong -= 360;
      } else if (targetLong == 0 && midLong < 20) {
        // Normal
      } else if (midLong > 350 && targetLong < 10) {
        midLong -= 360;
      }

      if (midLong < targetLong) {
        start = mid;
      } else {
        end = mid;
      }

      iteration++;
    }

    // The moment 'start' is the exact time of Sankranti (Ingress)
    // Now determine the astrological weekday at that exact time

    final ingressTime = start;

    // Get sunrise for the day of ingress to determine astrological weekday
    final sunriseSunset = await _ephemerisService.getSunriseSunset(
      date: ingressTime,
      location: location,
      hinduRising: true,
    );

    final sunrise = sunriseSunset.$1;

    int weekday;
    if (sunrise != null && ingressTime.isBefore(sunrise)) {
      // Ingress happened before sunrise, so it belongs to the previous astrological day
      final previousDay = ingressTime.subtract(const Duration(days: 1));
      weekday = previousDay.weekday;
    } else {
      weekday = ingressTime.weekday;
    }

    return switch (weekday) {
      7 => Planet.sun, // Sunday
      1 => Planet.moon, // Monday
      2 => Planet.mars, // Tuesday
      3 => Planet.mercury, // Wednesday
      4 => Planet.jupiter, // Thursday
      5 => Planet.venus, // Friday
      6 => Planet.saturn, // Saturday
      _ => Planet.sun,
    };
  }

  /// Varsha Bala: 15 virupas for the year lord.
  /// Based on Jupiter's position in the 60-year Jovian cycle (Samvatsara/Brihaspati cycle).
  ///
  /// The traditional 60-year cycle assigns lords based on Jupiter's position:
  /// - Each year is associated with a specific planet as per the Samvatsara system
  /// - The cycle accurately follows Jupiter's orbital period (~11.86 years x 5 = 59.3 years)
  Future<double> _calculateVarshaBala(Planet planet, VedicChart chart) async {
    final yearLord = await _getYearLordFromMeanJupiter(chart);
    return planet == yearLord ? 15.0 : 0.0;
  }

  /// Gets the lord of the year based on the Mean Longitude of Jupiter.
  ///
  /// This calculates the elapsed Jovian years since the Kali Yuga epoch
  /// using the traditional Barhaspatya Mana (Jovian Year) tracking system,
  /// derived from the Surya Siddhanta constants.
  Future<Planet> _getYearLordFromMeanJupiter(VedicChart chart) async {
    final dt = chart.dateTime.toUtc();
    int y = dt.year;
    int m = dt.month;
    if (m < 3) {
      y -= 1;
      m += 12;
    }

    // Calculate Julian Date (Proleptic Gregorian)
    final jd =
        dt.day +
        ((153 * m - 457) / 5).floor() +
        365 * y +
        (y / 4).floor() -
        (y / 100).floor() +
        (y / 400).floor() +
        1721118.5 +
        (dt.hour + dt.minute / 60.0 + dt.second / 3600.0) / 24.0;

    // Modern 60-year Samvatsara cycle anchored to Prabhava 1987 (March 30, 1987, JD 2446885.5)
    // using the Brhaspatya 361.0220 Jovian days per Samvatsara.
    const anchorJd = 2446885.5; // Prabhava 1987
    final elapsedDays = jd - anchorJd;
    final samvatsaraIndex = ((elapsedDays / 361.0220).floor() % 60 + 60) % 60;

    // Full 60-year cycle with all 7 planets as lords
    // Sequence follows traditional Samvatsara assignments
    final samvatsaraLords = [
      Planet.jupiter, // Prabhava
      Planet.jupiter, // Vibhava
      Planet.mars, // Shukla
      Planet.mars, // Pramodoota
      Planet.sun, // Prajothpatti
      Planet.sun, // Aangirasa
      Planet.mercury, // Shreemukha
      Planet.mercury, // Bhaava
      Planet.saturn, // Yuva
      Planet.saturn, // Dhaatu
      Planet.jupiter, // Eeshwara
      Planet.jupiter, // Bahudhanya
      Planet.mars, // Pramaadi
      Planet.mars, // Vikrama
      Planet.sun, // Vishu
      Planet.sun, // Chitrabhanu
      Planet.mercury, // Svabhanu
      Planet.mercury, // Taarana
      Planet.saturn, // Paarthiva
      Planet.saturn, // Vyaya
      Planet.jupiter, // Sarvajith
      Planet.jupiter, // Sarvadhaari
      Planet.mars, // Virodhi
      Planet.mars, // Vikrita
      Planet.sun, // Khara
      Planet.sun, // Nandana
      Planet.mercury, // Vijaya
      Planet.mercury, // Jaya
      Planet.saturn, // Manmatha
      Planet.saturn, // Durmukhi
      Planet.jupiter, // Hevilambi
      Planet.jupiter, // Vilambi
      Planet.mars, // Vikaari
      Planet.mars, // Shaarvari
      Planet.sun, // Plava
      Planet.sun, // Shubhakruth
      Planet.mercury, // Shobhakruth
      Planet.mercury, // Krodhi
      Planet.saturn, // Vishvaavasu
      Planet.saturn, // Paraabhava
      Planet.jupiter, // Plavanga
      Planet.jupiter, // Keelaka
      Planet.mars, // Saumya
      Planet.mars, // Saadhaarana
      Planet.sun, // Virodhikruth
      Planet.sun, // Paridhawi
      Planet.mercury, // Pramaadeecha
      Planet.mercury, // Aananda
      Planet.saturn, // Raakshasa
      Planet.saturn, // Nala
      Planet.jupiter, // Pingala
      Planet.jupiter, // Kaalayukthi
      Planet.mars, // Siddharthi
      Planet.mars, // Raudra
      Planet.sun, // Durmathi
      Planet.sun, // Dundubhi
      Planet.mercury, // Rudhirodgaari
      Planet.mercury, // Raktaakshi
      Planet.saturn, // Krodhana
      Planet.saturn, // Akshaya
    ];

    return samvatsaraLords[samvatsaraIndex];
  }

  /// Hora Bala: 60 virupas for the current Hora (planetary hour) lord.
  /// Each day is divided into 24 Horas (12 daytime + 12 nighttime).
  Future<double> _calculateHoraBala(Planet planet, VedicChart chart) async {
    final location = _chartLocation(chart);
    final localDate = _chartLocalDate(chart);

    // Get sunrise and sunset for accurate Hora calculation
    final sunriseSunset = await _ephemerisService.getSunriseSunset(
      date: localDate,
      location: location,
      hinduRising: true,
    );

    if (sunriseSunset.$1 == null || sunriseSunset.$2 == null) {
      // If sunrise/sunset unavailable, return 0
      return 0.0;
    }

    final sunrise = sunriseSunset.$1!;
    final sunset = sunriseSunset.$2!;
    final birthUtc = chart.dateTime.toUtc();

    DateTime? prevSunset;
    if (birthUtc.isBefore(sunrise)) {
      final prevDate = localDate.subtract(const Duration(days: 1));
      final prevSunriseSunset = await _ephemerisService.getSunriseSunset(
        date: prevDate,
        location: location,
        hinduRising: true,
      );
      prevSunset = prevSunriseSunset.$2;
    }

    final horaLord = _getHoraLord(
      chart.dateTime,
      sunrise,
      sunset,
      localDate: localDate,
      prevSunset: prevSunset,
    );

    return planet == horaLord ? 60.0 : 0.0;
  }

  /// Calculates the Hora (planetary hour) lord for a given time.
  ///
  /// Each day has 24 Horas:
  /// - 12 daytime Horas (from sunrise to sunset)
  /// - 12 nighttime Horas (from sunset to next sunrise)
  ///
  /// The sequence of lords follows the Chaldean order:
  /// Sun -> Venus -> Mercury -> Moon -> Saturn -> Jupiter -> Mars -> Sun...
  Planet _getHoraLord(
    DateTime dateTime,
    DateTime sunrise,
    DateTime sunset, {
    DateTime? localDate,
    DateTime? prevSunset,
  }) {
    // Determine if it's day or night
    final birthTime = dateTime.toUtc();
    final isDay = birthTime.isAfter(sunrise) && birthTime.isBefore(sunset);

    // Get Vedic weekday (0 = Sunday, 1 = Monday, etc.; day changes at sunrise)
    final effectiveLocal = localDate ?? dateTime;
    final vedicDate = birthTime.isBefore(sunrise)
        ? effectiveLocal.subtract(const Duration(days: 1))
        : effectiveLocal;
    final weekday = vedicDate.weekday % 7;

    // Hora lords sequence: Sun, Venus, Mercury, Moon, Saturn, Jupiter, Mars
    const horaSequence = [
      Planet.sun,
      Planet.venus,
      Planet.mercury,
      Planet.moon,
      Planet.saturn,
      Planet.jupiter,
      Planet.mars,
    ];

    // First Hora of each day is ruled by the day lord
    final dayStartLords = [
      Planet.sun, // Sunday
      Planet.moon, // Monday
      Planet.mars, // Tuesday
      Planet.mercury, // Wednesday
      Planet.jupiter, // Thursday
      Planet.venus, // Friday
      Planet.saturn, // Saturday
    ];

    final dayStartLord = dayStartLords[weekday];
    var startIndex = horaSequence.indexOf(dayStartLord);

    if (isDay) {
      // Daytime: Calculate which Hora we're in
      final dayDuration = sunset.difference(sunrise);
      final horaDuration = dayDuration.inSeconds / 12;
      final secondsSinceSunrise = birthTime.difference(sunrise).inSeconds;
      final horaIndex = (secondsSinceSunrise / horaDuration).floor();

      return horaSequence[(startIndex + horaIndex) % 7];
    } else {
      // Nighttime: 13th lord in sequence = (startIndex + 12) % 7 = (startIndex + 5) % 7
      startIndex = (startIndex + 5) % 7;

      // Calculate night duration and Hora
      final nextSunrise = sunrise.add(const Duration(days: 1));
      DateTime nightStart;
      DateTime nightEnd;

      if (birthTime.isAfter(sunset)) {
        nightStart = sunset;
        nightEnd = nextSunrise;
      } else {
        // Before sunrise - use previous sunset
        nightStart = prevSunset ?? sunrise.subtract(const Duration(hours: 12));
        nightEnd = sunrise;
      }

      final nightDuration = nightEnd.difference(nightStart);
      final horaDuration = nightDuration.inSeconds / 12;
      final secondsSinceNightStart = birthTime.difference(nightStart).inSeconds;
      final horaIndex = (secondsSinceNightStart / horaDuration).floor();

      return horaSequence[(startIndex + horaIndex) % 7];
    }
  }

  /// Calculates all 24 Hora lords for a complete day.
  ///
  /// Returns a list of 24 planetary hour lords starting from sunrise.
  /// Index 0 = first Hora after sunrise (daytime Horas 1-12)
  /// Index 12 = first Hora after sunset (nighttime Horas 13-24)
  ///
  /// [date] - The date for which to calculate Horas
  /// [location] - Geographic location for accurate sunrise/sunset
  ///
  /// Returns a list of 24 Planet values representing each Hora lord
  Future<List<Planet>> calculateHoraLordsForDay({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    final sunriseSunset = await _ephemerisService.getSunriseSunset(
      date: date,
      location: location,
      hinduRising: true,
    );

    if (sunriseSunset.$1 == null || sunriseSunset.$2 == null) {
      // Fallback if sunrise/sunset unavailable
      return _calculateFallbackHoraLords(date);
    }

    final sunrise = sunriseSunset.$1!;
    final sunset = sunriseSunset.$2!;
    final horaLords = <Planet>[];

    // Calculate daytime Horas (12)
    final dayDuration = sunset.difference(sunrise);
    final dayHoraDuration = dayDuration.inSeconds / 12;

    for (var i = 0; i < 12; i++) {
      final horaTime = sunrise.add(
        Duration(seconds: (dayHoraDuration * i).round()),
      );
      final lord = _getHoraLord(horaTime, sunrise, sunset);
      horaLords.add(lord);
    }

    // Calculate nighttime Horas (12)
    final nextSunrise = sunrise.add(const Duration(days: 1));
    final nightDuration = nextSunrise.difference(sunset);
    final nightHoraDuration = nightDuration.inSeconds / 12;

    for (var i = 0; i < 12; i++) {
      final horaTime = sunset.add(
        Duration(seconds: (nightHoraDuration * i).round()),
      );
      final lord = _getHoraLord(horaTime, sunrise, sunset);
      horaLords.add(lord);
    }

    return horaLords;
  }

  /// Fallback calculation for Hora lords when sunrise/sunset unavailable.
  List<Planet> _calculateFallbackHoraLords(DateTime date) {
    final horaLords = <Planet>[];
    final weekday = date.weekday % 7;

    // Hora lords sequence: Sun, Venus, Mercury, Moon, Saturn, Jupiter, Mars
    const horaSequence = [
      Planet.sun,
      Planet.venus,
      Planet.mercury,
      Planet.moon,
      Planet.saturn,
      Planet.jupiter,
      Planet.mars,
    ];

    // First Hora of each day is ruled by the day lord
    final dayStartLords = [
      Planet.sun, // Sunday
      Planet.moon, // Monday
      Planet.mars, // Tuesday
      Planet.mercury, // Wednesday
      Planet.jupiter, // Thursday
      Planet.venus, // Friday
      Planet.saturn, // Saturday
    ];

    final dayStartLord = dayStartLords[weekday];
    var startIndex = horaSequence.indexOf(dayStartLord);

    // Generate 24 Horas
    for (var i = 0; i < 24; i++) {
      if (i == 12) {
        // Night starts at 13th lord = (startIndex + 12) % 7 = (startIndex + 5) % 7
        startIndex = (startIndex + 5) % 7;
      }
      horaLords.add(horaSequence[(startIndex + (i % 12)) % 7]);
    }

    return horaLords;
  }

  /// Checks detailed combustion status for a planet.
  ///
  /// Combustion occurs when a planet is too close to the Sun.
  /// Different planets have different combustion orbs (degrees).
  ///
  /// Per traditional Surya Siddhanta:
  /// - Mercury and Venus have smaller orbs when retrograde
  /// - This is because they are closer to Sun when retrograde (inferior conjunction)
  ///
  /// [planet] - The planet to check
  /// [planetLongitude] - Longitude of the planet
  /// [sunLongitude] - Longitude of the Sun
  /// [planetSpeed] - Planet's speed (negative = retrograde)
  ///
  /// Returns detailed combustion information
  CombustionInfo checkCombustion({
    required Planet planet,
    required double planetLongitude,
    required double sunLongitude,
    double? planetSpeed,
  }) {
    // Combustion orbs for each planet (in degrees)
    // Normal orbs for direct motion, smaller for retrograde
    final combustionOrbs = {
      Planet.moon: 12.0,
      Planet.mars: 17.0,
      Planet.jupiter: 11.0,
      Planet.saturn: 15.0,
    };

    // Mercury and Venus have different orbs based on retrograde status
    double mercuryOrb;
    double venusOrb;

    final isRetrograde = (planetSpeed ?? 0) < 0;

    if (isRetrograde) {
      // Retrograde Mercury/Venus are at inferior conjunction - closer to Sun
      mercuryOrb = 12.0; // Reduced from 14
      venusOrb = 8.0; // Reduced from 10
    } else {
      mercuryOrb = 14.0;
      venusOrb = 10.0;
    }

    // Get the appropriate orb
    double orb;
    switch (planet) {
      case Planet.mercury:
        orb = mercuryOrb;
      case Planet.venus:
        orb = venusOrb;
      default:
        orb = combustionOrbs[planet] ?? 0.0;
    }

    // Sun and nodes don't get combust
    if (orb == 0.0) {
      return CombustionInfo(
        planet: planet,
        isCombust: false,
        distanceFromSun: 0.0,
        combustionOrb: 0.0,
        severity: CombustionSeverity.none,
        description: '${planet.displayName} does not undergo combustion',
      );
    }

    // Calculate angular distance from Sun
    var distance = (planetLongitude - sunLongitude).abs();
    if (distance > 180) {
      distance = 360 - distance;
    }

    // Check combustion status
    final isCombust = distance < orb;
    final severity = _getCombustionSeverity(distance, orb);

    String description;
    if (isCombust) {
      final remainingDegrees = orb - distance;
      description =
          '${planet.displayName} is combust (${isRetrograde ? 'retrograde' : 'direct'}), ${remainingDegrees.toStringAsFixed(1)} from leaving combustion';
    } else {
      final degreesToCombustion = distance - orb;
      description =
          '${planet.displayName} is not combust, ${degreesToCombustion.toStringAsFixed(1)} away from combustion orb';
    }

    return CombustionInfo(
      planet: planet,
      isCombust: isCombust,
      distanceFromSun: distance,
      combustionOrb: orb,
      severity: severity,
      description: description,
    );
  }

  /// Gets combustion severity based on distance and orb.
  CombustionSeverity _getCombustionSeverity(double distance, double orb) {
    if (distance >= orb) return CombustionSeverity.none;

    final ratio = distance / orb;
    if (ratio < 0.25) return CombustionSeverity.severe;
    if (ratio < 0.5) return CombustionSeverity.moderate;
    if (ratio < 0.75) return CombustionSeverity.mild;
    return CombustionSeverity.veryMild;
  }

  /// Chesta Bala (Motional Strength) calculation per classical BPHS.
  double _calculateChestaBala(Planet planet, VedicPlanetInfo planetInfo) {
    if (planet == Planet.sun || planet == Planet.moon) return 0.0;

    final speed = planetInfo.position.longitudeSpeed;
    final avgSpeed = _averageSpeeds[planet] ?? 1.0;

    // Vikala (Stationary): check first before negative speed
    if (speed.abs() < 0.05) {
      return 15.0; // Vikala (Stationary)
    }

    // Retrograde states: Vakra is 60.0 in classical BPHS
    if (speed < 0) {
      return 60.0; // Vakra (Retrograde)
    }

    // Forward states per classical BPHS (Chesta Bala values):
    //   Vikala (stationary) 15, Vakra (retrograde) 60, Mandatara 15, Manda 30,
    //   Sama 7.5, Chara 45, Atichara 30.
    final ratio = speed / avgSpeed;
    if (ratio < 0.5) return 15.0; // Mandatara (Very Slow)
    if (ratio < 1.0) return 30.0; // Manda (Slow)
    if (ratio < 1.5) return 7.5; // Sama (Normal/Even)
    if (ratio < 2.0) return 45.0; // Chara (Fast)
    return 30.0; // Atichara (Very Fast)
  }

  double _calculateNaisargikaBala(Planet planet) {
    const naturalStrengths = {
      Planet.sun: 60.0,
      Planet.moon: 51.43,
      Planet.venus: 42.85,
      Planet.jupiter: 34.28,
      Planet.mercury: 25.71,
      Planet.mars: 17.14,
      Planet.saturn: 8.57,
    };
    return naturalStrengths[planet] ?? 30.0;
  }

  /// Calculates Drik Bala (Aspectual Strength) using professional 60-virupa system.
  ///
  /// Drik Bala measures the aspectual influence on a planet.
  /// Benefic aspects add strength, malefic aspects subtract strength.
  /// Total virupas range from -60 to +60.
  double _calculateDrikBala(
    Planet planet,
    VedicPlanetInfo planetInfo,
    VedicChart chart,
  ) {
    final netVirupas = Planet.traditionalPlanets
        .where((otherPlanet) => otherPlanet != planet)
        .map((otherPlanet) {
          final otherInfo = chart.getPlanet(otherPlanet);
          if (otherInfo == null) return 0.0;

          final aspectStrength = _calculateProfessionalAspectStrength(
            aspecting: otherPlanet,
            aspectingLong: otherInfo.longitude,
            aspectedLong: planetInfo.longitude,
          );

          return _applyAspectNature(otherPlanet, aspectStrength, chart: chart);
        })
        .fold<double>(0.0, (sum, v) => sum + v);

    return netVirupas.clamp(-60.0, 60.0);
  }

  /// Applies aspect nature (benefic adds, malefic subtracts).
  ///
  /// Benefic planets: Jupiter, Venus, Waxing Moon, Unafflicted Mercury
  /// Malefic planets: Sun, Mars, Saturn, Waning Moon, Afflicted Mercury
  /// Aspect strength is divided by 4 as per Parashara
  double _applyAspectNature(
    Planet aspectingPlanet,
    double aspectStrength, {
    VedicChart? chart,
  }) {
    bool isBenefic = false;
    bool isMalefic = false;

    if (aspectingPlanet == Planet.jupiter || aspectingPlanet == Planet.venus) {
      isBenefic = true;
    } else if (aspectingPlanet == Planet.sun ||
        aspectingPlanet == Planet.mars ||
        aspectingPlanet == Planet.saturn) {
      isMalefic = true;
    } else if (aspectingPlanet == Planet.moon) {
      if (chart != null) {
        final moonInfo = chart.getPlanet(Planet.moon);
        final sunInfo = chart.getPlanet(Planet.sun);
        if (moonInfo != null && sunInfo != null) {
          final elongation =
              (moonInfo.longitude - sunInfo.longitude + 360) % 360;
          final pakshaBala = _calculatePakshaBala(Planet.moon, moonInfo, chart);
          // Waxing Moon (Shukla Paksha 0..180°) is naturally benefic
          if (elongation > 0 && elongation <= 180) {
            isBenefic = true;
            isMalefic = false;
          } else {
            isBenefic = pakshaBala >= 30.0;
            isMalefic = pakshaBala < 30.0;
          }
        } else {
          isBenefic = true;
        }
      } else {
        isBenefic = true;
      }
    } else if (aspectingPlanet == Planet.mercury) {
      if (chart != null) {
        final mercInfo = chart.getPlanet(Planet.mercury);
        if (mercInfo != null) {
          // Check if Mercury is conjunct a natural malefic (within 10 degrees)
          final hasMaleficConjunct = [Planet.sun, Planet.mars, Planet.saturn]
              .any((m) {
                final mInfo = chart.getPlanet(m);
                if (mInfo == null) return false;
                var dist = (mInfo.longitude - mercInfo.longitude).abs() % 360.0;
                if (dist > 180.0) dist = 360.0 - dist;
                return dist <= 10.0;
              });
          isBenefic = !hasMaleficConjunct;
          isMalefic = hasMaleficConjunct;
        } else {
          isBenefic = true;
        }
      } else {
        isBenefic = true;
      }
    }

    // Apply Parashara's rule: divide by 4
    final virupas = aspectStrength / 4.0;

    if (isBenefic) {
      return virupas; // Benefic aspects add strength
    } else if (isMalefic) {
      return -virupas; // Malefic aspects subtract strength
    }

    return 0.0;
  }

  /// Calculates professional aspect strength using 60-virupa mathematical system.
  ///
  /// Uses precise interpolation based on Parasharic rules:
  /// - Full aspects: 60 virupas
  /// - 3/4 aspects: 45 virupas
  /// - 1/2 aspects: 30 virupas
  /// - 1/4 aspects: 15 virupas
  /// - No aspect: 0 virupas
  ///
  /// All planets have full 7th aspect (180).
  /// Mars has special aspects on 4th (90) and 8th (210).
  /// Jupiter has special aspects on 5th (120) and 9th (240).
  /// Saturn has special aspects on 3rd (60) and 10th (270).
  /// Also partial aspects for all planets.
  double _calculateProfessionalAspectStrength({
    required Planet aspecting,
    required double aspectingLong,
    required double aspectedLong,
  }) {
    final diff = (aspectedLong - aspectingLong + 360) % 360;
    var maxStrength = 0.0;

    // Check all applicable aspects for this planet
    final aspects = _getPlanetAspects(aspecting);

    for (final aspectAngle in aspects) {
      final aspectDiff = (diff - aspectAngle + 360) % 360;
      final orb = aspectDiff > 180 ? 360 - aspectDiff : aspectDiff;

      // Calculate virupa strength based on orb
      final baseStrength = _calculateVirupaFromOrb(orb, aspecting, aspectAngle);

      // Apply partial aspect multiplier
      final multiplier = _getAspectStrengthMultiplier(aspecting, aspectAngle);
      final strength = baseStrength * multiplier;

      if (strength > maxStrength) {
        maxStrength = strength;
      }
    }

    return maxStrength;
  }

  /// Gets all aspect angles for a planet.
  ///
  /// Per Parashara's Shadbala:
  /// - All planets have full 7th aspect (180)
  /// - Mars has 4th and 8th special aspects
  /// - Jupiter has 5th and 9th special aspects
  /// - Saturn has 3rd and 10th special aspects
  ///
  /// Additionally, per classical texts, ALL planets cast partial aspects:
  /// - 1/4 aspect (quarter): Casts on house 1 from position (same house)
  /// - 1/2 aspect (half): Casts on houses 1-2 from position
  /// - 3/4 aspect (three-quarter): Casts on houses 1-3 from position
  List<double> _getPlanetAspects(Planet planet) {
    // All planets cast aspects on 3rd, 4th, 5th, 7th, 8th, 9th, and 10th houses:
    // 3rd & 10th = 60° & 270° (1/4 aspect, Saturn special full)
    // 4th & 8th = 90° & 210° (3/4 aspect, Mars special full)
    // 5th & 9th = 120° & 240° (1/2 aspect, Jupiter special full)
    // 7th = 180° (full aspect for all)
    return const [60.0, 90.0, 120.0, 180.0, 210.0, 240.0, 270.0];
  }

  /// Gets the aspect strength multiplier for aspects.
  /// Per BPHS: 7th=1.0, 4th/8th=0.75 (Mars=1.0), 5th/9th=0.50 (Jupiter=1.0), 3rd/10th=0.25 (Saturn=1.0).
  double _getAspectStrengthMultiplier(Planet aspecting, double aspectAngle) {
    // Full 7th aspect
    if ((aspectAngle - 180.0).abs() < 1e-4) return 1.0;

    // 4th and 8th aspects (90 and 210)
    if ((aspectAngle - 90.0).abs() < 1e-4 ||
        (aspectAngle - 210.0).abs() < 1e-4) {
      return (aspecting == Planet.mars) ? 1.0 : 0.75;
    }

    // 5th and 9th aspects (120 and 240)
    if ((aspectAngle - 120.0).abs() < 1e-4 ||
        (aspectAngle - 240.0).abs() < 1e-4) {
      return (aspecting == Planet.jupiter) ? 1.0 : 0.50;
    }

    // 3rd and 10th aspects (60 and 270)
    if ((aspectAngle - 60.0).abs() < 1e-4 ||
        (aspectAngle - 270.0).abs() < 1e-4) {
      return (aspecting == Planet.saturn) ? 1.0 : 0.25;
    }

    return 0.25;
  }

  /// Calculates virupa strength (0-60) from aspect orb using linear interpolation.
  ///
  /// Traditional 60-virupa system (per Parashara):
  /// - 0 orb: 60 virupas (full strength)
  /// - At 1/4 of max orb: 45 virupas (3/4 strength)
  /// - At 1/2 of max orb: 30 virupas (1/2 strength)
  /// - At 3/4 of max orb: 15 virupas (1/4 strength)
  /// - At max orb: 0 virupas (no strength)
  ///
  /// Uses LINEAR interpolation as per traditional Vedic calculations.
  double _calculateVirupaFromOrb(
    double orb,
    Planet planet,
    double aspectAngle,
  ) {
    // Normalize orb to 0-180 range
    final normalizedOrb = orb.abs();

    // Maximum orb allowance varies by aspect type
    final maxOrb = _getMaxOrbForAspect(planet, aspectAngle);

    if (normalizedOrb >= maxOrb) {
      return 0.0; // Outside orb limit
    }

    // Traditional LINEAR interpolation:
    // strength = 60 * (1 - orb/maxOrb)
    // At orb=0: strength=60, at orb=max: strength=0
    final strength = 60.0 * (1.0 - normalizedOrb / maxOrb);

    return strength;
  }

  /// Gets maximum orb allowance for different aspect types.
  double _getMaxOrbForAspect(Planet planet, double aspectAngle) {
    // Full aspects (7th house) get 30 orb for all planets
    if ((aspectAngle - 180.0).abs() < 1e-4) {
      return 30.0;
    }

    // Special aspects get 15 orb
    const specialAngles = [90.0, 210.0, 120.0, 240.0, 60.0, 270.0];
    if (specialAngles.any((a) => (a - aspectAngle).abs() < 1e-4)) {
      return 15.0;
    }

    return 30.0;
  }

  // Cosine function for interpolation
  double cos(double radians) {
    return cosInternal(radians);
  }

  double cosInternal(double x) {
    // Taylor series approximation for cosine
    x = x % (2 * 3.14159265358979323846);
    double result = 1.0;
    double term = 1.0;
    final x2 = x * x;

    for (int i = 1; i <= 10; i++) {
      term *= -x2 / ((2 * i - 1) * (2 * i));
      result += term;
    }

    return result;
  }

  /// Pi constant
  static const double pi = 3.14159265358979323846;

  ShadbalaStrength _getStrengthCategory(double totalBala, [Planet? planet]) {
    final minReq = planet != null ? (_minimumShadbala[planet] ?? 330.0) : 330.0;
    final ratio = totalBala / minReq;
    if (ratio >= 1.25) return ShadbalaStrength.veryStrong;
    if (ratio >= 1.0) return ShadbalaStrength.strong;
    if (ratio >= 0.85) return ShadbalaStrength.moderate;
    if (ratio >= 0.70) return ShadbalaStrength.weak;
    return ShadbalaStrength.veryWeak;
  }

  static const _averageSpeeds = {
    Planet.mars: 0.524,
    Planet.mercury: 1.383,
    Planet.jupiter: 0.083,
    Planet.venus: 1.2,
    Planet.saturn: 0.033,
  };

  static const _kendraHouses = [1, 4, 7, 10];

  static const _deepExaltationPoints = {
    Planet.sun: 10.0,
    Planet.moon: 33.0,
    Planet.mars: 298.0,
    Planet.mercury: 165.0,
    Planet.jupiter: 95.0,
    Planet.venus: 357.0,
    Planet.saturn: 200.0,
  };

  /// BPHS Minimum required Shadbala in Virupas for each planet.
  ///
  /// Source: Brihat Parashara Hora Shastra
  static const _minimumShadbala = {
    Planet.sun: 390.0, // 6.5 Rupas
    Planet.moon: 360.0, // 6.0 Rupas
    Planet.mars: 300.0, // 5.0 Rupas
    Planet.mercury: 420.0, // 7.0 Rupas
    Planet.jupiter: 390.0, // 6.5 Rupas
    Planet.venus: 330.0, // 5.5 Rupas
    Planet.saturn: 300.0, // 5.0 Rupas
    Planet.meanNode: 360.0,
    Planet.trueNode: 360.0,
    Planet.ketu: 300.0,
  };
}

class ShadbalaResult {
  const ShadbalaResult({
    required this.planet,
    required this.sthanaBala,
    required this.digBala,
    required this.kalaBala,
    required this.chestaBala,
    required this.naisargikaBala,
    required this.drikBala,
    required this.totalBala,
    required this.strengthCategory,
    this.ishtaPhala = 0.0,
    this.kashtaPhala = 0.0,
    this.netPhala = 0.0,
  });

  final Planet planet;
  final double sthanaBala;
  final double digBala;
  final double kalaBala;
  final double chestaBala;
  final double naisargikaBala;
  final double drikBala;
  final double totalBala;
  final ShadbalaStrength strengthCategory;

  /// Ishta Phala (Benefic influence)
  final double ishtaPhala;

  /// Kashta Phala (Malefic influence)
  final double kashtaPhala;

  /// Net Phala (Ishta - Kashta)
  final double netPhala;

  /// BPHS minimum required Shadbala in Virupas.
  double get minimumRequired =>
      ShadbalaService._minimumShadbala[planet] ?? 330.0;

  /// Whether the planet meets its specific BPHS minimum strength requirement.
  bool get meetsMinimumStrength => totalBala >= minimumRequired;

  /// The ratio of actual strength to minimum required strength (1.0 = exactly meets).
  double get shadbalaRatio => totalBala / minimumRequired;

  /// A planet is considered strong if it has at least 100% of its required strength
  bool get isStrong => shadbalaRatio >= 1.0;

  /// A planet is considered weak if it has less than 85% of its required strength
  bool get isWeak => shadbalaRatio < 0.85;

  double get rupas => totalBala / 60.0;

  @override
  String toString() {
    return '${planet.displayName}: ${totalBala.toStringAsFixed(1)} (${strengthCategory.name})';
  }
}

enum ShadbalaStrength {
  veryStrong('Very Strong', 'Excellent planetary influence'),
  strong('Strong', 'Good planetary influence'),
  moderate('Moderate', 'Average planetary influence'),
  weak('Weak', 'Reduced planetary influence'),
  veryWeak('Very Weak', 'Minimal planetary influence');

  const ShadbalaStrength(this.name, this.description);
  final String name;
  final String description;
}

/// Represents detailed combustion information for a planet.
class CombustionInfo {
  const CombustionInfo({
    required this.planet,
    required this.isCombust,
    required this.distanceFromSun,
    required this.combustionOrb,
    required this.severity,
    required this.description,
  });

  /// The planet being checked
  final Planet planet;

  /// Whether the planet is combust
  final bool isCombust;

  /// Angular distance from Sun in degrees
  final double distanceFromSun;

  /// Combustion orb for this planet
  final double combustionOrb;

  /// Severity of combustion
  final CombustionSeverity severity;

  /// Text description
  final String description;

  /// Remaining degrees to exit combustion (0 if not combust)
  double get remainingDegrees =>
      isCombust ? combustionOrb - distanceFromSun : 0.0;

  /// Whether combustion is critical (severe)
  bool get isCritical => severity == CombustionSeverity.severe;

  @override
  String toString() {
    return '${planet.displayName}: ${isCombust ? "Combust (${severity.name})" : "Not combust"} - ${distanceFromSun.toStringAsFixed(1)} from Sun';
  }
}

/// Combustion severity levels
enum CombustionSeverity {
  none('Not combust', 1.0),
  veryMild('Very mild', 0.9),
  mild('Mild', 0.75),
  moderate('Moderate', 0.5),
  severe('Severe', 0.25);

  const CombustionSeverity(this.name, this.intensityFactor);

  final String name;
  final double intensityFactor; // Factor for calculating reduced effect

  @override
  String toString() => name;
}
