import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:jyotish/jyotish.dart';
import 'package:path/path.dart' as p;

void main() {
  test('generate golden_charts.json', () async {
    final jyotish = Jyotish();
    await jyotish.initialize(ephemerisPath: p.absolute('ephe'));

    final specs = <Map<String, dynamic>>[
      {
        'id': 'delhi_1995_traditionalist',
        'description':
            'Standard Indian natal chart (New Delhi, Lahiri Mean Node)',
        'dateTimeUtc': '1995-08-20T05:00:00.000Z',
        'latitude': 28.6139,
        'longitude': 77.2090,
        'altitude': 216.0,
        'timezone': 'Asia/Kolkata',
        'preset': 'traditionalist',
        'houseSystem': HouseSystemType.wholeSign.code,
      },
      {
        'id': 'j2000_jhora_preset',
        'description':
            'J2000.0 epoch at Greenwich using JHora preset (True Pushya + True Node)',
        'dateTimeUtc': '2000-01-01T12:00:00.000Z',
        'latitude': 51.4769,
        'longitude': -0.0005,
        'altitude': 0.0,
        'timezone': 'UTC',
        'preset': 'jhora',
        'houseSystem': HouseSystemType.wholeSign.code,
      },
      {
        'id': 'arctic_tromso_solstice',
        'description':
            'High-latitude Arctic solstice chart (69.65N, Whole Sign polar safety)',
        'dateTimeUtc': '1990-06-21T12:00:00.000Z',
        'latitude': 69.6492,
        'longitude': 18.9553,
        'altitude': 10.0,
        'timezone': 'Europe/Oslo',
        'preset': 'traditionalist',
        'houseSystem': HouseSystemType.wholeSign.code,
      },
      {
        'id': 'sydney_1988_southern',
        'description':
            'Southern hemisphere chart (Sydney, Modern Precision True Node)',
        'dateTimeUtc': '1988-03-15T03:15:00.000Z',
        'latitude': -33.8688,
        'longitude': 151.2093,
        'altitude': 19.0,
        'timezone': 'Australia/Sydney',
        'preset': 'modernPrecision',
        'houseSystem': HouseSystemType.wholeSign.code,
      },
      {
        'id': 'india_1947_independence',
        'description': 'Historical 1947-08-15 00:00 IST chart (New Delhi)',
        'dateTimeUtc': '1947-08-14T18:30:00.000Z',
        'latitude': 28.6139,
        'longitude': 77.2090,
        'altitude': 216.0,
        'timezone': 'Asia/Kolkata',
        'preset': 'traditionalist',
        'houseSystem': HouseSystemType.wholeSign.code,
      },
      {
        'id': 'mumbai_1985_kp',
        'description': 'KP System chart (Mumbai, KP VP291 + Placidus)',
        'dateTimeUtc': '1985-11-10T03:15:00.000Z',
        'latitude': 19.0760,
        'longitude': 72.8777,
        'altitude': 14.0,
        'timezone': 'Asia/Kolkata',
        'preset': 'kp',
        'houseSystem': HouseSystemType.placidus.code,
      },
      {
        'id': 'bengaluru_1975_raman',
        'description':
            'B.V. Raman preset chart (Bengaluru, Raman Ayanamsa + Mean Node)',
        'dateTimeUtc': '1975-05-12T01:00:00.000Z',
        'latitude': 12.9716,
        'longitude': 77.5946,
        'altitude': 920.0,
        'timezone': 'Asia/Kolkata',
        'preset': 'bvRaman',
        'houseSystem': HouseSystemType.wholeSign.code,
      },
      {
        'id': 'reykjavik_2026_eclipse',
        'description': '2026-08-12 total solar eclipse window (Reykjavik)',
        'dateTimeUtc': '2026-08-12T17:47:00.000Z',
        'latitude': 64.1466,
        'longitude': -21.9426,
        'altitude': 15.0,
        'timezone': 'Atlantic/Reykjavik',
        'preset': 'modernPrecision',
        'houseSystem': HouseSystemType.wholeSign.code,
      },
      {
        'id': 'varanasi_2026_akshaya',
        'description': '2026-04-19 Akshaya Tritiya reference chart (Varanasi)',
        'dateTimeUtc': '2026-04-19T00:30:00.000Z',
        'latitude': 25.3176,
        'longitude': 82.9739,
        'altitude': 81.0,
        'timezone': 'Asia/Kolkata',
        'preset': 'traditionalist',
        'houseSystem': HouseSystemType.wholeSign.code,
      },
      {
        'id': 'nyc_millennium_eve',
        'description':
            'Year-boundary cuspal chart (New York, 1999-12-31 23:59:59 UTC)',
        'dateTimeUtc': '1999-12-31T23:59:59.000Z',
        'latitude': 40.7128,
        'longitude': -74.0060,
        'altitude': 10.0,
        'timezone': 'America/New_York',
        'preset': 'jhora',
        'houseSystem': HouseSystemType.wholeSign.code,
      },
    ];

    final charts = <Map<String, dynamic>>[];
    final dashaService = DashaService();
    final ashtakavargaService = AshtakavargaService();
    const jaiminiService = JaiminiService();
    final shadbalaService = ShadbalaService(jyotish.ephemeris);
    final divService = DivisionalChartService();

    for (final spec in specs) {
      final dt = DateTime.parse(spec['dateTimeUtc'] as String);
      final location = GeographicLocation(
        latitude: (spec['latitude'] as num).toDouble(),
        longitude: (spec['longitude'] as num).toDouble(),
        altitude: (spec['altitude'] as num).toDouble(),
        timezone: spec['timezone'] as String,
      );
      final flags = switch (spec['preset']) {
        'jhora' => CalculationFlags.jhora(),
        'bvRaman' => CalculationFlags.bvRaman(),
        'modernPrecision' => CalculationFlags.modernPrecision(),
        'kp' => CalculationFlags.kp(),
        _ => CalculationFlags.traditionalist(),
      };
      final houseSystem = spec['houseSystem'] as String;

      final chart = await jyotish.calculateVedicChart(
        dateTime: dt,
        location: location,
        houseSystem: houseSystem,
        flags: flags,
      );
      final d9 = divService.calculateDivisionalChart(
        chart,
        DivisionalChartType.d9,
      );
      final moonPos = chart.planets[Planet.moon]!;
      final dasha = dashaService.calculateVimshottariDasha(
        moonLongitude: moonPos.longitude,
        birthDateTime: chart.dateTime,
      );
      final av = ashtakavargaService.calculateAshtakavarga(chart);
      final karakas = jaiminiService.getCharaKarakas(chart);
      final shadbala = await shadbalaService.calculateShadbala(chart);

      charts.add({
        ...spec,
        'expected': {
          'ascendant': double.parse(chart.houses.ascendant.toStringAsFixed(6)),
          'ascendantSign': chart.houses.ascendantSign,
          'longitudes': {
            for (final p in Planet.traditionalPlanets)
              p.name: double.parse(
                chart.planets[p]!.longitude.toStringAsFixed(6),
              ),
            'rahu': double.parse(chart.rahu.longitude.toStringAsFixed(6)),
            'ketu': double.parse(chart.ketu.longitude.toStringAsFixed(6)),
          },
          'd9AscendantSign': d9.houses.ascendantSign,
          'moonNakshatra': dasha.birthNakshatra,
          'moonPada': dasha.birthPada,
          'vimshottariFirstLord': dasha.allMahadashas.first.lordName,
          'balanceOfFirstDasha': double.parse(
            dasha.balanceOfFirstDasha.toStringAsFixed(4),
          ),
          'savTotal': av.sarvashtakavarga.bindus.fold<int>(0, (a, b) => a + b),
          'atmakaraka': karakas.atmakaraka.name,
          'shadbalaTotal': {
            for (final entry in shadbala.entries)
              entry.key.name: double.parse(
                entry.value.totalBala.toStringAsFixed(2),
              ),
          },
        },
      });
    }

    final file = File('test/fixtures/golden_charts.json');
    await file.parent.create(recursive: true);
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert({'charts': charts}),
    );
    stdout.writeln('Wrote ${charts.length} golden charts to ${file.path}');
    jyotish.dispose();
  });
}
