import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/models/vedic_chart.dart';

/// Ghaat (inauspicious) Chakra elements based on natal Moon Rashi.
class GhaatChakra {
  const GhaatChakra({
    required this.moonRashi,
    required this.ghaatDay,
    required this.ghaatTithiNumbers,
    required this.ghaatTithiGroup,
    required this.ghaatNakshatra,
    required this.ghaatYoga,
    required this.ghaatKarana,
    required this.ghaatMonth,
    required this.ghaatPrahara,
    required this.ghaatRashi,
    required this.ghaatLagna,
    required this.ghaatPlanets,
  });

  final Rashi moonRashi;
  final String ghaatDay;
  final List<int> ghaatTithiNumbers;
  final String ghaatTithiGroup;
  final String ghaatNakshatra;
  final String ghaatYoga;
  final String ghaatKarana;
  final String ghaatMonth;
  final int ghaatPrahara;
  final Rashi ghaatRashi;
  final Rashi ghaatLagna;
  final List<Planet> ghaatPlanets;
}

/// Favourable (Anukool) points derived from the natal chart & Moon Rashi.
class AnukoolBindu {
  const AnukoolBindu({
    required this.luckyNumber,
    required this.goodNumbers,
    required this.inauspiciousNumbers,
    required this.luckyYears,
    required this.luckyDays,
    required this.beneficPlanets,
    required this.friendlySigns,
    required this.favourableLagnas,
    required this.luckyMetal,
    required this.luckyStone,
  });

  final int luckyNumber;
  final List<int> goodNumbers;
  final List<int> inauspiciousNumbers;
  final List<int> luckyYears;
  final List<String> luckyDays;
  final List<Planet> beneficPlanets;
  final List<Rashi> friendlySigns;
  final List<Rashi> favourableLagnas;
  final String luckyMetal;
  final String luckyStone;
}

/// Combined Ghaat Chakra and Anukool Bindu report.
class GhaatAndAnukoolReport {
  const GhaatAndAnukoolReport({
    required this.ghaatChakra,
    required this.anukoolBindu,
  });

  final GhaatChakra ghaatChakra;
  final AnukoolBindu anukoolBindu;
}

/// Service for Ghaat Chakra and Anukool Bindu calculations.
class GhaatChakraService {
  const GhaatChakraService();

  static const _ghaatTable = <Rashi, Map<String, dynamic>>{
    Rashi.aries: {
      'day': 'Sunday',
      'tithis': [1, 6, 11],
      'tithiGroup': 'Nanda',
      'nakshatra': 'Magha',
      'yoga': 'Vishkumbha',
      'karana': 'Bava',
      'month': 'Kartika',
      'prahara': 1,
      'rashi': Rashi.aries,
      'lagna': Rashi.aries,
      'planets': [Planet.sun],
    },
    Rashi.taurus: {
      'day': 'Saturday',
      'tithis': [5, 10, 15],
      'tithiGroup': 'Purna',
      'nakshatra': 'Hasta',
      'yoga': 'Vyaghata',
      'karana': 'Taitila',
      'month': 'Margashirsha',
      'prahara': 4,
      'rashi': Rashi.virgo,
      'lagna': Rashi.taurus,
      'planets': [Planet.saturn],
    },
    Rashi.gemini: {
      'day': 'Monday',
      'tithis': [2, 7, 12],
      'tithiGroup': 'Bhadra',
      'nakshatra': 'Swati',
      'yoga': 'Vajra',
      'karana': 'Garaja',
      'month': 'Ashadha',
      'prahara': 2,
      'rashi': Rashi.aquarius,
      'lagna': Rashi.gemini,
      'planets': [Planet.moon],
    },
    Rashi.cancer: {
      'day': 'Wednesday',
      'tithis': [2, 7, 12],
      'tithiGroup': 'Bhadra',
      'nakshatra': 'Anuradha',
      'yoga': 'Parigha',
      'karana': 'Vanija',
      'month': 'Pausha',
      'prahara': 3,
      'rashi': Rashi.leo,
      'lagna': Rashi.cancer,
      'planets': [Planet.mercury],
    },
    Rashi.leo: {
      'day': 'Saturday',
      'tithis': [3, 8, 13],
      'tithiGroup': 'Jaya',
      'nakshatra': 'Mula',
      'yoga': 'Atiganda',
      'karana': 'Vishti',
      'month': 'Jyeshtha',
      'prahara': 1,
      'rashi': Rashi.capricorn,
      'lagna': Rashi.leo,
      'planets': [Planet.saturn],
    },
    Rashi.virgo: {
      'day': 'Saturday',
      'tithis': [5, 10, 15],
      'tithiGroup': 'Purna',
      'nakshatra': 'Shravana',
      'yoga': 'Vaidhriti',
      'karana': 'Balava',
      'month': 'Bhadrapada',
      'prahara': 4,
      'rashi': Rashi.pisces,
      'lagna': Rashi.virgo,
      'planets': [Planet.saturn],
    },
    Rashi.libra: {
      'day': 'Thursday',
      'tithis': [4, 9, 14],
      'tithiGroup': 'Rikta',
      'nakshatra': 'Shatabhisha',
      'yoga': 'Vyatipata',
      'karana': 'Kaulava',
      'month': 'Magha',
      'prahara': 2,
      'rashi': Rashi.sagittarius,
      'lagna': Rashi.libra,
      'planets': [Planet.jupiter],
    },
    Rashi.scorpio: {
      'day': 'Friday',
      'tithis': [1, 6, 11],
      'tithiGroup': 'Nanda',
      'nakshatra': 'Revati',
      'yoga': 'Shula',
      'karana': 'Gara',
      'month': 'Vaishakha',
      'prahara': 3,
      'rashi': Rashi.taurus,
      'lagna': Rashi.scorpio,
      'planets': [Planet.venus],
    },
    Rashi.sagittarius: {
      'day': 'Friday',
      'tithis': [3, 8, 13],
      'tithiGroup': 'Jaya',
      'nakshatra': 'Ashwini',
      'yoga': 'Ganda',
      'karana': 'Bava',
      'month': 'Shravana',
      'prahara': 1,
      'rashi': Rashi.libra,
      'lagna': Rashi.sagittarius,
      'planets': [Planet.venus],
    },
    Rashi.capricorn: {
      'day': 'Tuesday',
      'tithis': [4, 9, 14],
      'tithiGroup': 'Rikta',
      'nakshatra': 'Rohini',
      'yoga': 'Atiganda',
      'karana': 'Shakuni',
      'month': 'Ashwin',
      'prahara': 4,
      'rashi': Rashi.leo,
      'lagna': Rashi.capricorn,
      'planets': [Planet.mars],
    },
    Rashi.aquarius: {
      'day': 'Tuesday',
      'tithis': [3, 8, 13],
      'tithiGroup': 'Jaya',
      'nakshatra': 'Ardra',
      'yoga': 'Vyaghata',
      'karana': 'Kimstughna',
      'month': 'Chaitra',
      'prahara': 3,
      'rashi': Rashi.sagittarius,
      'lagna': Rashi.virgo,
      'planets': [Planet.moon, Planet.mars, Planet.sun],
    },
    Rashi.pisces: {
      'day': 'Friday',
      'tithis': [5, 10, 15],
      'tithiGroup': 'Purna',
      'nakshatra': 'Ashlesha',
      'yoga': 'Vishkumbha',
      'karana': 'Chatushpada',
      'month': 'Phalguna',
      'prahara': 2,
      'rashi': Rashi.aquarius,
      'lagna': Rashi.pisces,
      'planets': [Planet.venus],
    },
  };

  /// Computes [GhaatChakra] and [AnukoolBindu] from [chart].
  GhaatAndAnukoolReport calculate({required VedicChart chart}) {
    final moonLon = chart.getPlanet(Planet.moon)?.longitude ?? 0.0;
    final moonRashi = Rashi.fromLongitude(moonLon);
    final row = _ghaatTable[moonRashi]!;

    final ghaat = GhaatChakra(
      moonRashi: moonRashi,
      ghaatDay: row['day'] as String,
      ghaatTithiNumbers: row['tithis'] as List<int>,
      ghaatTithiGroup: row['tithiGroup'] as String,
      ghaatNakshatra: row['nakshatra'] as String,
      ghaatYoga: row['yoga'] as String,
      ghaatKarana: row['karana'] as String,
      ghaatMonth: row['month'] as String,
      ghaatPrahara: row['prahara'] as int,
      ghaatRashi: row['rashi'] as Rashi,
      ghaatLagna: row['lagna'] as Rashi,
      ghaatPlanets: row['planets'] as List<Planet>,
    );

    final lagna = Rashi.fromLongitude(chart.ascendant);
    final lagnaLord = lagna.lord;
    final trine5Lord = Rashi.values[(lagna.index + 4) % 12].lord;
    final trine9Lord = Rashi.values[(lagna.index + 8) % 12].lord;

    final beneficPlanets = <Planet>{lagnaLord, trine5Lord, trine9Lord}.toList();
    final luckyDays = beneficPlanets.map(_dayForPlanet).toSet().toList();
    final friendlySigns = <Rashi>[
      lagna,
      Rashi.values[(lagna.index + 4) % 12],
      Rashi.values[(lagna.index + 8) % 12],
    ];
    final favourableLagnas = <Rashi>[
      Rashi.values[(moonRashi.index + 2) % 12],
      Rashi.values[(moonRashi.index + 6) % 12],
      Rashi.values[(moonRashi.index + 9) % 12],
      Rashi.values[(moonRashi.index + 11) % 12],
    ];

    final luckyNum = _numberForPlanet(moonRashi.lord);
    final goodNums = _goodNumbersFor(luckyNum);
    final badNums = [
      1,
      2,
      3,
      4,
      5,
      6,
      7,
      8,
      9,
    ].where((n) => !goodNums.contains(n) && n != luckyNum).take(2).toList();
    final luckyYears = [for (int k = 1; k <= 5; k++) luckyNum + 9 * k];

    final anukool = AnukoolBindu(
      luckyNumber: luckyNum,
      goodNumbers: goodNums,
      inauspiciousNumbers: badNums,
      luckyYears: luckyYears,
      luckyDays: luckyDays,
      beneficPlanets: beneficPlanets,
      friendlySigns: friendlySigns,
      favourableLagnas: favourableLagnas,
      luckyMetal: _metalForPlanet(moonRashi.lord),
      luckyStone: _stoneForPlanet(moonRashi.lord),
    );

    return GhaatAndAnukoolReport(ghaatChakra: ghaat, anukoolBindu: anukool);
  }

  static String _dayForPlanet(Planet p) => switch (p) {
    Planet.sun => 'Sunday',
    Planet.moon => 'Monday',
    Planet.mars => 'Tuesday',
    Planet.mercury => 'Wednesday',
    Planet.jupiter => 'Thursday',
    Planet.venus => 'Friday',
    Planet.saturn => 'Saturday',
    _ => 'Sunday',
  };

  static int _numberForPlanet(Planet p) => switch (p) {
    Planet.sun => 1,
    Planet.moon => 2,
    Planet.jupiter => 3,
    Planet.meanNode => 4,
    Planet.mercury => 5,
    Planet.venus => 6,
    Planet.ketu => 7,
    Planet.saturn => 8,
    Planet.mars => 9,
    _ => 1,
  };

  static List<int> _goodNumbersFor(int n) => switch (n) {
    1 || 4 => [1, 2, 3, 9],
    2 || 7 => [1, 2, 5, 7],
    3 => [1, 2, 3, 9],
    5 => [1, 5, 6],
    6 => [1, 3, 7, 9],
    8 => [1, 3, 5, 6],
    9 => [1, 2, 3, 9],
    _ => [1, 3, 5, 9],
  };

  static String _metalForPlanet(Planet p) => switch (p) {
    Planet.sun => 'Gold / Copper',
    Planet.moon => 'Silver',
    Planet.mars => 'Copper',
    Planet.mercury => 'Bronze / Gold',
    Planet.jupiter => 'Gold',
    Planet.venus => 'Silver / Platinum',
    Planet.saturn => 'Iron / Panchdhatu',
    _ => 'Gold',
  };

  static String _stoneForPlanet(Planet p) => switch (p) {
    Planet.sun => 'Ruby (Manikya)',
    Planet.moon => 'Pearl (Moti)',
    Planet.mars => 'Red Coral (Moonga)',
    Planet.mercury => 'Emerald (Panna)',
    Planet.jupiter => 'Yellow Sapphire (Pukhraj)',
    Planet.venus => 'Diamond / White Sapphire',
    Planet.saturn => 'Blue Sapphire (Neelam)',
    _ => 'Ruby (Manikya)',
  };
}
