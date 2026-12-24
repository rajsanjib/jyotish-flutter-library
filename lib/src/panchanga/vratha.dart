import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/panchanga/panchanga.dart';

/// Types of Vedic Vrathas (fasting/observance days) and solar Sankrantis.
enum VrathaType {
  ekadashi('Ekadashi', 'एकादशी'),
  pradosham('Pradosham', 'प्रदोषम्'),
  sankashtiChaturthi('Sankashti Chaturthi', 'संकष्टी चतुर्थी'),
  vinayakaChaturthi('Vinayaka Chaturthi', 'विनायक चतुर्थी'),
  amavasya('Amavasya', 'अमावस्या'),
  purnima('Purnima', 'पूर्णिमा'),
  masaShivaratri('Masa Shivaratri', 'मास शिवरात्रि'),
  durgashtami('Durgashtami', 'दुर्गाष्टमी'),
  sankranti('Sankranti', 'संक्रान्ति');

  const VrathaType(this.displayName, this.sanskritName);

  final String displayName;
  final String sanskritName;
}

/// An occurrence of a Vedic Vratha or festival day.
class VrathaOccurrence {
  const VrathaOccurrence({
    required this.type,
    required this.name,
    required this.date,
    this.tithiNumber,
    this.tithiName,
    this.paksha,
    this.exactTime,
  });

  final VrathaType type;
  final String name;
  final DateTime date;
  final int? tithiNumber;
  final String? tithiName;
  final Paksha? paksha;
  final DateTime? exactTime;

  Map<String, dynamic> toJson() => {
    'type': type.name,
    'name': name,
    'date': date.toIso8601String(),
    if (tithiNumber != null) 'tithiNumber': tithiNumber,
    if (tithiName != null) 'tithiName': tithiName,
    if (paksha != null) 'paksha': paksha!.name,
    if (exactTime != null) 'exactTime': exactTime!.toIso8601String(),
  };
}

/// Solar ingress (Sankranti) into a sidereal zodiac sign.
class SankrantiInfo {
  const SankrantiInfo({
    required this.rashi,
    required this.previousRashi,
    required this.ingressTime,
  });

  final Rashi rashi;
  final Rashi previousRashi;

  /// Exact local ingress timestamp (to ~1-second precision).
  final DateTime ingressTime;

  String get name => '${rashi.name} Sankranti';

  Map<String, dynamic> toJson() => {
    'name': name,
    'rashi': rashi.name,
    'rashiNumber': rashi.number,
    'previousRashi': previousRashi.name,
    'ingressTime': ingressTime.toIso8601String(),
  };
}
