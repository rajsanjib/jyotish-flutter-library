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

  // December 03, 2026 (Thursday) — verified against DrikPanchang New Delhi
  final dec3NoonUtc = DateTime.utc(2026, 12, 3, 6, 30); // 12:00 PM IST

  setUpAll(() async {
    jyotish = Jyotish();
    await jyotish.initialize(ephemerisPath: p.absolute('ephe'));
  });

  group('Calendar Epochs & Drik/Vedic Ritu/Ayana', () {
    test('getCalendarEpochs matches DrikPanchang for Dec 03, 2026', () async {
      final epochs = await jyotish.getCalendarEpochs(
        dateTime: dec3NoonUtc,
        location: delhi,
      );
      expect(epochs.kaliyugaYear, 5127);
      expect(epochs.kaliAhargana, 1872912);
      expect(epochs.julianDay, closeTo(2461377.5, 0.001));
      expect(epochs.modifiedJulianDay, closeTo(61377.0, 0.001));
      expect(epochs.rataDie, 739953);
      expect(epochs.julianCalendarYear, 2026);
      expect(epochs.julianCalendarMonth, 11);
      expect(epochs.julianCalendarDay, 20);
      expect(epochs.nationalCivilShakaYear, 1948);
      expect(epochs.nationalCivilMonthName, 'Margashirsha');
      expect(epochs.nationalCivilDay, 12);
      expect(epochs.nationalNirayanaShakaYear, 1948);
      expect(epochs.nationalNirayanaMonthName, 'Margashirsha');
      expect(epochs.nationalNirayanaDay, 18);
    });

    test(
      'getDrikRitu and getVedicAyana return Hemanta & Dakshinayana',
      () async {
        final drikRitu = await jyotish.getDrikRitu(
          dateTime: dec3NoonUtc,
          location: delhi,
        );
        final vedicAyana = await jyotish.getVedicAyana(
          dateTime: dec3NoonUtc,
          location: delhi,
        );
        expect(drikRitu, Ritu.hemanta);
        expect(vedicAyana, Ayana.dakshinayana);
      },
    );

    test('getMantriMandala matches Vikram Samvat 2083 (2026)', () async {
      final mandala = await jyotish.getMantriMandala(
        gregorianYear: 2026,
        location: delhi,
      );
      expect(mandala.vikramSamvat, 2083);
      expect(mandala.raja, Planet.jupiter);
      expect(mandala.mantri, Planet.mars);
      expect(mandala.sasyadhipati, Planet.jupiter);
      expect(mandala.dhanadhipati, Planet.jupiter);
      expect(mandala.rasadhipati, Planet.saturn);
      expect(mandala.senadhipati, Planet.moon);
      expect(mandala.dhanyadhipati, Planet.mercury);
      expect(mandala.meghadhipati, Planet.moon);
      expect(mandala.nirasadhipati, Planet.jupiter);
      expect(mandala.phaladhipati, Planet.moon);
    });
  });

  group('Day/Night Metrics, Auspicious & Inauspicious Timings', () {
    test('DayNightMetrics & Vijaya/Godhuli/Sandhya/Nishita Muhurtas', () async {
      final metrics = await jyotish.calculateDayNightMetrics(
        date: dec3NoonUtc,
        location: delhi,
      );
      expect(metrics.dinamana.inHours, 10);
      expect(metrics.ratrimana.inHours, 13);
      expect(metrics.madhyahna.isAfter(metrics.sunrise), isTrue);
      expect(metrics.madhyahna.isBefore(metrics.sunset), isTrue);

      final vijaya = await jyotish.calculateVijayaMuhurta(
        date: dec3NoonUtc,
        location: delhi,
      );
      final godhuli = await jyotish.calculateGodhuliMuhurta(
        date: dec3NoonUtc,
        location: delhi,
      );
      final pratah = await jyotish.calculatePratahSandhya(
        date: dec3NoonUtc,
        location: delhi,
      );
      final sayahna = await jyotish.calculateSayahnaSandhya(
        date: dec3NoonUtc,
        location: delhi,
      );
      final nishita = await jyotish.calculateNishitaMuhurta(
        date: dec3NoonUtc,
        location: delhi,
      );

      expect(vijaya.start.isAfter(metrics.madhyahna), isTrue);
      expect(godhuli.contains(metrics.sunset), isTrue);
      expect(pratah.end, metrics.sunrise);
      expect(sayahna.start, metrics.sunset);
      expect(nishita.start.isAfter(metrics.sunset), isTrue);
      expect(nishita.end.isBefore(metrics.nextSunrise), isTrue);
    });

    test('Karana end time and daily transition schedules', () async {
      final karanaEnd = await jyotish.getKaranaEndTime(
        dateTime: dec3NoonUtc,
        location: delhi,
      );
      expect(karanaEnd.isAfter(dec3NoonUtc), isTrue);

      final tithis = await jyotish.getDailyTithiTransitions(
        date: dec3NoonUtc,
        location: delhi,
      );
      final karanas = await jyotish.getDailyKaranaTransitions(
        date: dec3NoonUtc,
        location: delhi,
      );
      final nakPadas = await jyotish.getDailyNakshatraPadaTransitions(
        date: dec3NoonUtc,
        location: delhi,
      );
      final suryaNaks = await jyotish.getDailySuryaNakshatraTransitions(
        date: dec3NoonUtc,
        location: delhi,
      );

      expect(tithis.length, greaterThanOrEqualTo(2));
      expect(karanas.length, greaterThanOrEqualTo(2));
      expect(nakPadas.length, greaterThanOrEqualTo(3));
      expect(suryaNaks.length, greaterThanOrEqualTo(1));
    });
  });

  group('Anandadi, Tamil Yoga, Jeevanama, Netrama, Nivas/Shool, Baana, Aadal/Vidaal', () {
    test(
      'Anandadi, Tamil Yoga, Jeevanama, Netrama, Bhadravasa, Nakshatra Shool',
      () {
        // Thursday (4), Uttara Phalguni (12 -> 28-idx 11), Hasta (13 -> 28-idx 12)
        final anandadiUP = jyotish.getAnandadiYoga(
          weekday: 4,
          nakshatra28Index: 11,
        );
        final anandadiHasta = jyotish.getAnandadiYoga(
          weekday: 4,
          nakshatra28Index: 12,
        );
        expect(anandadiUP.name, 'Matanga');
        expect(anandadiHasta.name, 'Rakshasa');

        expect(
          jyotish.getTamilYoga(weekday: 4, nakshatraNumber: 12),
          TamilYogaType.amrita,
        );
        expect(
          jyotish.getTamilYoga(weekday: 4, nakshatraNumber: 13),
          TamilYogaType.marana,
        );

        // Sun in Jyeshtha (18), Moon in Hasta (13) -> Half Life, One Eye
        expect(
          jyotish.getJeevanama(sunNakshatraNumber: 18, moonNakshatraNumber: 13),
          JeevanamaLevel.half,
        );
        expect(
          jyotish.getNetrama(sunNakshatraNumber: 18, moonNakshatraNumber: 13),
          NetramaLevel.oneEye,
        );

        // Moon in Kanya (5) with Vishti Karana -> Patala
        expect(
          jyotish.getBhadravasa(moonRashiIndex: 5, isVishtiKarana: true),
          BhadravasaLocation.patala,
        );

        // Uttara Phalguni (12) -> North; Hasta (13) -> null
        expect(
          jyotish.getNakshatraShool(nakshatraNumber: 12).direction,
          'North',
        );
        expect(
          jyotish.getNakshatraShool(nakshatraNumber: 13).hasShool,
          isFalse,
        );
      },
    );

    test(
      'Aadal/Vidaal Yoga, Baana, Vinchhudo, Monthly Panchaka, Ganda Moola, Ashtama Chandra',
      () async {
        final t0 = DateTime.utc(2026, 12, 3, 1, 28);
        final t1 = DateTime.utc(2026, 12, 3, 2, 3);
        final t2 = DateTime.utc(2026, 12, 3, 3, 53);
        final t3 = DateTime.utc(2026, 12, 4, 1, 29);

        final aadalVidaal = jyotish.calculateAadalVidaalYogas(
          sunNakshatra28Periods: [
            (16, t0, t1), // Anuradha
            (17, t1, t3), // Jyeshtha
          ],
          moonNakshatra28Periods: [
            (11, t0, t2), // Uttara Phalguni
            (12, t2, t3), // Hasta
          ],
        );
        expect(aadalVidaal.length, 3);
        expect(aadalVidaal[0].type, AadalVidaalYogaType.vidaal);
        expect(aadalVidaal[1].type, AadalVidaalYogaType.aadal);
        expect(aadalVidaal[2].type, AadalVidaalYogaType.vidaal);

        final baana = jyotish.calculateBaana(
          tithiNumber: 25,
          weekday: 5,
          nakshatraNumber: 13,
          lagnaRashiIndex: 0,
        );
        expect(baana.type, BaanaType.roga);

        expect(jyotish.isVinchhudo(moonLongitude: 220.0), isTrue);
        expect(jyotish.isVinchhudo(moonLongitude: 165.0), isFalse);
        expect(jyotish.isGandaMoolaNakshatra(nakshatraNumber: 18), isTrue);
        expect(jyotish.isGandaMoolaNakshatra(nakshatraNumber: 13), isFalse);
        expect(
          jyotish
              .calculateMonthlyPanchaka(moonLongitude: 315.0, weekday: 0)
              .type,
          PanchakaType.roga,
        );

        final nak = await jyotish.getNakshatra(
          dateTime: dec3NoonUtc,
          location: delhi,
        );
        final ashtama = jyotish.calculateAshtamaChandra(
          currentMoonNakshatra: nak,
        );
        expect(ashtama.affectedRashiIndex, 10); // Kumbha
        expect(ashtama.affectedPadas.length, 3);
        expect(ashtama.affectedPadas[0].nakshatraName, 'Dhanishta');
        expect(ashtama.affectedPadas[0].startPada, 3);
        expect(ashtama.affectedPadas[0].endPada, 4);
        expect(ashtama.affectedPadas[1].nakshatraName, 'Shatabhisha');
        expect(ashtama.affectedPadas[2].nakshatraName, 'Purva Bhadrapada');
        expect(ashtama.affectedPadas[2].startPada, 1);
        expect(ashtama.affectedPadas[2].endPada, 3);
      },
    );

    test(
      'Jyotish facade exposes Dishashool, Vasa, Panchaka, Varjyam, AmritKalam, SpecialYogas, TithiOccurrenceType',
      () async {
        final metrics = await jyotish.calculateDayNightMetrics(
          date: dec3NoonUtc,
          location: delhi,
        );
        final nak = await jyotish.getNakshatra(
          dateTime: dec3NoonUtc,
          location: delhi,
        );
        final nakStart = dec3NoonUtc.subtract(const Duration(hours: 6));
        final nakEnd = dec3NoonUtc.add(const Duration(hours: 18));

        expect(jyotish.getDishashool(date: dec3NoonUtc).direction, 'South');
        expect(jyotish.getRahuVasa(nakshatra: nak).location, isNotEmpty);
        expect(
          jyotish.getChandraVasa(moonLongitude: nak.longitude).location,
          isNotEmpty,
        );
        expect(
          jyotish
              .calculatePanchakaRahita(
                tithiNumber: 25,
                weekday: 5,
                nakshatraNumber: 13,
                lagnaRashiIndex: 0,
              )
              .type,
          PanchakaType.roga,
        );
        expect(
          jyotish.calculateVarjyam(
            nakshatra: nak,
            nakshatraStart: nakStart,
            nakshatraEnd: nakEnd,
          ),
          isNotNull,
        );
        expect(
          jyotish.calculateAmritKalam(
            nakshatra: nak,
            nakshatraStart: nakStart,
            nakshatraEnd: nakEnd,
          ),
          isNotNull,
        );
        expect(
          jyotish.calculateDurmuhurtam(
            date: dec3NoonUtc,
            sunrise: metrics.sunrise,
            sunset: metrics.sunset,
          ),
          isNotEmpty,
        );
        expect(
          await jyotish.getTithiOccurrenceType(
            date: dec3NoonUtc,
            location: delhi,
          ),
          TithiOccurrenceType.normal,
        );

        // Verify calculateMuhurta populates both varjyam and specialYogas
        final muhurta = jyotish.calculateMuhurta(
          date: dec3NoonUtc,
          sunrise: metrics.sunrise,
          sunset: metrics.sunset,
          location: delhi,
          tithiPeriods: [(25, metrics.sunrise, metrics.nextSunrise)],
          nakshatraPeriods: [(nak.number, nakStart, nakEnd)],
          sunNakshatraPeriods: [(18, metrics.sunrise, metrics.nextSunrise)],
        );
        expect(muhurta.inauspiciousPeriods.varjyam, isNotNull);
        expect(
          jyotish
              .calculateSpecialYogas(
                date: dec3NoonUtc,
                sunrise: metrics.sunrise,
                tithiPeriods: [(1, metrics.sunrise, metrics.nextSunrise)],
                nakshatraPeriods: [(19, metrics.sunrise, metrics.nextSunrise)],
              )
              .any((y) => y.type == SpecialYogaType.jwalamukhi),
          isTrue,
        );

        // Samvatsara transition, Homahuti deity, Surya Baana, Good Tarabalam, Surya Pada, Panchaka Rahita schedule
        final samvatTrans = jyotish.getSamvatsaraTransition(
          gregorianYear: 2026,
        );
        expect(samvatTrans.currentSamvatsara, 'Siddharthi');
        expect(samvatTrans.nextSamvatsara, 'Raudra');
        expect(samvatTrans.transitionTime, DateTime.utc(2026, 4, 21, 10, 23));

        expect(
          jyotish.getHomahutiDeity(weekday: 4, nakshatraNumber: 12),
          Planet.meanNode,
        );

        expect(
          jyotish.calculateSuryaBaana(sunLongitude: 227.5).type,
          BaanaType.roga,
        );

        final goodTara = jyotish.getGoodTarabalamNakshatras(
          currentMoonNakshatra: nak,
        );
        expect(goodTara.length, 15);

        final suryaPadas = await jyotish.getDailySuryaPadaTransitions(
          date: dec3NoonUtc,
          location: delhi,
        );
        expect(suryaPadas, isNotEmpty);

        final panchakaSchedule = await jyotish.getDailyPanchakaRahitaSchedule(
          date: dec3NoonUtc,
          location: delhi,
        );
        expect(panchakaSchedule.length, greaterThanOrEqualTo(12));

        // Maitreya Yoga (Tuesday + Ashwini + Mesha Lagna / Tuesday + Anuradha + Vrishchika Lagna)
        final tuesday = DateTime.utc(2026, 12, 1, 1, 30); // Tuesday
        final tueSunrise = DateTime.utc(2026, 12, 1, 1, 26);
        final tueNextSunrise = DateTime.utc(2026, 12, 2, 1, 27);
        final maitreyaYogas = jyotish.calculateSpecialYogas(
          date: tuesday,
          sunrise: tueSunrise,
          tithiPeriods: [(23, tueSunrise, tueNextSunrise)],
          nakshatraPeriods: [(1, tueSunrise, tueNextSunrise)],
          lagnaPeriods: [
            (
              0,
              tueSunrise.add(const Duration(hours: 4)),
              tueSunrise.add(const Duration(hours: 6)),
            ),
          ],
        );
        expect(
          maitreyaYogas.any((y) => y.type == SpecialYogaType.maitreya),
          isTrue,
        );

        // Gajachchhaya Yoga (Sun in Hasta 13 + Krishna Trayodashi 28 + Moon in Magha 10,
        // or Sun in Hasta 13 + Amavasya 30 + Moon in Hasta 13)
        final gajaTrayodashi = jyotish.calculateSpecialYogas(
          date: dec3NoonUtc,
          sunrise: metrics.sunrise,
          tithiPeriods: [(28, metrics.sunrise, metrics.nextSunrise)],
          nakshatraPeriods: [(10, metrics.sunrise, metrics.nextSunrise)],
          sunNakshatraPeriods: [(13, metrics.sunrise, metrics.nextSunrise)],
        );
        expect(
          gajaTrayodashi.any((y) => y.type == SpecialYogaType.gajachchhaya),
          isTrue,
        );

        final gajaAmavasya = jyotish.calculateSpecialYogas(
          date: dec3NoonUtc,
          sunrise: metrics.sunrise,
          tithiPeriods: [(30, metrics.sunrise, metrics.nextSunrise)],
          nakshatraPeriods: [(13, metrics.sunrise, metrics.nextSunrise)],
          sunNakshatraPeriods: [(13, metrics.sunrise, metrics.nextSunrise)],
        );
        expect(
          gajaAmavasya.any((y) => y.type == SpecialYogaType.gajachchhaya),
          isTrue,
        );
      },
    );
  });
}
