/// Represents ceremonial and astrological ritual elements for a day.
class RitualElements {
  const RitualElements({
    required this.homahuti,
    required this.agnivasa,
    required this.shivavasa,
    required this.kumbhaChakra,
  });

  /// Auspiciousness of performing Homa (Fire Sacrifice)
  final HomahutiLevel homahuti;

  /// Agni Vasa - Where the Fire God resides today
  final String agnivasa;

  /// Shiva Vasa - Where Lord Shiva resides today
  final String shivavasa;

  /// Kumbha Chakra - Pot Placement auspiciousness format
  final KumbhaChakraLevel kumbhaChakra;
}

enum HomahutiLevel {
  siddha('Siddha (Perfect)'),
  auspicious('Auspicious'),
  inauspicious('Inauspicious');

  const HomahutiLevel(this.description);
  final String description;
}

enum KumbhaChakraLevel {
  excellent('Excellent / Top'),
  good('Good / Side'),
  neutral('Neutral / Below'),
  bad('Bad / Broken');

  const KumbhaChakraLevel(this.description);
  final String description;
}

/// 28-fold Anandadi Yoga result for a weekday + 28-Nakshatra combination.
class AnandadiYogaInfo {
  const AnandadiYogaInfo({
    required this.index,
    required this.name,
    required this.isAuspicious,
  });

  final int index;
  final String name;
  final bool isAuspicious;
}

/// Tamil Yoga classification.
enum TamilYogaType {
  amrita('Amrita', true),
  siddha('Siddha', true),
  marana('Marana', false);

  const TamilYogaType(this.displayName, this.isAuspicious);
  final String displayName;
  final bool isAuspicious;
}

/// Jeevanama (vitality index) relative to Surya Nakshatra.
enum JeevanamaLevel {
  full('Full Life', 1.0),
  half('Half Life', 0.5),
  lifeless('Lifeless', 0.0);

  const JeevanamaLevel(this.displayName, this.value);
  final String displayName;
  final double value;
}

/// Netrama (vision index) relative to Surya Nakshatra.
enum NetramaLevel {
  twoEyes('Two Eyes', 2),
  oneEye('One Eye', 1),
  blind('Blind', 0);

  const NetramaLevel(this.displayName, this.eyes);
  final String displayName;
  final int eyes;
}

/// Residence of Bhadra (Vishti Karana) across the three realms.
enum BhadravasaLocation {
  prithvi('Prithvi (Earth)', false),
  swarga('Swarga (Heaven)', true),
  patala('Patala (Nadir)', true),
  none('None', true);

  const BhadravasaLocation(this.displayName, this.isFavorable);
  final String displayName;
  final bool isFavorable;
}

/// Nakshatra Shool (travel-restricted direction based on Moon's Nakshatra).
class NakshatraShoolInfo {
  const NakshatraShoolInfo({
    required this.nakshatraNumber,
    required this.direction,
  });

  final int nakshatraNumber;
  final String? direction;
  bool get hasShool => direction != null;
}
