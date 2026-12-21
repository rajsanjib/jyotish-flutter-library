import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/models/vedic_chart.dart';

/// Eligibility evaluation for a classical conditional Nakshatra Dasha system.
class DashaEligibility {
  const DashaEligibility({
    required this.systemName,
    required this.totalYears,
    required this.isApplicable,
    required this.condition,
    required this.reason,
  });

  final String systemName;
  final int totalYears;
  final bool isApplicable;
  final String condition;
  final String reason;
}

/// Evaluates classical eligibility conditions for conditional Nakshatra Dasha
/// systems (BPHS) directly from a [VedicChart].
class DashaApplicabilityService {
  const DashaApplicabilityService();

  static double _norm(double v) => ((v % 360) + 360) % 360;
  static int _sign(double lon) => _norm(lon) ~/ 30;
  static int _house(int signIdx, int ascSign) => ((signIdx - ascSign + 12) % 12) + 1;

  /// Evaluates eligibility for the 9 major conditional/universal Dashas.
  List<DashaEligibility> evaluateAll(VedicChart chart) {
    final ascLon = _norm(chart.ascendant);
    final ascSign = _sign(ascLon);
    final ascRashi = Rashi.values[ascSign];
    final sunLon = _norm(chart.planets[Planet.sun]?.longitude ?? 0.0);
    final moonLon = _norm(chart.planets[Planet.moon]?.longitude ?? 0.0);
    final sunHouse = _house(_sign(sunLon), ascSign);

    final navamshaSign = ((ascSign * 9) + ((ascLon % 30) / (30 / 9)).floor()) % 12;
    final navamshaLord = Rashi.values[navamshaSign].lord;

    final lagnaLord = ascRashi.lord;
    final seventhLord = Rashi.values[(ascSign + 6) % 12].lord;
    final tenthLord = Rashi.values[(ascSign + 9) % 12].lord;

    final lagnaLordHouse = _house(
      _sign(chart.planets[lagnaLord]?.longitude ?? 0.0),
      ascSign,
    );
    final seventhLordHouse = _house(
      _sign(chart.planets[seventhLord]?.longitude ?? 0.0),
      ascSign,
    );
    final tenthLordHouse = _house(
      _sign(chart.planets[tenthLord]?.longitude ?? 0.0),
      ascSign,
    );

    final elongation = _norm(moonLon - sunLon);
    final isShukla = elongation < 180;
    final isDay = sunHouse >= 7 && sunHouse <= 12;
    final isOddAsc = ascSign % 2 == 0;
    final isSunHora = (ascLon % 30) < 15 ? isOddAsc : !isOddAsc;

    return [
      DashaEligibility(
        systemName: 'Shodashottari',
        totalYears: 116,
        isApplicable: (isShukla && isDay) || (!isShukla && !isDay),
        condition: 'Shukla Paksha day birth or Krishna Paksha night birth',
        reason: isShukla
            ? (isDay ? 'Shukla Paksha + daytime birth' : 'Shukla Paksha but night birth')
            : (!isDay ? 'Krishna Paksha + nighttime birth' : 'Krishna Paksha but daytime birth'),
      ),
      DashaEligibility(
        systemName: 'Dwadasottari',
        totalYears: 112,
        isApplicable: navamshaLord == Planet.venus,
        condition: 'Lagna in Navamsha of Venus (Taurus or Libra)',
        reason: 'D-9 Lagna is ${Rashi.values[navamshaSign].name} (lord: ${navamshaLord.displayName})',
      ),
      DashaEligibility(
        systemName: 'Panchottari',
        totalYears: 105,
        isApplicable: ascRashi == Rashi.cancer,
        condition: 'Cancer Lagna (ideally in Cancer Dwadashamsha)',
        reason: 'Lagna is ${ascRashi.name}',
      ),
      DashaEligibility(
        systemName: 'Shatabdika',
        totalYears: 100,
        isApplicable: navamshaSign == ascSign,
        condition: 'Vargottama Lagna (same sign in D-1 and D-9)',
        reason: 'D-1: ${ascRashi.name}, D-9: ${Rashi.values[navamshaSign].name}',
      ),
      DashaEligibility(
        systemName: 'Chaturashiti Sama',
        totalYears: 84,
        isApplicable: tenthLordHouse == 10,
        condition: '10th lord placed in the 10th house',
        reason: '10th lord (${tenthLord.displayName}) is in house $tenthLordHouse',
      ),
      DashaEligibility(
        systemName: 'Dwisaptati Sama',
        totalYears: 72,
        isApplicable: lagnaLordHouse == 7 || seventhLordHouse == 1,
        condition: 'Lagna lord in 7th or 7th lord in 1st',
        reason:
            'Lagna lord (${lagnaLord.displayName}) in H$lagnaLordHouse; 7th lord (${seventhLord.displayName}) in H$seventhLordHouse',
      ),
      DashaEligibility(
        systemName: 'Shattrimsha Sama',
        totalYears: 36,
        isApplicable: (isDay && isSunHora) || (!isDay && !isSunHora),
        condition: 'Day birth in Sun Hora or night birth in Moon Hora',
        reason: 'Day=$isDay, SunHora=$isSunHora',
      ),
      DashaEligibility(
        systemName: 'Shasthihayani',
        totalYears: 60,
        isApplicable: sunHouse == 1,
        condition: 'Sun placed in Lagna (1st house)',
        reason: 'Sun is in house $sunHouse',
      ),
      const DashaEligibility(
        systemName: 'Tribhagi',
        totalYears: 40,
        isApplicable: true,
        condition: 'Universal (1/3rd Vimshottari scale)',
        reason: 'Always applicable for short-cycle timing',
      ),
    ];
  }
}
