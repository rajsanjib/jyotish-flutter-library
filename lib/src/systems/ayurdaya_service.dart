import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/vedic_chart.dart';

/// Longevity (Ayurdaya) calculation result across the three classical Parashari
/// methods: Pindayu, Nisargayu, and Amsayu (BPHS Ch. 44).
class AyurdayaResult {
  const AyurdayaResult({
    required this.pindayuYears,
    required this.nisargayuYears,
    required this.amsayuYears,
    required this.averageYears,
    required this.planetContributions,
    required this.category,
  });

  final double pindayuYears;
  final double nisargayuYears;
  final double amsayuYears;
  final double averageYears;
  final Map<Planet, double> planetContributions;

  /// Classical longevity span (`Alpayu` < 32, `Madhyayu` 32–70, `Purnayu` > 70).
  final String category;
}

/// Service for computing classical Parashari longevity (Ayurdaya).
class AyurdayaService {
  const AyurdayaService();

  // Pindayu maximum years per planet (Sun..Saturn).
  static const _pindayuMax = <Planet, double>{
    Planet.sun: 19.0,
    Planet.moon: 25.0,
    Planet.mars: 15.0,
    Planet.mercury: 12.0,
    Planet.jupiter: 15.0,
    Planet.venus: 21.0,
    Planet.saturn: 20.0,
  };

  // Nisargayu maximum years per planet (Sun..Saturn).
  static const _nisargayuMax = <Planet, double>{
    Planet.sun: 20.0,
    Planet.moon: 1.0,
    Planet.mars: 2.0,
    Planet.mercury: 9.0,
    Planet.jupiter: 18.0,
    Planet.venus: 20.0,
    Planet.saturn: 50.0,
  };

  // Deep exaltation longitudes (in degrees 0..360) for Pindayu/Nisargayu arc.
  static const _exaltationDeg = <Planet, double>{
    Planet.sun: 10.0, // Aries 10°
    Planet.moon: 33.0, // Taurus 3°
    Planet.mars: 298.0, // Capricorn 28°
    Planet.mercury: 165.0, // Virgo 15°
    Planet.jupiter: 95.0, // Cancer 5°
    Planet.venus: 357.0, // Pisces 27°
    Planet.saturn: 200.0, // Libra 20°
  };

  /// Computes Pindayu, Nisargayu, and Amsayu longevity for [chart].
  AyurdayaResult calculate(VedicChart chart) {
    var pindayu = 0.0;
    var nisargayu = 0.0;
    var amsayu = 0.0;
    final contributions = <Planet, double>{};

    for (final planet in Planet.traditionalPlanets) {
      final info = chart.planets[planet];
      if (info == null) continue;

      final lon = info.longitude;
      final exalt = _exaltationDeg[planet]!;
      // Distance from deep debilitation (exalt + 180°), scaled 0..1 at exaltation.
      final debil = (exalt + 180.0) % 360.0;
      var arcFromDebil = (lon - debil + 360.0) % 360.0;
      if (arcFromDebil > 180.0) arcFromDebil = 360.0 - arcFromDebil;
      final factor = (arcFromDebil / 180.0).clamp(0.0, 1.0);
      // Classical Pindayu/Nisargayu gives 1/2 at debilitation, full at exaltation.
      final ratio = 0.5 + 0.5 * factor;

      final pVal = _pindayuMax[planet]! * ratio;
      final nVal = _nisargayuMax[planet]! * ratio;
      // Amsayu: each Navamsha (3°20') contributes 1 year; 12 signs -> up to 108/12=9 per sign,
      // classically (longitude in degrees / 30) * 12? Specifically BPHS: (lon in deg) * 108 / 360
      // per sign-cycle = (lon % 30) / 3.333... or total navamshas mod 12.
      final navamshasInSign = (lon % 30.0) / (30.0 / 9.0);
      final aVal = navamshasInSign + 1.0; // 1..10 years per planet

      pindayu += pVal;
      nisargayu += nVal;
      amsayu += aVal;
      contributions[planet] = pVal;
    }

    // Add Lagna contribution to Amsayu (navamshas elapsed in Lagna sign).
    final lagnaNav = (chart.houses.ascendant % 30.0) / (30.0 / 9.0);
    amsayu += lagnaNav + 1.0;

    final average = (pindayu + nisargayu + amsayu) / 3.0;
    final category = average < 32.0
        ? 'Alpayu'
        : (average <= 70.0 ? 'Madhyayu' : 'Purnayu');

    return AyurdayaResult(
      pindayuYears: pindayu,
      nisargayuYears: nisargayu,
      amsayuYears: amsayu,
      averageYears: average,
      planetContributions: contributions,
      category: category,
    );
  }
}
