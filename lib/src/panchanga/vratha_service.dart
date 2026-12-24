import 'package:jyotish/src/astronomy/astrology_time_service.dart';
import 'package:jyotish/src/astronomy/ephemeris_service.dart';
import 'package:jyotish/src/models/calculation_flags.dart';
import 'package:jyotish/src/models/geographic_location.dart';
import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/panchanga/panchanga.dart';
import 'package:jyotish/src/panchanga/panchanga_service.dart';
import 'package:jyotish/src/panchanga/vratha.dart';

/// Service for calculating Vedic Vrathas (Ekadashi, Pradosham, Sankashti,
/// Amavasya, Purnima, Masa Shivaratri, Vinayaka Chaturthi, Durgashtami) and
/// exact solar Sankranti ingress dates.
class VrathaService {
  VrathaService(this._ephemerisService, this._panchangaService);

  final EphemerisService _ephemerisService;
  final PanchangaService _panchangaService;

  static const Set<VrathaType> _defaultVrathaTypes = {
    VrathaType.ekadashi,
    VrathaType.pradosham,
    VrathaType.sankashtiChaturthi,
    VrathaType.vinayakaChaturthi,
    VrathaType.amavasya,
    VrathaType.purnima,
    VrathaType.masaShivaratri,
    VrathaType.durgashtami,
  };

  /// Finds the next solar Sankranti (sidereal sign ingress) after [startDate].
  Future<SankrantiInfo> getNextSankranti({
    required DateTime startDate,
    required GeographicLocation location,
    SiderealMode ayanamsa = SiderealMode.lahiri,
  }) async {
    final flags = CalculationFlags.sidereal(ayanamsa);
    final startRashi = await _sunRashiAt(startDate, location, flags);

    var probe = startDate;
    for (var day = 0; day < 40; day++) {
      final next = probe.add(const Duration(days: 1));
      final nextRashi = await _sunRashiAt(next, location, flags);
      if (nextRashi != startRashi) {
        final ingress = await _bisectIngress(
          probe,
          next,
          startRashi,
          location,
          flags,
        );
        return SankrantiInfo(
          rashi: nextRashi,
          previousRashi: startRashi,
          ingressTime: ingress,
        );
      }
      probe = next;
    }

    throw StateError('Could not locate next Sankranti within 40 days');
  }

  /// Returns all solar Sankrantis between [startDate] and [endDate] inclusive.
  Future<List<SankrantiInfo>> getSankrantisInRange({
    required DateTime startDate,
    required DateTime endDate,
    required GeographicLocation location,
    SiderealMode ayanamsa = SiderealMode.lahiri,
  }) async {
    final results = <SankrantiInfo>[];
    var cursor = startDate;
    while (!cursor.isAfter(endDate)) {
      final next = await getNextSankranti(
        startDate: cursor,
        location: location,
        ayanamsa: ayanamsa,
      );
      if (next.ingressTime.isAfter(endDate)) break;
      results.add(next);
      cursor = next.ingressTime.add(const Duration(hours: 12));
    }
    return results;
  }

  /// Finds all matching Vratha occurrences between [startDate] and [endDate].
  ///
  /// Uses sunrise-anchored Tithi evaluation (and sunset-anchored Tithi 13/28
  /// for Pradosham, matching PyJHora `vratha.py`).
  Future<List<VrathaOccurrence>> getVrathasInRange({
    required DateTime startDate,
    required DateTime endDate,
    required GeographicLocation location,
    Set<VrathaType>? types,
    SiderealMode ayanamsa = SiderealMode.lahiri,
  }) async {
    final activeTypes = types ?? _defaultVrathaTypes;
    final tz = location.timezone ?? 'UTC';
    final results = <VrathaOccurrence>[];

    var day = DateTime(startDate.year, startDate.month, startDate.day);
    final lastDay = DateTime(endDate.year, endDate.month, endDate.day);
    final seenTithiKeys = <String>{};

    while (!day.isAfter(lastDay)) {
      final (srUtc, ssUtc) = await _ephemerisService.getSunriseSunset(
        date: day,
        location: location,
        hinduRising: true,
      );
      final sunrise = srUtc != null
          ? AstrologyTimeService.utcToLocal(srUtc, tz)
          : day.add(const Duration(hours: 6));
      final sunset = ssUtc != null
          ? AstrologyTimeService.utcToLocal(ssUtc, tz)
          : day.add(const Duration(hours: 18));

      final tithiSr = await _panchangaService.getTithi(
        dateTime: sunrise.add(const Duration(minutes: 1)),
        location: location,
      );
      final tithiSs = await _panchangaService.getTithi(
        dateTime: sunset,
        location: location,
      );

      void recordTithi(TithiInfo ti, {DateTime? exact}) {
        VrathaType? type;
        String? label;
        switch (ti.number) {
          case 4:
            type = VrathaType.vinayakaChaturthi;
            label = 'Vinayaka Chaturthi';
          case 8:
            type = VrathaType.durgashtami;
            label = 'Durgashtami';
          case 11:
            type = VrathaType.ekadashi;
            label = 'Shukla Ekadashi';
          case 15:
            type = VrathaType.purnima;
            label = 'Purnima';
          case 19:
            type = VrathaType.sankashtiChaturthi;
            label = 'Sankashti Chaturthi';
          case 26:
            type = VrathaType.ekadashi;
            label = 'Krishna Ekadashi';
          case 29:
            type = VrathaType.masaShivaratri;
            label = 'Masa Shivaratri';
          case 30:
            type = VrathaType.amavasya;
            label = 'Amavasya';
        }
        if (type == null || label == null || !activeTypes.contains(type)) {
          return;
        }
        // Deduplicate same tithi spanning consecutive sunrise/sunset checks
        // within a ~5-day window while catching Kshaya tithis active at sunset.
        final bucket = day.millisecondsSinceEpoch ~/ (5 * 86400000);
        final key = '${type.name}_${ti.number}_$bucket';
        if (!seenTithiKeys.add(key)) return;
        results.add(
          VrathaOccurrence(
            type: type,
            name: label,
            date: day,
            tithiNumber: ti.number,
            tithiName: ti.name,
            paksha: ti.paksha,
            exactTime: exact,
          ),
        );
      }

      recordTithi(tithiSr);
      if (tithiSs.number != tithiSr.number) {
        // Also catches Kshaya Tithi (starts after sunrise, ends before next sunrise)
        recordTithi(tithiSs);
      }

      if (activeTypes.contains(VrathaType.pradosham)) {
        // Pradosha Kaala spans ~2.4 hours after sunset; check sunset and mid-Pradosha.
        final tithiPradosha = (tithiSs.number == 13 || tithiSs.number == 28)
            ? tithiSs
            : await _panchangaService.getTithi(
                dateTime: sunset.add(const Duration(minutes: 90)),
                location: location,
              );
        if (tithiPradosha.number == 13 || tithiPradosha.number == 28) {
          final prefix = tithiPradosha.number == 13 ? 'Shukla' : 'Krishna';
          results.add(
            VrathaOccurrence(
              type: VrathaType.pradosham,
              name: '$prefix Pradosham',
              date: day,
              tithiNumber: tithiPradosha.number,
              tithiName: tithiPradosha.name,
              paksha: tithiPradosha.paksha,
              exactTime: sunset,
            ),
          );
        }
      }

      day = day.add(const Duration(days: 1));
    }

    if (activeTypes.contains(VrathaType.sankranti)) {
      final sankrantis = await getSankrantisInRange(
        startDate: startDate,
        endDate: endDate,
        location: location,
        ayanamsa: ayanamsa,
      );
      for (final s in sankrantis) {
        results.add(
          VrathaOccurrence(
            type: VrathaType.sankranti,
            name: s.name,
            date: DateTime(
              s.ingressTime.year,
              s.ingressTime.month,
              s.ingressTime.day,
            ),
            exactTime: s.ingressTime,
          ),
        );
      }
      results.sort((a, b) => a.date.compareTo(b.date));
    }

    return results;
  }

  Future<List<VrathaOccurrence>> getEkadashis({
    required DateTime startDate,
    required DateTime endDate,
    required GeographicLocation location,
  }) => getVrathasInRange(
    startDate: startDate,
    endDate: endDate,
    location: location,
    types: const {VrathaType.ekadashi},
  );

  Future<List<VrathaOccurrence>> getPradoshams({
    required DateTime startDate,
    required DateTime endDate,
    required GeographicLocation location,
  }) => getVrathasInRange(
    startDate: startDate,
    endDate: endDate,
    location: location,
    types: const {VrathaType.pradosham},
  );

  Future<List<VrathaOccurrence>> getSankashtiChaturthis({
    required DateTime startDate,
    required DateTime endDate,
    required GeographicLocation location,
  }) => getVrathasInRange(
    startDate: startDate,
    endDate: endDate,
    location: location,
    types: const {VrathaType.sankashtiChaturthi},
  );

  Future<List<VrathaOccurrence>> getAmavasyas({
    required DateTime startDate,
    required DateTime endDate,
    required GeographicLocation location,
  }) => getVrathasInRange(
    startDate: startDate,
    endDate: endDate,
    location: location,
    types: const {VrathaType.amavasya},
  );

  Future<List<VrathaOccurrence>> getPurnimas({
    required DateTime startDate,
    required DateTime endDate,
    required GeographicLocation location,
  }) => getVrathasInRange(
    startDate: startDate,
    endDate: endDate,
    location: location,
    types: const {VrathaType.purnima},
  );

  Future<Rashi> _sunRashiAt(
    DateTime when,
    GeographicLocation location,
    CalculationFlags flags,
  ) async {
    final pos = await _ephemerisService.calculatePlanetPosition(
      planet: Planet.sun,
      dateTime: when,
      location: location,
      flags: flags,
    );
    return Rashi.fromLongitude(pos.longitude);
  }

  Future<DateTime> _bisectIngress(
    DateTime low,
    DateTime high,
    Rashi beforeRashi,
    GeographicLocation location,
    CalculationFlags flags,
  ) async {
    var lo = low;
    var hi = high;
    // 20 iterations on 24h -> < 0.1 second precision
    for (var i = 0; i < 20; i++) {
      final midMs =
          lo.millisecondsSinceEpoch +
          ((hi.millisecondsSinceEpoch - lo.millisecondsSinceEpoch) ~/ 2);
      final mid = DateTime.fromMillisecondsSinceEpoch(midMs, isUtc: lo.isUtc);
      final r = await _sunRashiAt(mid, location, flags);
      if (r == beforeRashi) {
        lo = mid;
      } else {
        hi = mid;
      }
    }
    return hi;
  }
}
