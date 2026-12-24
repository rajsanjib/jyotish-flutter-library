import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/models/vedic_chart.dart';
import 'package:jyotish/src/systems/dasha.dart';

/// Life domain for Shubh Ghadi Dasha-based timing evaluation.
enum ShubhGhadiCategory {
  marriage('Marriage'),
  career('Career'),
  business('Business'),
  houseConstruction('House Construction');

  const ShubhGhadiCategory(this.label);
  final String label;
}

/// Quality rating for a Mahadasha-Antardasha period.
enum ShubhGhadiRating {
  sarvottam('Sarvottam (Excellent)'),
  uttam('Uttam (Very Good)'),
  shubh('Shubh (Auspicious)'),
  madhyam('Madhyam (Moderate)');

  const ShubhGhadiRating(this.label);
  final String label;
}

/// A single evaluated Mahadasha-Antardasha window in the Shubh Ghadi table.
class ShubhGhadiWindow {
  const ShubhGhadiWindow({
    required this.category,
    required this.mahadashaLord,
    required this.antardashaLord,
    required this.startDate,
    required this.endDate,
    required this.rating,
    required this.score,
  });

  final ShubhGhadiCategory category;
  final Planet mahadashaLord;
  final Planet antardashaLord;
  final DateTime startDate;
  final DateTime endDate;
  final ShubhGhadiRating rating;
  final int score;
}

/// Service for computing Brihat-Horoscope style Shubh Ghadi Dasha-scoring
/// tables for Marriage, Career, Business, and House Construction.
class ShubhGhadiService {
  const ShubhGhadiService();

  /// Evaluates all Antardasha windows within [minAgeYears]..[maxAgeYears] from birth
  /// for the given [category].
  List<ShubhGhadiWindow> evaluate({
    required VedicChart chart,
    required DashaResult vimshottariDasha,
    required ShubhGhadiCategory category,
    int minAgeYears = 18,
    int maxAgeYears = 65,
  }) {
    final birth = vimshottariDasha.birthDateTime;
    final minDate = DateTime(birth.year + minAgeYears, birth.month, birth.day);
    final maxDate = DateTime(birth.year + maxAgeYears, birth.month, birth.day);

    final lagna = Rashi.fromLongitude(chart.ascendant);
    final targetHouses = switch (category) {
      ShubhGhadiCategory.marriage => const {2, 7, 11},
      ShubhGhadiCategory.career => const {1, 6, 10, 11},
      ShubhGhadiCategory.business => const {2, 7, 10, 11},
      ShubhGhadiCategory.houseConstruction => const {4, 11, 12},
    };
    final karakas = switch (category) {
      ShubhGhadiCategory.marriage => const {Planet.venus, Planet.jupiter},
      ShubhGhadiCategory.career => const {
        Planet.sun,
        Planet.saturn,
        Planet.mercury,
      },
      ShubhGhadiCategory.business => const {
        Planet.mercury,
        Planet.venus,
        Planet.jupiter,
      },
      ShubhGhadiCategory.houseConstruction => const {
        Planet.mars,
        Planet.moon,
        Planet.venus,
      },
    };

    // Map each planet to houses it rules or occupies
    final planetHouses = <Planet, Set<int>>{};
    for (int h = 1; h <= 12; h++) {
      final lord = Rashi.values[(lagna.index + h - 1) % 12].lord;
      planetHouses.putIfAbsent(lord, () => <int>{}).add(h);
    }
    for (final e in chart.planets.entries) {
      planetHouses.putIfAbsent(e.key, () => <int>{}).add(e.value.house);
    }
    planetHouses
        .putIfAbsent(Planet.meanNode, () => <int>{})
        .add(chart.rahu.house);
    planetHouses
        .putIfAbsent(Planet.ketu, () => <int>{})
        .add(chart.houses.getHouseForLongitude(chart.ketu.longitude));

    int scorePlanet(Planet p) {
      var s = 0;
      final hs = planetHouses[p] ?? const <int>{};
      for (final h in hs) {
        if (targetHouses.contains(h)) s += 2;
      }
      if (karakas.contains(p)) s += 1;
      if (const {Planet.jupiter, Planet.venus, Planet.mercury}.contains(p)) {
        s += 1;
      }
      return s;
    }

    final windows = <ShubhGhadiWindow>[];
    for (final md in vimshottariDasha.allMahadashas) {
      for (final ad in md.subPeriods) {
        if (ad.endDate.isBefore(minDate) || ad.startDate.isAfter(maxDate)) {
          continue;
        }
        if (md.lord == null || ad.lord == null) continue;
        final mdLord = md.lord!;
        final adLord = ad.lord!;
        final totalScore = scorePlanet(mdLord) + scorePlanet(adLord);
        if (totalScore < 2) continue;

        final rating = totalScore >= 7
            ? ShubhGhadiRating.sarvottam
            : (totalScore >= 5
                  ? ShubhGhadiRating.uttam
                  : (totalScore >= 3
                        ? ShubhGhadiRating.shubh
                        : ShubhGhadiRating.madhyam));

        windows.add(
          ShubhGhadiWindow(
            category: category,
            mahadashaLord: mdLord,
            antardashaLord: adLord,
            startDate: ad.startDate,
            endDate: ad.endDate,
            rating: rating,
            score: totalScore,
          ),
        );
      }
    }

    return windows;
  }
}
