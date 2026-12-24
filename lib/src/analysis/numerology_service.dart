import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';

/// Complete Ank Jyotish (Vedic/Chaldean Numerology) Report.
class NumerologyReport {
  const NumerologyReport({
    required this.name,
    required this.birthDate,
    required this.mulank,
    required this.bhagyank,
    required this.namank,
    required this.rulingPlanet,
    required this.luckySigns,
    required this.luckyLetters,
    required this.luckyGemstone,
    required this.luckyDays,
    required this.luckyNumbers,
    required this.luckyDirection,
    required this.luckyColor,
    required this.presidingDeity,
    required this.fastingDay,
    required this.luckyDates,
    required this.beejMantra,
  });

  final String name;
  final DateTime birthDate;
  final int mulank; // Radical / Psychic Number (1-9)
  final int bhagyank; // Destiny / Life Path Number (1-9)
  final int namank; // Chaldean Name Number (1-9)
  final Planet rulingPlanet;
  final List<Rashi> luckySigns;
  final List<String> luckyLetters;
  final String luckyGemstone;
  final List<String> luckyDays;
  final List<int> luckyNumbers;
  final String luckyDirection;
  final String luckyColor;
  final String presidingDeity;
  final String fastingDay;
  final List<int> luckyDates;
  final String beejMantra;
}

/// Service for Vedic / Chaldean Numerology (Ank Jyotish) calculations.
class NumerologyService {
  const NumerologyService();

  static const _chaldeanMap = {
    'A': 1,
    'I': 1,
    'J': 1,
    'Q': 1,
    'Y': 1,
    'B': 2,
    'K': 2,
    'R': 2,
    'C': 3,
    'G': 3,
    'L': 3,
    'S': 3,
    'D': 4,
    'M': 4,
    'T': 4,
    'E': 5,
    'H': 5,
    'N': 5,
    'X': 5,
    'U': 6,
    'V': 6,
    'W': 6,
    'O': 7,
    'Z': 7,
    'F': 8,
    'P': 8,
  };

  /// Reduces any positive integer to a single digit 1..9.
  static int reduceToSingleDigit(int n) {
    var x = n.abs();
    while (x > 9) {
      var sum = 0;
      while (x > 0) {
        sum += x % 10;
        x ~/= 10;
      }
      x = sum;
    }
    return x == 0 ? 9 : x;
  }

  /// Calculates [NumerologyReport] from [name] and [birthDate].
  NumerologyReport calculate({
    required String name,
    required DateTime birthDate,
  }) {
    final mulank = reduceToSingleDigit(birthDate.day);
    final bhagyank = reduceToSingleDigit(
      birthDate.day + birthDate.month + _digitSum(birthDate.year),
    );

    var nameSum = 0;
    for (final code in name.toUpperCase().codeUnits) {
      final ch = String.fromCharCode(code);
      nameSum += _chaldeanMap[ch] ?? 0;
    }
    final namank = nameSum > 0 ? reduceToSingleDigit(nameSum) : mulank;

    final profile = _profiles[mulank]!;

    return NumerologyReport(
      name: name,
      birthDate: birthDate,
      mulank: mulank,
      bhagyank: bhagyank,
      namank: namank,
      rulingPlanet: profile['planet'] as Planet,
      luckySigns: profile['signs'] as List<Rashi>,
      luckyLetters: profile['letters'] as List<String>,
      luckyGemstone: profile['gem'] as String,
      luckyDays: profile['days'] as List<String>,
      luckyNumbers: profile['numbers'] as List<int>,
      luckyDirection: profile['direction'] as String,
      luckyColor: profile['color'] as String,
      presidingDeity: profile['deity'] as String,
      fastingDay: profile['fast'] as String,
      luckyDates: profile['dates'] as List<int>,
      beejMantra: profile['mantra'] as String,
    );
  }

  static int _digitSum(int n) {
    var s = 0;
    var x = n.abs();
    while (x > 0) {
      s += x % 10;
      x ~/= 10;
    }
    return s;
  }

  static const _profiles = <int, Map<String, dynamic>>{
    1: {
      'planet': Planet.sun,
      'signs': [Rashi.aries, Rashi.leo],
      'letters': ['A', 'J', 'S'],
      'gem': 'Ruby (Manikya)',
      'days': ['Sunday', 'Monday'],
      'numbers': [1, 4, 7],
      'direction': 'East',
      'color': 'Red / Golden',
      'deity': 'Lord Shiva / Surya',
      'fast': 'Sunday',
      'dates': [1, 2, 4, 7, 10, 11, 13, 16, 19, 20, 22, 25, 28, 29, 31],
      'mantra': 'Om Hram Hrim Hraum Sah Suryaya Namah',
    },
    2: {
      'planet': Planet.moon,
      'signs': [Rashi.cancer, Rashi.taurus],
      'letters': ['B', 'K', 'T'],
      'gem': 'Pearl (Moti)',
      'days': ['Monday', 'Friday'],
      'numbers': [2, 1, 7],
      'direction': 'North-West',
      'color': 'White / Cream',
      'deity': 'Goddess Parvati / Shiva',
      'fast': 'Monday',
      'dates': [1, 2, 4, 7, 10, 11, 16, 19, 20, 25, 28, 29],
      'mantra': 'Om Shram Shrim Shraum Sah Chandraya Namah',
    },
    3: {
      'planet': Planet.jupiter,
      'signs': [Rashi.sagittarius, Rashi.pisces],
      'letters': ['C', 'L', 'U'],
      'gem': 'Yellow Sapphire (Pukhraj)',
      'days': ['Thursday', 'Tuesday'],
      'numbers': [3, 6, 9],
      'direction': 'North-East',
      'color': 'Yellow / Saffron',
      'deity': 'Lord Vishnu / Brihaspati',
      'fast': 'Thursday',
      'dates': [3, 6, 9, 12, 15, 18, 21, 24, 27, 30],
      'mantra': 'Om Gram Grim Graum Sah Gurave Namah',
    },
    4: {
      'planet': Planet.meanNode,
      'signs': [Rashi.aquarius, Rashi.scorpio],
      'letters': ['D', 'M', 'V'],
      'gem': 'Hessonite (Gomed)',
      'days': ['Saturday', 'Sunday'],
      'numbers': [4, 1, 7],
      'direction': 'South-West',
      'color': 'Electric Blue / Grey',
      'deity': 'Lord Ganesha / Bhairava',
      'fast': 'Saturday',
      'dates': [1, 4, 7, 10, 13, 16, 19, 22, 25, 28, 31],
      'mantra': 'Om Bhram Bhrim Bhraum Sah Rahave Namah',
    },
    5: {
      'planet': Planet.mercury,
      'signs': [Rashi.gemini, Rashi.virgo],
      'letters': ['E', 'N', 'W'],
      'gem': 'Emerald (Panna)',
      'days': ['Wednesday', 'Friday'],
      'numbers': [5, 1, 6],
      'direction': 'North',
      'color': 'Green',
      'deity': 'Lord Vishnu / Ganesha',
      'fast': 'Wednesday',
      'dates': [5, 14, 23, 1, 10, 19, 28],
      'mantra': 'Om Bram Brim Braum Sah Budhaya Namah',
    },
    6: {
      'planet': Planet.venus,
      'signs': [Rashi.taurus, Rashi.libra],
      'letters': ['F', 'O', 'X'],
      'gem': 'Diamond / White Sapphire',
      'days': ['Friday', 'Wednesday'],
      'numbers': [6, 3, 9],
      'direction': 'South-East',
      'color': 'White / Pink',
      'deity': 'Goddess Lakshmi',
      'fast': 'Friday',
      'dates': [6, 15, 24, 3, 9, 12, 18, 21, 27, 30],
      'mantra': 'Om Dram Drim Draum Sah Shukraya Namah',
    },
    7: {
      'planet': Planet.ketu,
      'signs': [Rashi.pisces, Rashi.cancer],
      'letters': ['G', 'P', 'Y'],
      'gem': "Cat's Eye (Lehsunia)",
      'days': ['Monday', 'Thursday'],
      'numbers': [7, 2, 1],
      'direction': 'North-East',
      'color': 'Light Yellow / White',
      'deity': 'Lord Narasimha / Ganesha',
      'fast': 'Tuesday',
      'dates': [2, 7, 11, 16, 20, 25, 29],
      'mantra': 'Om Stram Strim Straum Sah Ketave Namah',
    },
    8: {
      'planet': Planet.saturn,
      'signs': [Rashi.capricorn, Rashi.aquarius],
      'letters': ['H', 'Q', 'Z'],
      'gem': 'Blue Sapphire (Neelam)',
      'days': ['Saturday', 'Friday'],
      'numbers': [8, 4, 5],
      'direction': 'West',
      'color': 'Dark Blue / Black',
      'deity': 'Lord Shani / Hanuman',
      'fast': 'Saturday',
      'dates': [8, 17, 26, 4, 13, 22, 31],
      'mantra': 'Om Pram Prim Praum Sah Shanaye Namah',
    },
    9: {
      'planet': Planet.mars,
      'signs': [Rashi.aries, Rashi.scorpio],
      'letters': ['I', 'R'],
      'gem': 'Red Coral (Moonga)',
      'days': ['Tuesday', 'Thursday'],
      'numbers': [9, 3, 6],
      'direction': 'South',
      'color': 'Crimson / Red',
      'deity': 'Lord Hanuman / Kartikeya',
      'fast': 'Tuesday',
      'dates': [3, 6, 9, 12, 15, 18, 21, 24, 27, 30],
      'mantra': 'Om Kram Krim Kraum Sah Bhaumaya Namah',
    },
  };
}
