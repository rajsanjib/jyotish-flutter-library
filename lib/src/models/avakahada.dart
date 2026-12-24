import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/panchanga/nakshatra.dart';

/// Nakshatra-based Paya (foot) classification in Avakahada Chakra.
enum PayaType {
  gold('Gold', 'Suvarna'),
  silver('Silver', 'Rajata'),
  copper('Copper', 'Tamra'),
  iron('Iron', 'Loha');

  const PayaType(this.english, this.sanskrit);
  final String english;
  final String sanskrit;
}

/// Complete Avakahada Chakra & Natal Birth Astronomical Details.
class AvakahadaChakra {
  const AvakahadaChakra({
    required this.paya,
    required this.varna,
    required this.yoni,
    required this.gana,
    required this.vashya,
    required this.nadi,
    required this.lagna,
    required this.lagnaLord,
    required this.rashi,
    required this.rashiLord,
    required this.nakshatra,
    required this.nakshatraPada,
    required this.nakshatraLord,
    required this.sunSignIndian,
    required this.sunSignWestern,
    required this.julianDay,
    required this.ayanamsa,
    required this.obliquityOfEcliptic,
    required this.siderealTimeHours,
    required this.lmtCorrectionMinutes,
    required this.ishtakaalGhatis,
    required this.dashaBalanceDescription,
  });

  final PayaType paya;
  final String varna;
  final String yoni;
  final String gana;
  final String vashya;
  final String nadi;
  final Rashi lagna;
  final Planet lagnaLord;
  final Rashi rashi;
  final Planet rashiLord;
  final NakshatraInfo nakshatra;
  final int nakshatraPada;
  final Planet nakshatraLord;
  final Rashi sunSignIndian;
  final Rashi sunSignWestern;
  final double julianDay;
  final double ayanamsa;
  final double obliquityOfEcliptic;
  final double siderealTimeHours;
  final double lmtCorrectionMinutes;
  final double ishtakaalGhatis;
  final String dashaBalanceDescription;

  /// Formats [ishtakaalGhatis] as `GG-PP-VV` (Ghati-Pala-Vipala).
  String get formattedIshtakaal {
    final g = ishtakaalGhatis.floor();
    final remP = (ishtakaalGhatis - g) * 60.0;
    final p = remP.floor();
    final v = ((remP - p) * 60.0).round();
    return '${g.toString().padLeft(3, '0')}-${p.toString().padLeft(2, '0')}-${v.toString().padLeft(2, '0')}';
  }
}
