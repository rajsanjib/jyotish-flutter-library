import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/models/vedic_chart.dart';

/// Represents a single classical sensitive mathematical point (Sphuta).
class SphutaPoint {
  const SphutaPoint({
    required this.name,
    required this.longitude,
    required this.category,
    required this.description,
  });

  final String name;
  final double longitude;
  final String category;
  final String description;

  /// Normalized longitude in `[0, 360)`.
  double get normalizedLongitude => ((longitude % 360) + 360) % 360;

  /// Zero-based zodiac sign index (0 = Aries .. 11 = Pisces).
  int get signIndex => normalizedLongitude ~/ 30;

  /// Degrees within the sign `[0, 30)`.
  double get degreeInSign => normalizedLongitude % 30;

  /// Zodiac sign enum.
  Rashi get rashi => Rashi.values[signIndex];

  /// Formatted degree-minute-second string within the sign.
  String get formattedDegree {
    final d = degreeInSign.floor();
    final minFloat = (degreeInSign - d) * 60;
    final m = minFloat.floor();
    final s = ((minFloat - m) * 60).floor();
    return "$d° ${m.toString().padLeft(2, '0')}' ${s.toString().padLeft(2, '0')}\"";
  }

  /// Nakshatra name (0 = Ashwini .. 26 = Revati).
  String get nakshatraName {
    const names = [
      'Ashwini', 'Bharani', 'Krittika', 'Rohini', 'Mrigashira', 'Ardra',
      'Punarvasu', 'Pushya', 'Ashlesha', 'Magha', 'Purva Phalguni',
      'Uttara Phalguni', 'Hasta', 'Chitra', 'Swati', 'Vishakha', 'Anuradha',
      'Jyeshtha', 'Moola', 'Purva Ashadha', 'Uttara Ashadha', 'Shravana',
      'Dhanishta', 'Shatabhisha', 'Purva Bhadrapada', 'Uttara Bhadrapada',
      'Revati',
    ];
    final idx = (normalizedLongitude / (360.0 / 27.0)).floor().clamp(0, 26);
    return names[idx];
  }

  /// Pada within the nakshatra (1..4).
  int get pada =>
      ((normalizedLongitude % (360.0 / 27.0)) / (360.0 / 108.0))
          .floor()
          .clamp(0, 3) +
      1;
}

/// Complete Sphuta report for a natal chart.
class SphutaReport {
  const SphutaReport({
    required this.points,
    required this.houseSphutas,
    required this.prarabdhaGraha,
    required this.prarabdhaNote,
    required this.usedExactGulika,
  });

  final List<SphutaPoint> points;
  final List<SphutaPoint> houseSphutas;
  final Planet prarabdhaGraha;
  final String prarabdhaNote;
  final bool usedExactGulika;
}

/// Computes classical Vedic Sphutas including Beeja, Kshetra, Bhrigu Bindu,
/// Vivaha, Putra, Trisphuta, Chatusphuta, Panchasphuta, Prana, Deha, Mrityu,
/// all 12 House Sphutas, and the Prarabdha Graha.
class SphutaService {
  const SphutaService();

  static double _norm(double v) => ((v % 360) + 360) % 360;

  /// Calculates all classical Sphutas for [chart].
  ///
  /// Supply [gulikaLongitude] (e.g. from `UpagrahaService`) for exact
  /// Trisphuta / Chatusphuta / Panchasphuta / Prana / Deha / Mrityu values.
  SphutaReport calculate(VedicChart chart, {double? gulikaLongitude}) {
    double lon(Planet p) => chart.planets[p]?.longitude ?? 0.0;

    final lagna = _norm(chart.ascendant);
    final sun = _norm(lon(Planet.sun));
    final moon = _norm(lon(Planet.moon));
    final mars = _norm(lon(Planet.mars));
    final jupiter = _norm(lon(Planet.jupiter));
    final venus = _norm(lon(Planet.venus));
    final saturn = _norm(lon(Planet.saturn));
    final rahu = _norm(chart.rahu.longitude);
    final hasExactGulika = gulikaLongitude != null;
    final gulika = _norm(gulikaLongitude ?? (lagna + 150.0));

    final beeja = _norm(sun + venus + jupiter);
    final kshetra = _norm(moon + mars + jupiter);
    final bhriguBindu = _norm((moon + rahu) / 2.0);
    final trisphuta = _norm(lagna + moon + gulika);
    final chatusphuta = _norm(trisphuta + sun);
    final panchasphuta = _norm(chatusphuta + rahu);
    final prana = _norm(lagna * 5 + gulika);
    final deha = _norm(moon * 8 + gulika);
    final mrityu = _norm(gulika * 7 + sun);
    final vivaha = _norm(lagna + venus + _norm(lagna + 180));
    final putra = _norm(lagna + jupiter + _norm(lagna + 120));

    final points = [
      SphutaPoint(
        name: 'Beeja Sphuta',
        longitude: beeja,
        category: 'Fertility & Progeny',
        description: 'Sun + Venus + Jupiter; vitality / male fertility indicator',
      ),
      SphutaPoint(
        name: 'Kshetra Sphuta',
        longitude: kshetra,
        category: 'Fertility & Progeny',
        description: 'Moon + Mars + Jupiter; receptivity / female fertility indicator',
      ),
      SphutaPoint(
        name: 'Bhrigu Bindu',
        longitude: bhriguBindu,
        category: 'Destiny & Transits',
        description: 'Midpoint of Moon and Rahu; sensitive transit trigger',
      ),
      SphutaPoint(
        name: 'Vivaha Sphuta',
        longitude: vivaha,
        category: 'Marriage',
        description: 'Lagna + Venus + 7th cusp; marriage timing sensitive point',
      ),
      SphutaPoint(
        name: 'Putra Sphuta',
        longitude: putra,
        category: 'Fertility & Progeny',
        description: 'Lagna + Jupiter + 5th cusp; progeny timing trigger',
      ),
      SphutaPoint(
        name: 'Trisphuta',
        longitude: trisphuta,
        category: 'Longevity & Health',
        description: 'Lagna + Moon + Gulika; vitality & Prashna trigger',
      ),
      SphutaPoint(
        name: 'Chatusphuta',
        longitude: chatusphuta,
        category: 'Longevity & Health',
        description: 'Trisphuta + Sun; core vitality sensitive point',
      ),
      SphutaPoint(
        name: 'Panchasphuta',
        longitude: panchasphuta,
        category: 'Longevity & Health',
        description: 'Chatusphuta + Rahu; karmic obstruction check',
      ),
      SphutaPoint(
        name: 'Prana Sphuta',
        longitude: prana,
        category: 'Longevity & Health',
        description: '5 × Lagna + Gulika; vital breath indicator',
      ),
      SphutaPoint(
        name: 'Deha Sphuta',
        longitude: deha,
        category: 'Longevity & Health',
        description: '8 × Moon + Gulika; physical constitution indicator',
      ),
      SphutaPoint(
        name: 'Mrityu Sphuta',
        longitude: mrityu,
        category: 'Longevity & Health',
        description: '7 × Gulika + Sun; health sensitivity indicator',
      ),
    ];

    final houseSphutas = List.generate(12, (i) {
      final hLon = _norm(lagna + i * 30.0);
      return SphutaPoint(
        name: 'House ${i + 1} Sphuta',
        longitude: hLon,
        category: 'Houses',
        description: 'Sensitive longitude for Bhava ${i + 1}',
      );
    });

    const classical = [
      Planet.sun,
      Planet.moon,
      Planet.mars,
      Planet.mercury,
      Planet.jupiter,
      Planet.venus,
      Planet.saturn,
    ];
    var topPlanet = Planet.saturn;
    var topDeg = -1.0;
    for (final p in classical) {
      final deg = _norm(lon(p)) % 30;
      if (deg > topDeg) {
        topDeg = deg;
        topPlanet = p;
      }
    }
    final topSign = Rashi.values[_norm(lon(topPlanet)) ~/ 30].name;
    final saturnSign = Rashi.values[saturn ~/ 30].name;

    return SphutaReport(
      points: points,
      houseSphutas: houseSphutas,
      prarabdhaGraha: topPlanet,
      prarabdhaNote:
          '${topPlanet.displayName} leads at ${topDeg.toStringAsFixed(2)}° in $topSign. '
          'Cross-check with Saturn in $saturnSign for pending karmic lessons.',
      usedExactGulika: hasExactGulika,
    );
  }
}
