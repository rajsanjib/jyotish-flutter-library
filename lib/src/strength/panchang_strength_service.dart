import 'package:jyotish/src/muhurta/chandrabalam.dart';
import 'package:jyotish/src/panchanga/nakshatra.dart';
import 'package:jyotish/src/muhurta/tarabalam.dart';

/// Service for calculating astrological strength metrics (Chandrabalam, Tarabalam).
class PanchangStrengthService {
  /// Calculates Chandrabalam (Moon strength) for all 12 Rashis based on current Moon's Nakshatra.
  ChandrabalamInfo calculateChandrabalam({
    required NakshatraInfo currentMoonNakshatra,
  }) {
    // Determine Moon's Rashi (0-11) based on longitude
    final rashiIndex = (currentMoonNakshatra.longitude / 30).floor();

    final entries = <ChandrabalamEntry>[];
    for (int i = 0; i < 12; i++) {
      // Calculate position of the Moon's Rashi relative to the evaluated Rashi
      // Formula difference logic: From evaluator Rashi (i) to Moon's Rashi
      final position = ((rashiIndex - i + 12) % 12) + 1;

      ChandrabalamLevel level;
      // Depending on the tradition, Chandrabalam is considered strong if Moon is in the
      // 1st, 3rd, 6th, 7th, 10th, or 11th house from the natal Moon / native's Rashi.
      if (const [1, 3, 6, 7, 10, 11].contains(position)) {
        level = ChandrabalamLevel.strong;
      } else if (const [2, 5, 9].contains(position)) {
        level = ChandrabalamLevel.moderate;
      } else {
        level = ChandrabalamLevel.weak;
      }

      entries.add(
        ChandrabalamEntry(rashiIndex: i, level: level, position: position),
      );
    }

    return ChandrabalamInfo(moonRashiIndex: rashiIndex, entries: entries);
  }

  /// Calculates Tarabalam (Star strength) for a specific birth Nakshatra.
  TarabalamInfo calculateTarabalam({
    required int birthNakshatraIndex,
    required NakshatraInfo currentNakshatra,
  }) {
    final currentIndex = currentNakshatra.number - 1; // 0-26

    // Position count from birth nakshatra to current (1-27)
    final count = ((currentIndex - birthNakshatraIndex + 27) % 27) + 1;

    // Group into 9 types (modulo 9, mapped to 0-8)
    final taraIndex = (count - 1) % 9;

    final taraType = TaraType.values[taraIndex];

    return TarabalamInfo(
      currentNakshatraIndex: currentIndex,
      birthNakshatraIndex: birthNakshatraIndex,
      taraType: taraType,
    );
  }

  /// Calculates which Rashi and exact Nakshatra Padas experience **Ashtama Chandra**
  /// (Moon in the 8th Rashi from the native's natal Moon sign).
  AshtamaChandraInfo calculateAshtamaChandra({
    required NakshatraInfo currentMoonNakshatra,
  }) {
    final moonRashi = (currentMoonNakshatra.longitude / 30).floor() % 12;
    final affectedRashi = (moonRashi - 7 + 12) % 12;
    final startGlobalPada = affectedRashi * 9;
    final endGlobalPada = startGlobalPada + 8;

    final grouped = <int, List<int>>{};
    for (int gp = startGlobalPada; gp <= endGlobalPada; gp++) {
      final nakIdx0 = gp ~/ 4;
      final pada = (gp % 4) + 1;
      grouped.putIfAbsent(nakIdx0, () => []).add(pada);
    }

    final ranges = grouped.entries.map((e) {
      final padas = e.value;
      return AshtamaChandraPadaRange(
        nakshatraNumber: e.key + 1,
        nakshatraName: NakshatraInfo.nakshatraNames[e.key],
        startPada: padas.first,
        endPada: padas.last,
      );
    }).toList();

    return AshtamaChandraInfo(
      moonRashiIndex: moonRashi,
      affectedRashiIndex: affectedRashi,
      affectedPadas: ranges,
    );
  }

  /// Returns all 1-based birth Nakshatra numbers (1-27) that have auspicious
  /// Tarabalam when the Moon is in [currentMoonNakshatra].
  List<int> getGoodTarabalamNakshatras({
    required NakshatraInfo currentMoonNakshatra,
  }) {
    final good = <int>[];
    for (int i = 0; i < 27; i++) {
      final info = calculateTarabalam(
        birthNakshatraIndex: i,
        currentNakshatra: currentMoonNakshatra,
      );
      if (info.isAuspicious) {
        good.add(i + 1);
      }
    }
    return good;
  }
}
