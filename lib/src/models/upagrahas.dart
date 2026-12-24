import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';

/// Types of Upagrahas (sub-planets / sensitive points).
enum UpagrahaType {
  // 5 Solar (Aprakasha) Grahas
  dhooma('Dhooma', 'धूम', true),
  vyatipata('Vyatipata', 'व्यतीपात', true),
  parivesha('Parivesha', 'परिवेष', true),
  indrachapa('Indrachapa', 'इन्द्रचाप', true),
  upaketu('Upaketu', 'उपकेतु', true),

  // 6 Time-based Upagrahas
  gulika('Gulika', 'गुलिक', false),
  mandi('Mandi', 'मान्दि', false),
  kaala('Kaala', 'काल', false),
  mrityu('Mrityu', 'मृत्यु', false),
  arthaPrahara('Artha Prahara', 'अर्थप्रहर', false),
  yamaghantaka('Yamaghantaka', 'यमघण्टक', false);

  const UpagrahaType(this.displayName, this.sanskritName, this.isAprakasha);

  final String displayName;
  final String sanskritName;
  final bool isAprakasha;
}

/// Calculated position of a single Upagraha.
class UpagrahaInfo {
  const UpagrahaInfo({
    required this.type,
    required this.longitude,
    required this.rashi,
    required this.house,
    required this.nakshatra,
    required this.pada,
  });

  final UpagrahaType type;
  final double longitude;
  final Rashi rashi;
  final int house;
  final String nakshatra;
  final int pada;

  double get degreeInSign => longitude % 30.0;

  Map<String, dynamic> toJson() => {
    'type': type.name,
    'name': type.displayName,
    'sanskritName': type.sanskritName,
    'isAprakasha': type.isAprakasha,
    'longitude': longitude,
    'rashi': rashi.name,
    'house': house,
    'nakshatra': nakshatra,
    'pada': pada,
  };
}

/// Classical special points (Sphutas & Bindus) derived from planetary longitudes.
class SpecialPoints {
  const SpecialPoints({
    required this.bhriguBindu,
    required this.yogiSphuta,
    required this.yogiPlanet,
    required this.avayogiSphuta,
    required this.avayogiPlanet,
    required this.sahayogiPlanet,
    required this.beejaSphuta,
    required this.kshetraSphuta,
  });

  /// Bhrigu Bindu: Midpoint from Rahu to Moon (0-360°).
  final double bhriguBindu;

  /// Yogi Sphuta: (Sun + Moon + 93°20') mod 360°.
  final double yogiSphuta;

  /// Nakshatra lord of [yogiSphuta].
  final Planet yogiPlanet;

  /// Avayogi Sphuta: (Yogi Sphuta + 186°40') mod 360°.
  final double avayogiSphuta;

  /// Nakshatra lord of [avayogiSphuta].
  final Planet avayogiPlanet;

  /// Sahayogi (duplicate/associate Yogi): Sign lord of [yogiSphuta].
  final Planet sahayogiPlanet;

  /// Beeja Sphuta: (Sun + Jupiter + Venus) mod 360°.
  final double beejaSphuta;

  /// Kshetra Sphuta: (Moon + Jupiter + Mars) mod 360°.
  final double kshetraSphuta;

  Map<String, dynamic> toJson() => {
    'bhriguBindu': bhriguBindu,
    'bhriguBinduRashi': Rashi.fromLongitude(bhriguBindu).name,
    'yogiSphuta': yogiSphuta,
    'yogiPlanet': yogiPlanet.name,
    'avayogiSphuta': avayogiSphuta,
    'avayogiPlanet': avayogiPlanet.name,
    'sahayogiPlanet': sahayogiPlanet.name,
    'beejaSphuta': beejaSphuta,
    'beejaRashi': Rashi.fromLongitude(beejaSphuta).name,
    'kshetraSphuta': kshetraSphuta,
    'kshetraRashi': Rashi.fromLongitude(kshetraSphuta).name,
  };
}

/// Complete Upagraha and Special Points bundle for a chart.
class UpagrahaResult {
  const UpagrahaResult({required this.upagrahas, required this.specialPoints});

  final Map<UpagrahaType, UpagrahaInfo> upagrahas;
  final SpecialPoints specialPoints;

  UpagrahaInfo? operator [](UpagrahaType type) => upagrahas[type];

  Map<String, dynamic> toJson() => {
    'upagrahas': {
      for (final e in upagrahas.entries) e.key.name: e.value.toJson(),
    },
    'specialPoints': specialPoints.toJson(),
  };
}
