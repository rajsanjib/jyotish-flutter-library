import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/panchanga/panchanga.dart';
import 'package:jyotish/src/muhurta/ritual_elements.dart';

/// Service for calculating ceremonial and astrological ritual elements.
class RitualService {
  /// Calculates the general ritual elements for a day.
  RitualElements calculateRitualElements({required Panchanga panchanga}) {
    // Use 1-30 numbering for rituals (Shukla 1-15, Krishna 16-30)
    // tithiNumber in Panchanga is already 1-30.
    final int tithiNumber = panchanga.tithi.number;

    final nakshatraNumber = panchanga.nakshatra.number; // 1-27
    final weekday = panchanga.vara.weekday; // 0-6

    // Homahuti calculation based on Tithi
    HomahutiLevel homahuti;
    if (const [1, 2, 3, 5, 7, 10, 11, 13].contains(tithiNumber) ||
        const [16, 17, 18, 20, 22, 25, 26, 28].contains(tithiNumber)) {
      homahuti = HomahutiLevel.siddha;
    } else if (const [4, 6, 8, 9, 12, 14, 15].contains(tithiNumber) ||
        const [19, 21, 23, 24, 27, 29, 30].contains(tithiNumber)) {
      homahuti = HomahutiLevel.inauspicious;
    } else {
      homahuti = HomahutiLevel.auspicious;
    }

    // Agnivasa (Fire Residence)
    // Formula: (Tithi Number + Weekday Number (Sun=1) + 1) mod 4
    final modifiedWeekday = weekday + 1;
    final agniVal = (tithiNumber + modifiedWeekday + 1) % 4;
    String agnivasa;
    if (agniVal == 0 || agniVal == 3) {
      agnivasa = 'Earth (Auspicious)';
    } else if (agniVal == 1) {
      agnivasa = 'Sky (Inauspicious)';
    } else {
      agnivasa = 'Underworld (Inauspicious)';
    }

    // Shivavasa (Shiva's Residence)
    // Standard 7-day cycle based on Tithi (1-30)
    final shivaGroups = [
      'Mount Kailash (Auspicious)',
      'With Gauri (Auspicious)',
      'Mount Nandi (Auspicious)',
      'In Assembly (Neutral)',
      'Eating (Inauspicious)',
      'Playing (Inauspicious)',
      'Cremation Ground (Inauspicious)',
    ];
    // Formula: (Tithi - 1) % 7 maps 1, 8, 15, 22, 29 to Kailash; 2, 9, 16, ... to Gauri
    final shivavasa = shivaGroups[(tithiNumber - 1) % 7];

    // Kumbha Chakra
    // Simplified calculation based on Nakshatra and week day
    final kumbhaVal = (nakshatraNumber + weekday) % 4;
    KumbhaChakraLevel kumbhaChakra;
    switch (kumbhaVal) {
      case 0:
        kumbhaChakra = KumbhaChakraLevel.excellent;
        break;
      case 1:
        kumbhaChakra = KumbhaChakraLevel.good;
        break;
      case 2:
        kumbhaChakra = KumbhaChakraLevel.neutral;
        break;
      default:
        kumbhaChakra = KumbhaChakraLevel.bad;
    }

    return RitualElements(
      homahuti: homahuti,
      agnivasa: agnivasa,
      shivavasa: shivavasa,
      kumbhaChakra: kumbhaChakra,
    );
  }

  static const List<String> _anandadiYogaNames = [
    'Ananda',
    'Kaladanda',
    'Dhumra',
    'Prajapati',
    'Saumya',
    'Dhwanksha',
    'Dhwaja',
    'Srivatsa',
    'Vajra',
    'Mudgara',
    'Chhatra',
    'Mitra',
    'Manasa',
    'Padma',
    'Lambaka',
    'Utpata',
    'Mrityu',
    'Kana',
    'Siddhi',
    'Shubha',
    'Amrita',
    'Musala',
    'Gada',
    'Matanga',
    'Rakshasa',
    'Chara',
    'Sthira',
    'Pravardha',
  ];

  static const Set<int> _inauspiciousAnandadiIndices = {
    1,
    2,
    5,
    8,
    9,
    14,
    15,
    16,
    17,
    21,
    22,
    24,
  };

  /// Maps 27-Nakshatra number (1-27) to 28-Nakshatra index (0-27, with Abhijit at 21).
  static int toNakshatra28Index(
    int nakshatraNumber27, {
    bool isAbhijit = false,
  }) {
    if (isAbhijit) return 21;
    final idx0 = (nakshatraNumber27 - 1).clamp(0, 26);
    return idx0 >= 21 ? idx0 + 1 : idx0;
  }

  /// Calculates the 28-fold Anandadi Yoga for a weekday (0=Sun..6=Sat) and 28-Nakshatra index (0-27).
  AnandadiYogaInfo getAnandadiYoga({
    required int weekday,
    required int nakshatra28Index,
  }) {
    final idx = ((nakshatra28Index - (weekday % 7) * 4) % 28 + 28) % 28;
    return AnandadiYogaInfo(
      index: idx,
      name: _anandadiYogaNames[idx],
      isAuspicious: !_inauspiciousAnandadiIndices.contains(idx),
    );
  }

  // Classical Tamil Yoga classification per weekday (0=Sun..6=Sat) and 27-Nakshatra (0..26):
  // 0 = Siddha, 1 = Amrita, 2 = Marana.
  static const List<List<int>> _tamilYogaTable = [
    // Sun (0)
    [
      0,
      0,
      0,
      1,
      0,
      0,
      1,
      1,
      0,
      2,
      0,
      1,
      1,
      0,
      0,
      2,
      2,
      2,
      1,
      0,
      1,
      1,
      2,
      0,
      0,
      0,
      1,
    ],
    // Mon (1)
    [
      0,
      2,
      0,
      1,
      1,
      0,
      1,
      0,
      2,
      2,
      0,
      0,
      0,
      0,
      1,
      2,
      0,
      2,
      2,
      0,
      0,
      1,
      0,
      0,
      2,
      0,
      0,
    ],
    // Tue (2)
    [
      0,
      0,
      0,
      0,
      0,
      2,
      0,
      0,
      2,
      0,
      0,
      1,
      0,
      0,
      0,
      2,
      0,
      2,
      1,
      0,
      0,
      0,
      0,
      2,
      0,
      1,
      2,
    ],
    // Wed (3)
    [
      2,
      0,
      0,
      0,
      0,
      0,
      0,
      2,
      2,
      0,
      1,
      1,
      0,
      0,
      0,
      0,
      0,
      0,
      2,
      1,
      0,
      0,
      0,
      0,
      1,
      0,
      2,
    ],
    // Thu (4)
    [
      1,
      0,
      2,
      2,
      0,
      2,
      1,
      1,
      0,
      1,
      0,
      1,
      2,
      0,
      1,
      0,
      0,
      2,
      0,
      0,
      0,
      1,
      0,
      2,
      0,
      0,
      1,
    ],
    // Fri (5)
    [
      1,
      0,
      0,
      2,
      0,
      0,
      0,
      2,
      2,
      2,
      0,
      0,
      1,
      0,
      0,
      0,
      0,
      2,
      1,
      0,
      0,
      1,
      0,
      0,
      0,
      0,
      1,
    ],
    // Sat (6)
    [
      0,
      0,
      1,
      1,
      0,
      0,
      2,
      0,
      2,
      1,
      0,
      2,
      2,
      2,
      1,
      0,
      0,
      0,
      2,
      0,
      0,
      0,
      0,
      1,
      2,
      0,
      2,
    ],
  ];

  /// Calculates Tamil Yoga (Amrita / Siddha / Marana) for a weekday (0-6) and Nakshatra (1-27).
  TamilYogaType getTamilYoga({
    required int weekday,
    required int nakshatraNumber,
  }) {
    final code =
        _tamilYogaTable[weekday % 7][(nakshatraNumber - 1).clamp(0, 26)];
    return switch (code) {
      1 => TamilYogaType.amrita,
      2 => TamilYogaType.marana,
      _ => TamilYogaType.siddha,
    };
  }

  /// Calculates Jeevanama (vitality index) from Surya Nakshatra (1-27) and Chandra Nakshatra (1-27).
  JeevanamaLevel getJeevanama({
    required int sunNakshatraNumber,
    required int moonNakshatraNumber,
  }) {
    final diff = ((moonNakshatraNumber - sunNakshatraNumber) % 27 + 27) % 27;
    final dist = diff <= 13 ? diff : 27 - diff;
    if (dist <= 1 || dist == 9) return JeevanamaLevel.lifeless;
    if (dist <= 8) return JeevanamaLevel.half;
    return JeevanamaLevel.full;
  }

  /// Calculates Netrama (vision index) from Surya Nakshatra (1-27) and Chandra Nakshatra (1-27).
  NetramaLevel getNetrama({
    required int sunNakshatraNumber,
    required int moonNakshatraNumber,
  }) {
    final diff = ((moonNakshatraNumber - sunNakshatraNumber) % 27 + 27) % 27;
    final dist = diff <= 13 ? diff : 27 - diff;
    if (dist <= 3) return NetramaLevel.blind;
    if (dist <= 7) return NetramaLevel.oneEye;
    return NetramaLevel.twoEyes;
  }

  /// Calculates Bhadravasa (realm where Bhadra resides when Vishti Karana is active).
  ///
  /// When [isVishtiKarana] is false, returns [BhadravasaLocation.none].
  /// Otherwise determined by Moon's Rashi (0=Aries..11=Pisces):
  /// - Cancer(3), Leo(4), Aquarius(10), Pisces(11) -> Prithvi (Earth)
  /// - Aries(0), Taurus(1), Gemini(2), Scorpio(7) -> Swarga (Heaven)
  /// - Virgo(5), Libra(6), Sagittarius(8), Capricorn(9) -> Patala (Nadir)
  BhadravasaLocation getBhadravasa({
    required int moonRashiIndex,
    bool isVishtiKarana = true,
  }) {
    if (!isVishtiKarana) return BhadravasaLocation.none;
    final rashi = moonRashiIndex % 12;
    if (rashi == 3 || rashi == 4 || rashi == 10 || rashi == 11) {
      return BhadravasaLocation.prithvi;
    }
    if (rashi == 0 || rashi == 1 || rashi == 2 || rashi == 7) {
      return BhadravasaLocation.swarga;
    }
    return BhadravasaLocation.patala;
  }

  /// Calculates Nakshatra Shool direction for a 1-based Nakshatra number (1-27).
  NakshatraShoolInfo getNakshatraShool({required int nakshatraNumber}) {
    final direction = switch (nakshatraNumber) {
      18 => 'East', // Jyeshtha
      25 => 'South', // Purva Bhadrapada
      4 => 'West', // Rohini
      12 => 'North', // Uttara Phalguni
      _ => null,
    };
    return NakshatraShoolInfo(
      nakshatraNumber: nakshatraNumber,
      direction: direction,
    );
  }

  /// Calculates the presiding **Homahuti** planetary deity (Agni Chakra)
  /// from weekday (0=Sun..6=Sat) and 1-based Nakshatra number (1-27).
  Planet getHomahutiDeity({
    required int weekday,
    required int nakshatraNumber,
  }) {
    final rem = ((weekday % 7) + 1 + nakshatraNumber) % 9;
    return switch (rem) {
      1 => Planet.sun,
      2 => Planet.moon,
      3 => Planet.mars,
      4 => Planet.mercury,
      5 => Planet.jupiter,
      6 => Planet.venus,
      7 => Planet.saturn,
      8 => Planet.meanNode, // Rahu
      _ => Planet.ketu,
    };
  }
}
