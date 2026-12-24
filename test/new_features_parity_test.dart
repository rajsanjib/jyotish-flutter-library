import 'package:flutter_test/flutter_test.dart';
import 'package:jyotish/jyotish.dart';
import 'package:path/path.dart' as p;

void main() {
  late Jyotish jyotish;

  const delhi = GeographicLocation(
    latitude: 28.6139,
    longitude: 77.2090,
    altitude: 216.0,
    timezone: 'Asia/Kolkata',
  );

  setUpAll(() async {
    jyotish = Jyotish();
    await jyotish.initialize(ephemerisPath: p.absolute('ephe'));
  });

  group('Upagrahas & Special Points (togglable)', () {
    final dt = DateTime(2026, 12, 3, 10, 0, 0);

    test('includeUpagrahas defaults to false and toggles on cleanly', () async {
      final chartOff = await jyotish.calculateVedicChart(
        dateTime: dt,
        location: delhi,
        flags: CalculationFlags.modernPrecision(),
      );
      expect(chartOff.upagrahas, isNull);

      final chartOn = await jyotish.calculateVedicChart(
        dateTime: dt,
        location: delhi,
        includeUpagrahas: true,
        flags: CalculationFlags.modernPrecision(),
      );
      expect(chartOn.upagrahas, isNotNull);
      final u = chartOn.upagrahas!;
      expect(u.upagrahas.length, equals(11));

      // Verify all 5 Aprakasha grahas
      final sun = chartOn.getPlanet(Planet.sun)!.longitude;
      final dhooma = u[UpagrahaType.dhooma]!.longitude;
      final vyatipata = u[UpagrahaType.vyatipata]!.longitude;
      final parivesha = u[UpagrahaType.parivesha]!.longitude;
      final indrachapa = u[UpagrahaType.indrachapa]!.longitude;
      final upaketu = u[UpagrahaType.upaketu]!.longitude;

      expect(dhooma, closeTo((sun + 133.33333333333334) % 360, 1e-4));
      expect(vyatipata, closeTo((360 - dhooma) % 360, 1e-4));
      expect(parivesha, closeTo((vyatipata + 180) % 360, 1e-4));
      expect(indrachapa, closeTo((360 - parivesha) % 360, 1e-4));
      expect(upaketu, closeTo((sun - 30 + 360) % 360, 1e-4));

      // Mandi is distinct from Gulika
      final gulika = u[UpagrahaType.gulika]!.longitude;
      final mandi = u[UpagrahaType.mandi]!.longitude;
      expect((gulika - mandi).abs(), greaterThan(0.1));

      // Special points
      final sp = u.specialPoints;
      expect(sp.bhriguBindu, inInclusiveRange(0.0, 360.0));
      expect(sp.yogiSphuta, inInclusiveRange(0.0, 360.0));
      expect(
        sp.avayogiSphuta,
        closeTo((sp.yogiSphuta + 186.66666666666666) % 360, 1e-4),
      );
      expect(sp.beejaSphuta, inInclusiveRange(0.0, 360.0));
      expect(sp.kshetraSphuta, inInclusiveRange(0.0, 360.0));
    });
  });

  group('Pancha Pakshi Shastra', () {
    test('getBirthBird and 24h schedule match PyJHora sequence', () async {
      expect(
        jyotish.panchaPakshi.getBirthBird(
          nakshatraNumber: 1,
          paksha: Paksha.shukla,
        ),
        equals(PakshiBird.vulture),
      );
      expect(
        jyotish.panchaPakshi.getBirthBird(
          nakshatraNumber: 1,
          paksha: Paksha.krishna,
        ),
        equals(PakshiBird.peacock),
      );

      final schedule = await jyotish.panchaPakshi.calculateSchedule(
        dateTime: DateTime(2026, 12, 3, 10, 0, 0),
        location: delhi,
        birthBird: PakshiBird.vulture,
      );
      expect(schedule.yamas.length, equals(10));
      expect(schedule.dayYamas.length, equals(5));
      expect(schedule.nightYamas.length, equals(5));
      expect(schedule.currentYama, isNotNull);

      // 2026-12-03 is Thursday, Krishna Paksha; Vulture day sequence:
      // Ruling, Walking, Eating, Dying, Sleeping
      expect(
        schedule.dayYamas.map((y) => y.activity).toList(),
        equals([
          PakshiActivity.ruling,
          PakshiActivity.walking,
          PakshiActivity.eating,
          PakshiActivity.dying,
          PakshiActivity.sleeping,
        ]),
      );
      // Night sequence: Walking, Dying, Ruling, Eating, Sleeping
      expect(
        schedule.nightYamas.map((y) => y.activity).toList(),
        equals([
          PakshiActivity.walking,
          PakshiActivity.dying,
          PakshiActivity.ruling,
          PakshiActivity.eating,
          PakshiActivity.sleeping,
        ]),
      );
    });
  });

  group('Vratha & Sankranti Calculator', () {
    test('getNextSankranti finds Dhanu Sankranti on 2026-12-16', () async {
      final sankranti = await jyotish.vratha.getNextSankranti(
        startDate: DateTime(2026, 12, 3, 10, 0),
        location: delhi,
      );
      expect(sankranti.rashi, equals(Rashi.sagittarius));
      expect(sankranti.ingressTime.year, equals(2026));
      expect(sankranti.ingressTime.month, equals(12));
      expect(sankranti.ingressTime.day, equals(16));
    });

    test(
      'getVrathasInRange finds Ekadashi, Pradosham, Amavasya, Purnima in Dec 2026',
      () async {
        final vrathas = await jyotish.vratha.getVrathasInRange(
          startDate: DateTime(2026, 12, 1),
          endDate: DateTime(2026, 12, 31),
          location: delhi,
          types: {
            VrathaType.ekadashi,
            VrathaType.pradosham,
            VrathaType.amavasya,
            VrathaType.purnima,
            VrathaType.sankranti,
          },
        );
        expect(
          vrathas.where((v) => v.type == VrathaType.ekadashi).length,
          greaterThanOrEqualTo(2),
        );
        expect(
          vrathas.where((v) => v.type == VrathaType.pradosham).length,
          greaterThanOrEqualTo(2),
        );
        expect(
          vrathas.where((v) => v.type == VrathaType.amavasya).length,
          equals(1),
        );
        expect(
          vrathas.where((v) => v.type == VrathaType.purnima).length,
          equals(1),
        );
        expect(
          vrathas.where((v) => v.type == VrathaType.sankranti).length,
          equals(1),
        );
      },
    );
  });
}
