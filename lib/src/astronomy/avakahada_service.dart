import 'package:jyotish/src/models/avakahada.dart';
import 'package:jyotish/src/models/geographic_location.dart';
import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/models/vedic_chart.dart';
import 'package:jyotish/src/panchanga/nakshatra.dart';
import 'package:jyotish/src/systems/dasha_service.dart';

/// Service for computing the Avakahada Chakra and natal astronomical metadata.
class AvakahadaService {
  const AvakahadaService();

  static const _yoniAnimals = [
    'Horse',
    'Elephant',
    'Sheep',
    'Serpent',
    'Serpent',
    'Dog',
    'Cat',
    'Sheep',
    'Cat',
    'Rat',
    'Rat',
    'Cow',
    'Buffalo',
    'Tiger',
    'Buffalo',
    'Tiger',
    'Deer',
    'Deer',
    'Dog',
    'Monkey',
    'Mongoose',
    'Monkey',
    'Lion',
    'Horse',
    'Lion',
    'Cow',
    'Elephant',
  ];

  static const _devaNaks = {1, 5, 7, 8, 13, 15, 17, 22, 27};
  static const _manushyaNaks = {2, 4, 6, 11, 12, 20, 21, 25, 26};

  static const _adiNadi = {1, 6, 7, 12, 13, 18, 19, 24, 25};
  static const _madhyaNadi = {2, 5, 8, 11, 14, 17, 20, 23, 26};

  /// Computes [AvakahadaChakra] from a calculated [chart], birth [dateTime],
  /// [location], [sunrise], and optional [standardTimezoneOffsetHours].
  AvakahadaChakra calculateAvakahada({
    required VedicChart chart,
    required DateTime dateTime,
    required GeographicLocation location,
    required DateTime sunrise,
    double? ayanamsa,
    double? standardTimezoneOffsetHours,
  }) {
    final moon = chart.getPlanet(Planet.moon)!;
    final sun = chart.getPlanet(Planet.sun)!;
    final moonNakNum = moon.position.nakshatraIndex + 1;
    final nakIdx = moon.position.nakshatraIndex;
    final moonRashi = Rashi.fromLongitude(moon.longitude);
    final lagnaRashi = Rashi.fromLongitude(chart.ascendant);

    final nakInfo = NakshatraInfo(
      number: moonNakNum,
      name: NakshatraInfo.nakshatraNames[nakIdx],
      rulingPlanet: NakshatraInfo.nakshatraLords[nakIdx],
      longitude: moon.longitude,
      pada: moon.position.nakshatraPada,
    );

    final paya = _getNakshatraPaya(moonNakNum);
    final varna = _getRashiVarna(moonRashi);
    final vashya = _getRashiVashya(moonRashi, moon.longitude % 30.0);
    final yoni = _yoniAnimals[nakIdx];
    final gana = _devaNaks.contains(moonNakNum)
        ? 'Deva'
        : (_manushyaNaks.contains(moonNakNum) ? 'Manushya' : 'Rakshasa');
    final nadi = _adiNadi.contains(moonNakNum)
        ? 'Adi'
        : (_madhyaNadi.contains(moonNakNum) ? 'Madhya' : 'Antya');

    final utc = dateTime.toUtc();
    final jd = _dateTimeToJd(utc);
    final t = (jd - 2451545.0) / 36525.0;
    // Mean obliquity (IAU 2006 / Laskar)
    final obliquity =
        23.0 +
        26.0 / 60.0 +
        (21.406 - 46.836769 * t - 0.0001831 * t * t) / 3600.0;

    // Local Sidereal Time in hours
    final gmstDeg =
        (280.46061837 +
            360.98564736629 * (jd - 2451545.0) +
            0.000387933 * t * t) %
        360.0;
    final lstDeg = (gmstDeg + location.longitude + 360.0) % 360.0;
    final lstHours = lstDeg / 15.0;

    // LMT correction in minutes relative to standard meridian
    final tzHours =
        standardTimezoneOffsetHours ??
        (dateTime.isUtc ? 0.0 : dateTime.timeZoneOffset.inMinutes / 60.0);
    final stdMeridian = tzHours * 15.0;
    final lmtCorrMin = (location.longitude - stdMeridian) * 4.0;

    // Ishtakaal in ghatis (1 day = 60 ghatis = 24 hours -> 1 hour = 2.5 ghatis)
    var diffSec = dateTime.difference(sunrise).inSeconds;
    if (diffSec < 0) diffSec += 86400;
    final ishtakaalGhatis = (diffSec / 3600.0) * 2.5;

    final resolvedAyanamsa =
        ayanamsa ??
        (23.85 +
            (dateTime.year - 2000 + (dateTime.month - 1) / 12.0) *
                50.29 /
                3600.0);
    final sunTropLon = (sun.longitude + resolvedAyanamsa) % 360.0;
    final sunSignIndian = Rashi.fromLongitude(sun.longitude);
    final sunSignWestern = Rashi.fromLongitude(sunTropLon);

    // Vimshottari balance at birth
    final dashaService = DashaService();
    final vim = dashaService.calculateVimshottariDasha(
      moonLongitude: moon.longitude,
      birthDateTime: dateTime,
    );
    final firstMd = vim.allMahadashas.first;
    final balDays = firstMd.endDate.difference(dateTime).inDays;
    final y = balDays ~/ 365;
    final m = (balDays % 365) ~/ 30;
    final d = (balDays % 365) % 30;
    final dashaBal =
        '${firstMd.lord?.displayName ?? firstMd.lordName} ${y}y ${m}m ${d}d';

    return AvakahadaChakra(
      paya: paya,
      varna: varna,
      yoni: yoni,
      gana: gana,
      vashya: vashya,
      nadi: nadi,
      lagna: lagnaRashi,
      lagnaLord: lagnaRashi.lord,
      rashi: moonRashi,
      rashiLord: moonRashi.lord,
      nakshatra: nakInfo,
      nakshatraPada: moon.position.nakshatraPada,
      nakshatraLord: NakshatraInfo.nakshatraLords[nakIdx],
      sunSignIndian: sunSignIndian,
      sunSignWestern: sunSignWestern,
      julianDay: jd,
      ayanamsa: resolvedAyanamsa,
      obliquityOfEcliptic: obliquity,
      siderealTimeHours: lstHours,
      lmtCorrectionMinutes: lmtCorrMin,
      ishtakaalGhatis: ishtakaalGhatis,
      dashaBalanceDescription: dashaBal,
    );
  }

  static PayaType _getNakshatraPaya(int nakNum) {
    if (nakNum == 1 || nakNum == 2 || nakNum == 27) return PayaType.gold;
    if (nakNum >= 7 && nakNum <= 18) return PayaType.silver;
    if (nakNum >= 19 && nakNum <= 25) return PayaType.copper;
    return PayaType.iron; // 3, 4, 5, 6, 26
  }

  static String _getRashiVarna(Rashi rashi) {
    return switch (rashi) {
      Rashi.cancer || Rashi.scorpio || Rashi.pisces => 'Brahmin',
      Rashi.aries || Rashi.leo || Rashi.sagittarius => 'Kshatriya',
      Rashi.taurus || Rashi.virgo || Rashi.capricorn => 'Vaishya',
      Rashi.gemini || Rashi.libra || Rashi.aquarius => 'Shudra',
    };
  }

  static String _getRashiVashya(Rashi rashi, double degInSign) {
    return switch (rashi) {
      Rashi.aries || Rashi.taurus => 'Chatushpada',
      Rashi.gemini || Rashi.virgo || Rashi.libra || Rashi.aquarius => 'Manav',
      Rashi.cancer || Rashi.pisces => 'Jalachara',
      Rashi.leo => 'Vanachara',
      Rashi.scorpio => 'Keeta',
      Rashi.sagittarius => degInSign < 15.0 ? 'Manav' : 'Chatushpada',
      Rashi.capricorn => degInSign < 15.0 ? 'Chatushpada' : 'Jalachara',
    };
  }

  static double _dateTimeToJd(DateTime utc) {
    int y = utc.year;
    int m = utc.month;
    final double d =
        utc.day + (utc.hour + (utc.minute + utc.second / 60.0) / 60.0) / 24.0;
    if (m <= 2) {
      y -= 1;
      m += 12;
    }
    final a = y ~/ 100;
    final b = 2 - a + (a ~/ 4);
    return (365.25 * (y + 4716)).floor() +
        (30.6001 * (m + 1)).floor() +
        d +
        b -
        1524.5;
  }
}
