import 'package:jyotish/src/astronomy/ephemeris_service.dart';
import 'package:jyotish/src/models/calculation_flags.dart';
import 'package:jyotish/src/models/geographic_location.dart';
import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/models/vedic_chart.dart';

/// Standard 28-nakshatra sequence (including Abhijit) used in Kota Chakra.
const List<String> kKotaNakshatras28 = [
  'Ashwini', 'Bharani', 'Krittika', 'Rohini', 'Mrigashira', 'Ardra',
  'Punarvasu', 'Pushya', 'Ashlesha', 'Magha', 'Purva Phalguni',
  'Uttara Phalguni', 'Hasta', 'Chitra', 'Swati', 'Vishakha', 'Anuradha',
  'Jyeshtha', 'Moola', 'Purva Ashadha', 'Uttara Ashadha', 'Abhijit',
  'Shravana', 'Dhanishta', 'Shatabhisha', 'Purva Bhadrapada',
  'Uttara Bhadrapada', 'Revati',
];

const List<String> _kNakshatras27 = [
  'Ashwini', 'Bharani', 'Krittika', 'Rohini', 'Mrigashira', 'Ardra',
  'Punarvasu', 'Pushya', 'Ashlesha', 'Magha', 'Purva Phalguni',
  'Uttara Phalguni', 'Hasta', 'Chitra', 'Swati', 'Vishakha', 'Anuradha',
  'Jyeshtha', 'Moola', 'Purva Ashadha', 'Uttara Ashadha', 'Shravana',
  'Dhanishta', 'Shatabhisha', 'Purva Bhadrapada', 'Uttara Bhadrapada',
  'Revati',
];

/// A single zone-to-nakshatra slot inside Kota Chakra.
class KotaZoneEntry {
  const KotaZoneEntry({
    required this.zone,
    required this.nakshatra,
    required this.direction,
    required this.significance,
    required this.transitingPlanets,
  });

  final String zone;
  final String nakshatra;
  final String direction;
  final String significance;
  final List<Planet> transitingPlanets;
}

/// Complete Kota (Fortress) Chakra evaluation result.
class KotaChakraResult {
  const KotaChakraResult({
    required this.janmaNakshatra,
    required this.kotaLord,
    required this.entries,
    required this.vulnerabilities,
  });

  final String janmaNakshatra;
  final Planet kotaLord;
  final List<KotaZoneEntry> entries;
  final List<String> vulnerabilities;
}

/// A single nakshatra relation entry in Sanghatta Chakra.
class SanghattaPair {
  const SanghattaPair({
    required this.nakshatra,
    required this.distance,
    required this.relation,
    required this.impact,
    required this.isSensitive,
    required this.transitingPlanets,
  });

  final String nakshatra;
  final int distance;
  final String relation;
  final String impact;
  final bool isSensitive;
  final List<Planet> transitingPlanets;
}

/// A directional sector inside Kurma (Tortoise) Chakra.
class KurmaSector {
  const KurmaSector({
    required this.direction,
    required this.bodyPart,
    required this.nakshatras,
    required this.rashis,
    required this.transitingPlanets,
  });

  final String direction;
  final String bodyPart;
  final List<String> nakshatras;
  final List<Rashi> rashis;
  final List<Planet> transitingPlanets;
}

/// A single transit hit inside Kota Chakra's sensitive Stambha zone.
class ChakraTransitHit {
  const ChakraTransitHit({
    required this.date,
    required this.planet,
    required this.nakshatra,
    required this.zone,
  });

  final DateTime date;
  final Planet planet;
  final String nakshatra;
  final String zone;
}

/// Implements Kota Chakra, Sanghatta Chakra, and Kurma Chakra calculations
/// with optional transit planet overlay.
class ClassicalChakrasService {
  const ClassicalChakrasService();

  static int _nak27FromLon(double lon) {
    final norm = ((lon % 360) + 360) % 360;
    return (norm / (360.0 / 27.0)).floor().clamp(0, 26);
  }

  static int _nak28FromLon(double lon) {
    final norm = ((lon % 360) + 360) % 360;
    if (norm >= 276.6667 && norm <= 280.8889) {
      return 21; // Abhijit
    }
    final idx27 = _nak27FromLon(norm);
    return idx27 >= 21 ? idx27 + 1 : idx27;
  }

  static Map<int, List<Planet>> _mapTransits28(VedicChart? transitChart) {
    final map = <int, List<Planet>>{};
    if (transitChart == null) return map;
    for (final entry in transitChart.planets.entries) {
      map.putIfAbsent(_nak28FromLon(entry.value.longitude), () => []).add(entry.key);
    }
    return map;
  }

  static Map<int, List<Planet>> _mapTransits27(VedicChart? transitChart) {
    final map = <int, List<Planet>>{};
    if (transitChart == null) return map;
    for (final entry in transitChart.planets.entries) {
      map.putIfAbsent(_nak27FromLon(entry.value.longitude), () => []).add(entry.key);
    }
    return map;
  }

  /// Calculates the 28-nakshatra Kota (Fortress) Chakra from Janma Nakshatra.
  KotaChakraResult calculateKota(
    VedicChart natalChart, {
    VedicChart? transitChart,
  }) {
    final moonLon = natalChart.planets[Planet.moon]?.longitude ?? 0.0;
    final janmaIdx28 = _nak28FromLon(moonLon);
    final moonRashi = Rashi.values[(((moonLon % 360) + 360) % 360) ~/ 30];
    final kotaLord = moonRashi.lord;
    final transitMap = _mapTransits28(transitChart);

    const zoneSpecs = [
      ('Stambha (Pillar)', 4, 'Innermost core — health & crisis sensitivity'),
      ('Madhya (Interior)', 8, 'Fort interior — personal stability'),
      ('Prakara (Wall)', 8, 'Protective boundary — buffers & resilience'),
      ('Bahya (Exterior)', 8, 'Outer moat — external pressures & gains'),
    ];
    const dirs = ['East', 'South', 'West', 'North'];
    const malefics = {Planet.saturn, Planet.mars, Planet.meanNode, Planet.ketu};

    final entries = <KotaZoneEntry>[];
    final vulnerabilities = <String>[];
    var offset = 0;

    for (final spec in zoneSpecs) {
      for (var i = 0; i < spec.$2; i++) {
        final idx = (janmaIdx28 + offset) % 28;
        final nak = kKotaNakshatras28[idx];
        final transits = transitMap[idx] ?? const <Planet>[];
        if (spec.$1.startsWith('Stambha')) {
          for (final p in transits) {
            if (malefics.contains(p)) {
              vulnerabilities.add(
                '${p.displayName} transiting Stambha ($nak) — caution advised',
              );
            }
          }
        }
        entries.add(
          KotaZoneEntry(
            zone: spec.$1,
            nakshatra: nak,
            direction: dirs[i % 4],
            significance: spec.$3,
            transitingPlanets: transits,
          ),
        );
        offset++;
      }
    }

    return KotaChakraResult(
      janmaNakshatra: kKotaNakshatras28[janmaIdx28],
      kotaLord: kotaLord,
      entries: entries,
      vulnerabilities: vulnerabilities,
    );
  }

  /// Calculates Sanghatta Chakra clash/harmony relations from Janma Nakshatra.
  List<SanghattaPair> calculateSanghatta(
    VedicChart natalChart, {
    VedicChart? transitChart,
  }) {
    final moonLon = natalChart.planets[Planet.moon]?.longitude ?? 0.0;
    final janmaIdx = _nak27FromLon(moonLon);
    final transitMap = _mapTransits27(transitChart);
    const clashDistances = {10, 16, 18, 22, 23, 25, 27};
    const strongDistances = {1, 2, 4, 6, 8, 9, 11, 13, 15, 17, 20, 24, 26};

    return List.generate(27, (i) {
      final dist = ((i - janmaIdx + 27) % 27) + 1;
      final isClash = clashDistances.contains(dist);
      final isSupport = strongDistances.contains(dist);
      final relation = isClash
          ? 'Sanghatta (Sensitive)'
          : isSupport
          ? 'Supportive'
          : 'Neutral';
      final impact = switch (dist) {
        1 => 'Janma (Self)',
        10 => 'Karma (Work pressure)',
        16 => 'Sanghatta (Conflict/injury watch)',
        18 => 'Samudayika (Collective clash)',
        22 => 'Vainashika (High sensitivity)',
        23 => 'Manasa (Mental strain)',
        25 => 'Adhana (Conception/root stress)',
        27 => 'Abhisheka (Culmination/completion)',
        _ => isSupport ? 'Favorable flow' : 'Moderate / mixed',
      };
      return SanghattaPair(
        nakshatra: _kNakshatras27[i],
        distance: dist,
        relation: relation,
        impact: impact,
        isSensitive: isClash,
        transitingPlanets: transitMap[i] ?? const <Planet>[],
      );
    });
  }

  /// Calculates the 9-sector Kurma (Tortoise) Chakra mapping 27 nakshatras and
  /// 12 rashis to compass directions.
  List<KurmaSector> calculateKurma({VedicChart? transitChart}) {
    final transitMap = _mapTransits27(transitChart);
    const specs = [
      ('Center (Madhya)', 'Back / Core', [0, 1, 2], [Rashi.aries, Rashi.taurus, Rashi.gemini]),
      ('East (Purva)', 'Face', [3, 4, 5], [Rashi.cancer]),
      ('South-East (Agni)', 'Right Forefoot', [6, 7, 8], [Rashi.leo, Rashi.virgo]),
      ('South (Dakshina)', 'Right Flank', [9, 10, 11], [Rashi.libra]),
      ('South-West (Nairitya)', 'Right Hindfoot', [12, 13, 14], [Rashi.scorpio, Rashi.sagittarius]),
      ('West (Pashchima)', 'Tail', [15, 16, 17], [Rashi.capricorn]),
      ('North-West (Vayu)', 'Left Hindfoot', [18, 19, 20], [Rashi.aquarius, Rashi.pisces]),
      ('North (Uttara)', 'Left Flank', [21, 22, 23], [Rashi.capricorn, Rashi.aquarius]),
      ('North-East (Ishana)', 'Left Forefoot', [24, 25, 26], [Rashi.pisces, Rashi.aries]),
    ];

    return specs.map((s) {
      final planets = <Planet>{};
      for (final idx in s.$3) {
        planets.addAll(transitMap[idx] ?? const []);
      }
      return KurmaSector(
        direction: s.$1,
        bodyPart: s.$2,
        nakshatras: s.$3.map((i) => _kNakshatras27[i]).toList(),
        rashis: s.$4,
        transitingPlanets: planets.toList(),
      );
    }).toList();
  }

  /// Scans [start]..[end] at [stepDays] resolution and returns dates when any
  /// planet in [planets] enters the innermost Kota Stambha (Pillar) nakshatras.
  Future<List<ChakraTransitHit>> findKotaStambhaHits({
    required VedicChart natalChart,
    required EphemerisService ephemeris,
    required GeographicLocation location,
    required DateTime start,
    required DateTime end,
    List<Planet> planets = const [
      Planet.saturn,
      Planet.mars,
      Planet.jupiter,
      Planet.meanNode,
      Planet.ketu,
    ],
    int stepDays = 5,
    CalculationFlags? flags,
  }) async {
    final effectiveFlags = flags ?? CalculationFlags.defaultFlags();
    final moonLon = natalChart.planets[Planet.moon]?.longitude ?? 0.0;
    final janmaIdx28 = _nak28FromLon(moonLon);
    final stambhaSet = {
      for (var i = 0; i < 4; i++) (janmaIdx28 + i) % 28,
    };

    final hits = <ChakraTransitHit>[];
    final activeNow = <Planet, int>{};
    var cursor = start;

    while (!cursor.isAfter(end)) {
      for (final p in planets) {
        final pos = await ephemeris.calculatePlanetPosition(
          planet: p,
          dateTime: cursor,
          location: location,
          flags: effectiveFlags,
        );
        final nakIdx = _nak28FromLon(pos.longitude);
        if (stambhaSet.contains(nakIdx)) {
          if (activeNow[p] != nakIdx) {
            activeNow[p] = nakIdx;
            hits.add(
              ChakraTransitHit(
                date: cursor,
                planet: p,
                nakshatra: kKotaNakshatras28[nakIdx],
                zone: 'Stambha (Pillar)',
              ),
            );
          }
        } else {
          activeNow.remove(p);
        }
      }
      cursor = cursor.add(Duration(days: stepDays));
    }

    return hits;
  }
}
