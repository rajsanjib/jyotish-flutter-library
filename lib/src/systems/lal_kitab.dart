import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';

/// Lal Kitab planetary status in the Aries-fixed Kundli.
class LalKitabPlanetStatus {
  const LalKitabPlanetStatus({
    required this.planet,
    required this.house,
    required this.lalKitabSign,
    required this.dignity,
    required this.isSleeping,
    required this.isKismatJaganewala,
    required this.isBenefic,
  });

  final Planet planet;
  final int house;
  final Rashi lalKitabSign;
  final String
  dignity; // 'Own', 'Friend', 'Enemy', 'Exalted', 'Debilitated', 'Neutral'
  final bool isSleeping;
  final bool isKismatJaganewala;
  final bool isBenefic; // Nek (true) vs Manda (false)
}

/// Lal Kitab 9 Karmic Debts (Rinas).
enum LalKitabRinaType {
  pitru('Pitru Rina', 'Ancestral Debt'),
  sway('Sway Rina', 'Self Debt'),
  matri('Matri Rina', 'Mother Debt'),
  patni('Patni / Stri Rina', 'Spouse Debt'),
  sambandhi('Sambandhi Rina', 'Relatives Debt'),
  putri('Putri Rina', 'Daughter Debt'),
  jalimana('Jalimana Rina', 'Cruelty / Oppression Debt'),
  ajanma('Ajanma Rina', 'Unborn / In-laws Debt'),
  kudrati('Kudrati Rina', 'Natural / Divine Debt');

  const LalKitabRinaType(this.name, this.english);
  final String name;
  final String english;
}

class LalKitabRinaResult {
  const LalKitabRinaResult({
    required this.type,
    required this.isPresent,
    required this.reason,
  });

  final LalKitabRinaType type;
  final bool isPresent;
  final String reason;
}

/// Lal Kitab Teva (Horoscope) special classifications.
class LalKitabTevaInfo {
  const LalKitabTevaInfo({
    required this.isDharmi,
    required this.isRatandh,
    required this.isAndhi,
    required this.isNabalig,
  });

  final bool isDharmi;
  final bool isRatandh;
  final bool isAndhi;
  final bool isNabalig;
}

/// A Lal Kitab 35-year Dasha Antardasha period.
class LalKitabAntardasha {
  const LalKitabAntardasha({
    required this.lord,
    required this.startDate,
    required this.endDate,
  });

  final Planet lord;
  final DateTime startDate;
  final DateTime endDate;
}

/// A Lal Kitab 35-year Mahadasha period.
class LalKitabMahadasha {
  const LalKitabMahadasha({
    required this.lord,
    required this.years,
    required this.startDate,
    required this.endDate,
    required this.antardashas,
  });

  final Planet lord;
  final int years;
  final DateTime startDate;
  final DateTime endDate;
  final List<LalKitabAntardasha> antardashas;
}

/// Lal Kitab Annual / Monthly House mapping.
class LalKitabVarshaphalChart {
  const LalKitabVarshaphalChart({
    required this.age,
    required this.planetHouses,
    required this.monthlyCharts,
  });

  final int age;
  final Map<Planet, int> planetHouses;
  final List<Map<Planet, int>> monthlyCharts; // 12 months
}

/// Complete Lal Kitab analysis result.
class LalKitabReport {
  const LalKitabReport({
    required this.planetStatuses,
    required this.tevaInfo,
    required this.rinas,
    required this.dashas,
    this.varshaphal,
  });

  final Map<Planet, LalKitabPlanetStatus> planetStatuses;
  final LalKitabTevaInfo tevaInfo;
  final List<LalKitabRinaResult> rinas;
  final List<LalKitabMahadasha> dashas;
  final LalKitabVarshaphalChart? varshaphal;
}
