import 'package:jyotish/src/models/planet.dart';

/// Represents special periods and Muhurta calculations.
///
/// Includes Hora (planetary hours), Choghadiya (daily periods),
/// and Rahukalam/Gulikalam/Yamagandam (inauspicious periods).
class Muhurta {
  const Muhurta({
    required this.date,
    required this.location,
    required this.horaPeriods,
    required this.choghadiya,
    required this.inauspiciousPeriods,
    required this.currentPeriods,
    this.specialYogas = const [],
  });

  /// Date for which Muhurta is calculated
  final DateTime date;

  /// Location information
  final String location;

  /// Hora periods for the day
  final List<HoraPeriod> horaPeriods;

  /// Choghadiya periods
  final ChoghadiyaPeriods choghadiya;

  /// Inauspicious periods
  final InauspiciousPeriods inauspiciousPeriods;

  /// Current active periods
  final List<MuhurtaPeriod> currentPeriods;

  /// Special Yogas active on this day (e.g., Sarvartha Siddhi)
  final List<SpecialYoga> specialYogas;

  /// Gets favorable periods for a specific activity
  List<MuhurtaPeriod> getFavorablePeriods(String activity) {
    return currentPeriods.where((p) => p.isFavorableFor(activity)).toList();
  }

  /// Gets the current Hora lord
  Planet? get currentHoraLord {
    final now = DateTime.now();
    for (final hora in horaPeriods) {
      if (hora.contains(now)) {
        return hora.lord;
      }
    }
    return null;
  }

  /// Checks if current time is inauspicious
  bool get isCurrentlyInauspicious {
    final now = DateTime.now();
    return inauspiciousPeriods.isInauspicious(now);
  }
}

/// Hora (planetary hour) period.
///
/// Each day is divided into planetary hours ruled by different planets.
/// Daytime and nighttime have separate sequences.
class HoraPeriod implements MuhurtaPeriod {
  const HoraPeriod({
    required this.startTime,
    required this.endTime,
    required this.lord,
    required this.hourNumber,
    required this.isDaytime,
  });

  /// Start time of the period
  @override
  final DateTime startTime;

  /// End time of the period
  @override
  final DateTime endTime;

  /// Ruling planet of this hour
  final Planet lord;

  /// Hour number (0-11 for day, 0-11 for night)
  final int hourNumber;

  /// Whether it's a daytime hour
  final bool isDaytime;

  @override
  String get name => '${lord.displayName} Hora';

  @override
  bool get isAuspicious => _auspiciousPlanets.contains(lord);

  @override
  String get nature => isAuspicious ? 'Auspicious' : 'Neutral';

  /// Checks if a given time falls within this period
  bool contains(DateTime time) {
    return time.isAfter(startTime) && time.isBefore(endTime);
  }

  @override
  bool isFavorableFor(String activity) {
    final favorableActivities = _favorableActivities[lord];
    return favorableActivities?.contains(activity.toLowerCase()) ?? false;
  }

  static final List<Planet> _auspiciousPlanets = [
    Planet.sun,
    Planet.moon,
    Planet.jupiter,
    Planet.mercury,
    Planet.venus,
  ];

  static final Map<Planet, List<String>> _favorableActivities = {
    Planet.sun: ['health', 'authority', 'government', 'father'],
    Planet.moon: ['emotions', 'mother', 'fluids', 'travel'],
    Planet.mars: ['surgery', 'mechanical', 'sports', 'military'],
    Planet.mercury: ['business', 'education', 'writing', 'communication'],
    Planet.jupiter: [
      'worship',
      'marriage',
      'children',
      'education',
      'religion',
    ],
    Planet.venus: ['love', 'marriage', 'art', 'beauty', 'luxury'],
    Planet.saturn: ['labor', 'construction', 'iron', 'oil'],
  };
}

/// Choghadiya (auspicious/inauspicious daily periods).
///
/// Each day is divided into 16 Choghadiya periods (8 day + 8 night).
/// Each period has specific auspiciousness qualities.
class ChoghadiyaPeriods {
  const ChoghadiyaPeriods({
    required this.daytimePeriods,
    required this.nighttimePeriods,
  });

  /// Daytime Choghadiya periods
  final List<Choghadiya> daytimePeriods;

  /// Nighttime Choghadiya periods
  final List<Choghadiya> nighttimePeriods;

  /// Gets all periods as a single list
  List<Choghadiya> get allPeriods => [...daytimePeriods, ...nighttimePeriods];

  /// Gets favorable periods only
  List<Choghadiya> get favorablePeriods {
    return allPeriods.where((p) => p.isFavorable).toList();
  }

  /// Gets the Choghadiya for a specific time
  Choghadiya? getPeriodForTime(DateTime time) {
    for (final period in allPeriods) {
      if (period.contains(time)) {
        return period;
      }
    }
    return null;
  }
}

/// Individual Choghadiya period.
class Choghadiya implements MuhurtaPeriod {
  const Choghadiya({
    required this.startTime,
    required this.endTime,
    required this.type,
    required this.isDaytime,
    required this.periodNumber,
    this.rulingPlanet,
  });
  @override
  final DateTime startTime;

  @override
  final DateTime endTime;

  /// Type of Choghadiya
  final ChoghadiyaType type;

  /// Ruling planet
  final Planet? rulingPlanet;

  /// Whether it's a daytime Choghadiya
  final bool isDaytime;

  /// Period number (1-8)
  final int periodNumber;

  @override
  String get name => type.name;

  @override
  bool get isAuspicious => type.isAuspicious;

  @override
  String get nature => type.nature;

  bool get isFavorable => type.isAuspicious;

  bool contains(DateTime time) {
    return time.isAfter(startTime) && time.isBefore(endTime);
  }

  @override
  bool isFavorableFor(String activity) {
    final favorable = type.favorableActivities;
    return favorable.any((a) => a.toLowerCase() == activity.toLowerCase());
  }
}

/// Choghadiya types.
enum ChoghadiyaType {
  amrit('Amrit', 'Nectar', true, ['all', 'auspicious']),
  shubh('Shubh', 'Auspicious', true, ['auspicious', 'beginnings', 'travel']),
  labh('Labh', 'Gain', true, ['business', 'investment', 'learning']),
  char('Char', 'Moving', true, ['travel', 'relocation', 'journey']),
  udveg('Udveg', 'Anxiety', false, ['routine work', 'avoid decisions']),
  kaal('Kaal', 'Death', false, ['avoid all auspicious activities']),
  rog('Rog', 'Disease', false, ['avoid medical procedures', 'avoid travel']);

  const ChoghadiyaType(
    this.name,
    this.meaning,
    this.isAuspicious,
    this.favorableActivities,
  );

  final String name;
  final String meaning;
  final bool isAuspicious;
  final List<String> favorableActivities;

  String get nature => isAuspicious ? 'Auspicious' : 'Inauspicious';
}

/// Inauspicious periods (Rahukalam, Gulikalam, Yamagandam).
class InauspiciousPeriods {
  const InauspiciousPeriods({
    this.rahukalam,
    this.gulikalam,
    this.yamagandam,
    this.durMuhurtam,
    this.varjyam,
  });

  /// Rahukalam (Rahu period)
  final TimePeriod? rahukalam;

  /// Gulikalam (Gulika/Maandi period)
  final TimePeriod? gulikalam;

  /// Yamagandam (Yama period)
  final TimePeriod? yamagandam;

  /// Dur Muhurtam (inauspicious portions of the day)
  final List<TimePeriod>? durMuhurtam;

  /// Varjyam (inauspicious portion of the Nakshatra)
  final TimePeriod? varjyam;

  /// Checks if a given time is inauspicious
  bool isInauspicious(DateTime time) {
    bool inDurMuhurtam = false;
    if (durMuhurtam != null) {
      for (final period in durMuhurtam!) {
        if (period.contains(time)) {
          inDurMuhurtam = true;
          break;
        }
      }
    }

    return (rahukalam?.contains(time) ?? false) ||
        (gulikalam?.contains(time) ?? false) ||
        (yamagandam?.contains(time) ?? false) ||
        (varjyam?.contains(time) ?? false) ||
        inDurMuhurtam;
  }

  /// Gets which inauspicious period is active
  String? getActivePeriod(DateTime time) {
    if (rahukalam?.contains(time) ?? false) return 'Rahukalam';
    if (gulikalam?.contains(time) ?? false) return 'Gulikalam';
    if (yamagandam?.contains(time) ?? false) return 'Yamagandam';
    return null;
  }

  /// Gets warnings for the inauspicious periods
  List<String> get warnings {
    return [
      if (rahukalam != null)
        'Rahukalam (${_formatTime(rahukalam!.start)} - ${_formatTime(rahukalam!.end)}): Avoid new beginnings, auspicious activities',
      if (gulikalam != null)
        'Gulikalam (${_formatTime(gulikalam!.start)} - ${_formatTime(gulikalam!.end)}): Avoid travel, medical procedures',
      if (yamagandam != null)
        'Yamagandam (${_formatTime(yamagandam!.start)} - ${_formatTime(yamagandam!.end)}): Avoid important decisions, travel',
    ];
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
}

/// Simple time period.
class TimePeriod {
  const TimePeriod({required this.start, required this.end});
  final DateTime start;
  final DateTime end;

  bool contains(DateTime time) {
    return time.isAfter(start) && time.isBefore(end);
  }
}

/// Muhurta period interface.
abstract class MuhurtaPeriod {
  DateTime get startTime;
  DateTime get endTime;
  String get name;
  bool get isAuspicious;
  String get nature;
  bool isFavorableFor(String activity);
}

/// Muhurta constants.
class MuhurtaConstants {
  /// Duration of one Hora in minutes (approximate)
  static const int horaDurationMinutes = 60;

  /// Duration of Choghadiya in minutes during day (approximate)
  static const int choghadiyaDayDurationMinutes = 90;

  /// Duration of Choghadiya in minutes during night (approximate)
  static const int choghadiyaNightDurationMinutes = 90;

  /// Rahu Kalam duration in minutes (approximately 90 minutes)
  static const int rahuKalamDurationMinutes = 90;

  /// Gulika Kalam duration in minutes
  static const int gulikaKalamDurationMinutes = 90;

  /// Yama Gandam duration in minutes
  static const int yamaGandamDurationMinutes = 90;

  /// Rahu Kalam periods by weekday (in 8ths of daytime)
  /// Format: (start 8th, end 8th)
  static const Map<int, (int, int)> rahuKalamByWeekday = {
    0: (8, 9), // Sunday: 8th portion
    1: (2, 3), // Monday: 2nd portion
    2: (7, 8), // Tuesday: 7th portion
    3: (5, 6), // Wednesday: 5th portion
    4: (6, 7), // Thursday: 6th portion
    5: (4, 5), // Friday: 4th portion
    6: (3, 4), // Saturday: 3rd portion
  };

  /// Gulika Kalam periods by weekday
  static const Map<int, (int, int)> gulikaKalamByWeekday = {
    0: (7, 8), // Sunday
    1: (6, 7), // Monday
    2: (5, 6), // Tuesday
    3: (4, 5), // Wednesday
    4: (3, 4), // Thursday
    5: (2, 3), // Friday
    6: (1, 2), // Saturday
  };

  /// Yama Gandam periods by weekday
  static const Map<int, (int, int)> yamaGandamByWeekday = {
    0: (5, 6), // Sunday
    1: (4, 5), // Monday
    2: (3, 4), // Tuesday
    3: (2, 3), // Wednesday
    4: (1, 2), // Thursday
    5: (7, 8), // Friday
    6: (6, 7), // Saturday
  };

  /// Hora lords sequence
  static const List<Planet> horaLordsSequence = [
    Planet.sun,
    Planet.venus,
    Planet.mercury,
    Planet.moon,
    Planet.saturn,
    Planet.jupiter,
    Planet.mars,
  ];

  /// Choghadiya sequence for daytime (by weekday)
  static const Map<int, List<ChoghadiyaType>> daytimeChoghadiyaSequence = {
    0: [
      ChoghadiyaType.udveg,
      ChoghadiyaType.char,
      ChoghadiyaType.labh,
      ChoghadiyaType.amrit,
      ChoghadiyaType.kaal,
      ChoghadiyaType.shubh,
      ChoghadiyaType.rog,
      ChoghadiyaType.udveg,
    ],
    1: [
      ChoghadiyaType.amrit,
      ChoghadiyaType.kaal,
      ChoghadiyaType.shubh,
      ChoghadiyaType.rog,
      ChoghadiyaType.udveg,
      ChoghadiyaType.char,
      ChoghadiyaType.labh,
      ChoghadiyaType.amrit,
    ],
    2: [
      ChoghadiyaType.rog,
      ChoghadiyaType.udveg,
      ChoghadiyaType.char,
      ChoghadiyaType.labh,
      ChoghadiyaType.amrit,
      ChoghadiyaType.kaal,
      ChoghadiyaType.shubh,
      ChoghadiyaType.rog,
    ],
    3: [
      ChoghadiyaType.labh,
      ChoghadiyaType.amrit,
      ChoghadiyaType.kaal,
      ChoghadiyaType.shubh,
      ChoghadiyaType.rog,
      ChoghadiyaType.udveg,
      ChoghadiyaType.char,
      ChoghadiyaType.labh,
    ],
    4: [
      ChoghadiyaType.shubh,
      ChoghadiyaType.rog,
      ChoghadiyaType.udveg,
      ChoghadiyaType.char,
      ChoghadiyaType.labh,
      ChoghadiyaType.amrit,
      ChoghadiyaType.kaal,
      ChoghadiyaType.shubh,
    ],
    5: [
      ChoghadiyaType.char,
      ChoghadiyaType.labh,
      ChoghadiyaType.amrit,
      ChoghadiyaType.kaal,
      ChoghadiyaType.shubh,
      ChoghadiyaType.rog,
      ChoghadiyaType.udveg,
      ChoghadiyaType.char,
    ],
    6: [
      ChoghadiyaType.kaal,
      ChoghadiyaType.shubh,
      ChoghadiyaType.rog,
      ChoghadiyaType.udveg,
      ChoghadiyaType.char,
      ChoghadiyaType.labh,
      ChoghadiyaType.amrit,
      ChoghadiyaType.kaal,
    ],
  };

  /// Choghadiya sequence for nighttime (by weekday)
  static const Map<int, List<ChoghadiyaType>> nighttimeChoghadiyaSequence = {
    0: [
      ChoghadiyaType.shubh,
      ChoghadiyaType.amrit,
      ChoghadiyaType.char,
      ChoghadiyaType.rog,
      ChoghadiyaType.kaal,
      ChoghadiyaType.labh,
      ChoghadiyaType.udveg,
      ChoghadiyaType.shubh,
    ],
    1: [
      ChoghadiyaType.char,
      ChoghadiyaType.rog,
      ChoghadiyaType.kaal,
      ChoghadiyaType.labh,
      ChoghadiyaType.udveg,
      ChoghadiyaType.shubh,
      ChoghadiyaType.amrit,
      ChoghadiyaType.char,
    ],
    2: [
      ChoghadiyaType.kaal,
      ChoghadiyaType.labh,
      ChoghadiyaType.udveg,
      ChoghadiyaType.shubh,
      ChoghadiyaType.amrit,
      ChoghadiyaType.char,
      ChoghadiyaType.rog,
      ChoghadiyaType.kaal,
    ],
    3: [
      ChoghadiyaType.udveg,
      ChoghadiyaType.shubh,
      ChoghadiyaType.amrit,
      ChoghadiyaType.char,
      ChoghadiyaType.rog,
      ChoghadiyaType.kaal,
      ChoghadiyaType.labh,
      ChoghadiyaType.udveg,
    ],
    4: [
      ChoghadiyaType.amrit,
      ChoghadiyaType.char,
      ChoghadiyaType.rog,
      ChoghadiyaType.kaal,
      ChoghadiyaType.labh,
      ChoghadiyaType.udveg,
      ChoghadiyaType.shubh,
      ChoghadiyaType.amrit,
    ],
    5: [
      ChoghadiyaType.rog,
      ChoghadiyaType.kaal,
      ChoghadiyaType.labh,
      ChoghadiyaType.udveg,
      ChoghadiyaType.shubh,
      ChoghadiyaType.amrit,
      ChoghadiyaType.char,
      ChoghadiyaType.rog,
    ],
    6: [
      ChoghadiyaType.labh,
      ChoghadiyaType.udveg,
      ChoghadiyaType.shubh,
      ChoghadiyaType.amrit,
      ChoghadiyaType.char,
      ChoghadiyaType.rog,
      ChoghadiyaType.kaal,
      ChoghadiyaType.labh,
    ],
  };

  /// Sarvartha Siddhi Yog mappings: Weekday (0=Sun) to Nakshatra numbers (1-27)
  static const Map<int, List<int>> sarvarthaSiddhiWeekdayNakshatras = {
    0: [
      1,
      8,
      13,
      17,
      12,
      21,
      26,
      19,
      4,
    ], // Sun: Ashwini, Pushya, Hasta, Anuradha(Wait, 17 is Anuradha?), Moola, U.Phalguni, U.Ashada, U.Bhadrapada, Rohini
    1: [4, 5, 8, 17, 22], // Mon: Rohini, Mrigashira, Pushya, Anuradha, Shravana
    2: [
      1,
      3,
      5,
      9,
      21,
    ], // Tue: Ashwini, Krittika, Mrigashira, Ashlesha, U.Ashada
    3: [4, 5, 6, 17, 13], // Wed: Rohini, Mrigashira, Ardra, Anuradha, Hasta
    4: [1, 7, 8, 17, 27], // Thu: Ashwini, Punarvasu, Pushya, Anuradha, Revati
    5: [
      1,
      2,
      4,
      7,
      17,
      22,
      27,
    ], // Fri: Ashwini, Bharani, Rohini, Punarvasu, Anuradha, Shravana, Revati
    6: [4, 15, 22], // Sat: Rohini, Swati, Shravana
  };

  /// Amrit Siddhi Yog mappings: Weekday to Nakshatra number
  static const Map<int, int> amritSiddhiWeekdayNakshatra = {
    0: 13, // Sun + Hasta
    1: 5, // Mon + Mrigashira
    2: 1, // Tue + Ashwini
    3: 17, // Wed + Anuradha
    4: 8, // Thu + Pushya
    5: 27, // Fri + Revati
    6: 4, // Sat + Rohini
  };

  /// Dwi-pada Nakshatras for Dwi Pushkar Yog
  static const List<int> dwiPushkarNakshatras = [
    5,
    14,
    23,
  ]; // Mrigashira, Chitra, Dhanishta

  /// Tri-pada Nakshatras for Tri Pushkar Yog
  static const List<int> triPushkarNakshatras = [
    3,
    7,
    12,
    16,
    21,
    25,
  ]; // Krittika, Punarvasu, U.Phalguni, Vishakha, U.Ashada, P.Bhadrapada
}

/// Information about Disha Shool (Directional Flaw).
class DishashoolInfo {
  const DishashoolInfo({required this.direction, required this.weekday});

  /// The unfavorable direction for travel
  final String direction;

  /// The weekday number (0-6)
  final int weekday;

  /// Mapping of weekday to unfavorable direction
  static const Map<int, String> dishashoolByWeekday = {
    0: 'West', // Sunday
    1: 'East', // Monday
    2: 'North', // Tuesday
    3: 'North', // Wednesday
    4: 'South', // Thursday
    5: 'West', // Friday
    6: 'East', // Saturday
  };
}

/// Information about Rahu Vasa (Residence of Rahu).
class RahuVasaInfo {
  const RahuVasaInfo({required this.location});

  /// Where Rahu is residing
  final String location;
}

/// Information about Chandra Vasa (Residence of Moon).
class ChandraVasaInfo {
  const ChandraVasaInfo({required this.location});

  /// Where Chandra (Moon) is residing
  final String location;
}

/// Represents a special Muhurta Yoga (e.g., Sarvartha Siddhi Yog).
class SpecialYoga implements MuhurtaPeriod {
  const SpecialYoga({
    required this.type,
    required this.startTime,
    required this.endTime,
    this.description,
  });

  /// The type of special yoga
  final SpecialYogaType type;

  @override
  final DateTime startTime;

  @override
  final DateTime endTime;

  /// Optional description or effects
  final String? description;

  @override
  String get name => type.displayName;

  @override
  bool get isAuspicious => type.isAuspicious;

  @override
  String get nature => isAuspicious ? 'Auspicious' : 'Repetitive';

  @override
  bool isFavorableFor(String activity) {
    // Most special yogas are generally favorable,
    // but some may have specific restrictions.
    return isAuspicious;
  }
}

/// Types of special Muhurta Yogas.
enum SpecialYogaType {
  sarvarthaSiddhi('Sarvartha Siddhi Yog', true),
  amritSiddhi('Amrit Siddhi Yog', true),
  guruPushya('Guru Pushya Yog', true),
  raviPushya('Ravi Pushya Yog', true),
  raviYoga('Ravi Yog', true),
  maitreya('Maitreya Yog', true),
  gajachchhaya('Gajachchhaya Yog', true),
  dwiPushkar(
    'Dwi Pushkar Yog',
    false,
  ), // False because it's repetitive, can be good or bad
  triPushkar('Tri Pushkar Yog', false), // False because it's repetitive
  jwalamukhi('Jwalamukhi Yog', false);

  const SpecialYogaType(this.displayName, this.isAuspicious);

  final String displayName;
  final bool isAuspicious;
}

/// Classification for Aadal / Vidaal Yoga.
enum AadalVidaalYogaType {
  aadal('Aadal Yoga', false),
  vidaal('Vidaal Yoga', false),
  none('None', true);

  const AadalVidaalYogaType(this.displayName, this.isAuspicious);
  final String displayName;
  final bool isAuspicious;
}

/// An Aadal or Vidaal Yoga window for a Panchang day.
class AadalVidaalYogaPeriod {
  const AadalVidaalYogaPeriod({
    required this.type,
    required this.startTime,
    required this.endTime,
  });

  final AadalVidaalYogaType type;
  final DateTime startTime;
  final DateTime endTime;
}

/// Classification of Baana (Pancha-baana).
enum BaanaType {
  mrityu('Mrityu Baana', false),
  agni('Agni Baana', false),
  nripa('Nripa Baana', false),
  chora('Chora Baana', false),
  roga('Roga Baana', false),
  shubha('Shubha (No Malefic Baana)', true);

  const BaanaType(this.displayName, this.isAuspicious);
  final String displayName;
  final bool isAuspicious;
}

/// Result of a Baana evaluation.
class BaanaInfo {
  const BaanaInfo({
    required this.type,
    required this.remainder,
    required this.sum,
  });

  final BaanaType type;
  final int remainder;
  final int sum;
  bool get isAuspicious => type.isAuspicious;
}

/// 5-day monthly Panchaka (Moon in Dhanishta 3rd pada through Revati).
class MonthlyPanchakaInfo {
  const MonthlyPanchakaInfo({required this.isActive, this.type});

  final bool isActive;
  final PanchakaType? type;
}

/// A Panchaka Rahita Muhurta period in the daily sunrise-to-sunrise schedule.
class PanchakaRahitaPeriod {
  const PanchakaRahitaPeriod({
    required this.type,
    required this.startTime,
    required this.endTime,
    required this.lagnaRashiIndex,
    required this.tithiNumber,
    required this.nakshatraNumber,
  });

  final PanchakaType type;
  final DateTime startTime;
  final DateTime endTime;
  final int lagnaRashiIndex;
  final int tithiNumber;
  final int nakshatraNumber;
  bool get isAuspicious => type.isAuspicious;
}

/// Classical 5-fold Panchaka Rahita classification for a Muhurta.
enum PanchakaType {
  /// Shubha (Panchaka-free, auspicious) — remainders 0, 3, 5, 7.
  shubha('Shubha (Panchaka-Free)', true),

  /// Mrityu Panchaka (danger / mortality) — remainder 1.
  mrityu('Mrityu Panchaka', false),

  /// Agni Panchaka (fire / conflict hazard) — remainder 2.
  agni('Agni Panchaka', false),

  /// Raja Panchaka (state / authority obstacle) — remainder 4.
  raja('Raja Panchaka', false),

  /// Chora Panchaka (theft / loss hazard) — remainder 6.
  chora('Chora Panchaka', false),

  /// Roga Panchaka (illness / health obstacle) — remainder 8.
  roga('Roga Panchaka', false);

  const PanchakaType(this.displayName, this.isAuspicious);

  /// Display name of the Panchaka category.
  final String displayName;

  /// Whether this Panchaka state is auspicious (free of Panchaka dosha).
  final bool isAuspicious;

  @override
  String toString() => displayName;
}

/// Result of a Panchaka Rahita Muhurta evaluation.
class PanchakaResult {
  /// Creates a [PanchakaResult].
  const PanchakaResult({
    required this.type,
    required this.remainder,
    required this.sum,
  });

  /// Panchaka classification.
  final PanchakaType type;

  /// Remainder of `sum % 9`.
  final int remainder;

  /// Raw sum `(tithi + weekday + nakshatra + lagna)` before modulo 9.
  final int sum;

  /// Whether the evaluated moment is free of Panchaka dosha.
  bool get isAuspicious => type.isAuspicious;

  @override
  String toString() => 'PanchakaResult(${type.displayName}, rem=$remainder)';
}
