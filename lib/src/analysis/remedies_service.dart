import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/models/vedic_chart.dart';

/// Gemstone recommendation for Life (1st), Punya (5th), or Bhagya (9th) lord.
class GemstoneRecommendation {
  const GemstoneRecommendation({
    required this.category,
    required this.planet,
    required this.gemstoneName,
    required this.minimumRatti,
    required this.metal,
    required this.finger,
    required this.mantra,
  });

  final String category; // 'Life Stone', 'Punya Stone', 'Bhagya Stone'
  final Planet planet;
  final String gemstoneName;
  final double minimumRatti;
  final String metal;
  final String finger;
  final String mantra;
}

/// Jadi (herbal root), Rudraksha, and Yantra recommendation for the weakest/afflicted planet.
class RemedialReport {
  const RemedialReport({
    required this.lifeStone,
    required this.punyaStone,
    required this.bhagyaStone,
    required this.remedialPlanet,
    required this.jadiName,
    required this.rudrakshaMukhi,
    required this.rudrakshaName,
    required this.yantraName,
    required this.beejMantra,
    required this.charityItems,
  });

  final GemstoneRecommendation lifeStone;
  final GemstoneRecommendation punyaStone;
  final GemstoneRecommendation bhagyaStone;
  final Planet remedialPlanet;
  final String jadiName;
  final int rudrakshaMukhi;
  final String rudrakshaName;
  final String yantraName;
  final String beejMantra;
  final List<String> charityItems;
}

/// Service for Vedic remedial calculations (Gemstones, Jadi, Rudraksha, Yantra).
class RemediesService {
  const RemediesService();

  /// Generates Gemstone, Jadi, Rudraksha, and Yantra recommendations from [chart].
  RemedialReport calculate({required VedicChart chart}) {
    final lagna = Rashi.fromLongitude(chart.ascendant);
    final lord1 = lagna.lord;
    final lord5 = Rashi.values[(lagna.index + 4) % 12].lord;
    final lord9 = Rashi.values[(lagna.index + 8) % 12].lord;

    // Pick remedial planet: debilitated/dusthana lord or 1st/8th afflicted planet
    final remedialPlanet = _selectRemedialPlanet(chart, lord1);
    final rem = _remedialTable[remedialPlanet]!;

    return RemedialReport(
      lifeStone: _gemFor('Life Stone', lord1, 1.5),
      punyaStone: _gemFor('Punya Stone', lord5, 2.0),
      bhagyaStone: _gemFor('Bhagya Stone', lord9, 1.0),
      remedialPlanet: remedialPlanet,
      jadiName: rem['jadi'] as String,
      rudrakshaMukhi: rem['mukhi'] as int,
      rudrakshaName: rem['rudraksha'] as String,
      yantraName: rem['yantra'] as String,
      beejMantra: rem['mantra'] as String,
      charityItems: rem['charity'] as List<String>,
    );
  }

  static Planet _selectRemedialPlanet(VedicChart chart, Planet lagnaLord) {
    for (final p in [
      Planet.saturn,
      Planet.sun,
      Planet.moon,
      Planet.mars,
      Planet.mercury,
      Planet.jupiter,
      Planet.venus,
    ]) {
      final info = chart.getPlanet(p);
      if (info == null) continue;
      if (info.house == 6 || info.house == 8 || info.house == 12) {
        return p;
      }
    }
    return lagnaLord;
  }

  static GemstoneRecommendation _gemFor(
    String category,
    Planet p,
    double defaultRatti,
  ) {
    final g = _gemTable[p]!;
    return GemstoneRecommendation(
      category: category,
      planet: p,
      gemstoneName: g['name'] as String,
      minimumRatti: defaultRatti,
      metal: g['metal'] as String,
      finger: g['finger'] as String,
      mantra: _remedialTable[p]!['mantra'] as String,
    );
  }

  static const _gemTable = <Planet, Map<String, String>>{
    Planet.sun: {
      'name': 'Ruby (Manikya)',
      'metal': 'Gold / Copper',
      'finger': 'Ring Finger',
    },
    Planet.moon: {
      'name': 'Pearl (Moti)',
      'metal': 'Silver',
      'finger': 'Little Finger',
    },
    Planet.mars: {
      'name': 'Red Coral (Moonga)',
      'metal': 'Gold / Copper',
      'finger': 'Ring Finger',
    },
    Planet.mercury: {
      'name': 'Emerald (Panna)',
      'metal': 'Gold',
      'finger': 'Little Finger',
    },
    Planet.jupiter: {
      'name': 'Yellow Sapphire (Pukhraj)',
      'metal': 'Gold',
      'finger': 'Index Finger',
    },
    Planet.venus: {
      'name': 'Diamond (Heera)',
      'metal': 'Gold / Silver',
      'finger': 'Middle Finger',
    },
    Planet.saturn: {
      'name': 'Blue Sapphire (Neelam)',
      'metal': 'Gold / Panchdhatu',
      'finger': 'Middle Finger',
    },
  };

  static const _remedialTable = <Planet, Map<String, dynamic>>{
    Planet.sun: {
      'jadi': 'Bel Root (Bilva Mool)',
      'mukhi': 1,
      'rudraksha': '1 Mukhi Rudraksha',
      'yantra': 'Surya Yantra',
      'mantra': 'Om Hram Hrim Hraum Sah Suryaya Namah',
      'charity': ['Wheat', 'Jaggery', 'Copper', 'Red Cloth'],
    },
    Planet.moon: {
      'jadi': 'Khirni Root',
      'mukhi': 2,
      'rudraksha': '2 Mukhi Rudraksha',
      'yantra': 'Chandra Yantra',
      'mantra': 'Om Shram Shrim Shraum Sah Chandraya Namah',
      'charity': ['Rice', 'Milk', 'Silver', 'White Cloth'],
    },
    Planet.mars: {
      'jadi': 'Anantamool Root',
      'mukhi': 3,
      'rudraksha': '3 Mukhi Rudraksha',
      'yantra': 'Mangal Yantra',
      'mantra': 'Om Kram Krim Kraum Sah Bhaumaya Namah',
      'charity': ['Red Lentils (Masoor)', 'Red Cloth', 'Jaggery'],
    },
    Planet.mercury: {
      'jadi': 'Vidhara Root',
      'mukhi': 4,
      'rudraksha': '4 Mukhi Rudraksha',
      'yantra': 'Budha Yantra',
      'mantra': 'Om Bram Brim Braum Sah Budhaya Namah',
      'charity': ['Whole Green Moong', 'Green Cloth', 'Bronze'],
    },
    Planet.jupiter: {
      'jadi': 'Banana Root (Kela Jad)',
      'mukhi': 5,
      'rudraksha': '5 Mukhi Rudraksha',
      'yantra': 'Guru Yantra',
      'mantra': 'Om Gram Grim Graum Sah Gurave Namah',
      'charity': ['Chana Dal', 'Turmeric', 'Yellow Cloth', 'Bananas'],
    },
    Planet.venus: {
      'jadi': 'Arand / Sarapunkha Root',
      'mukhi': 6,
      'rudraksha': '6 Mukhi Rudraksha',
      'yantra': 'Shukra Yantra',
      'mantra': 'Om Dram Drim Draum Sah Shukraya Namah',
      'charity': ['Sugar', 'Ghee', 'White Cloth', 'Curd'],
    },
    Planet.saturn: {
      'jadi': 'Dhatura Root',
      'mukhi': 7,
      'rudraksha': '7 Mukhi Rudraksha',
      'yantra': 'Shani Yantra',
      'mantra': 'Om Pram Prim Praum Sah Shanaye Namah',
      'charity': ['Black Sesame', 'Mustard Oil', 'Iron', 'Black Cloth'],
    },
  };
}
