import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:jyotish/jyotish.dart';
import 'package:path/path.dart' as p;

class _CitySpec {
  const _CitySpec({
    required this.slug,
    required this.name,
    required this.state,
    required this.category,
    required this.latitude,
    required this.longitude,
    this.altitude = 100.0,
  });

  final String slug;
  final String name;
  final String state;
  final String category; // 'Default', 'State Capital', or 'Major City'
  final double latitude;
  final double longitude;
  final double altitude;
}

const _cities = <_CitySpec>[
  // Default
  _CitySpec(
    slug: 'new-delhi',
    name: 'New Delhi',
    state: 'Delhi',
    category: 'Default',
    latitude: 28.6139,
    longitude: 77.2090,
    altitude: 216.0,
  ),

  // All 28 Indian State Capitals (Chandigarh is shared by Haryana & Punjab)
  _CitySpec(
    slug: 'amaravati',
    name: 'Amaravati',
    state: 'Andhra Pradesh',
    category: 'State Capital',
    latitude: 16.5131,
    longitude: 80.5165,
  ),
  _CitySpec(
    slug: 'itanagar',
    name: 'Itanagar',
    state: 'Arunachal Pradesh',
    category: 'State Capital',
    latitude: 27.0844,
    longitude: 93.6053,
    altitude: 320.0,
  ),
  _CitySpec(
    slug: 'dispur',
    name: 'Dispur',
    state: 'Assam',
    category: 'State Capital',
    latitude: 26.1433,
    longitude: 91.7898,
  ),
  _CitySpec(
    slug: 'patna',
    name: 'Patna',
    state: 'Bihar',
    category: 'State Capital',
    latitude: 25.5941,
    longitude: 85.1376,
  ),
  _CitySpec(
    slug: 'raipur',
    name: 'Raipur',
    state: 'Chhattisgarh',
    category: 'State Capital',
    latitude: 21.2514,
    longitude: 81.6296,
    altitude: 298.0,
  ),
  _CitySpec(
    slug: 'panaji',
    name: 'Panaji',
    state: 'Goa',
    category: 'State Capital',
    latitude: 15.4909,
    longitude: 73.8278,
  ),
  _CitySpec(
    slug: 'gandhinagar',
    name: 'Gandhinagar',
    state: 'Gujarat',
    category: 'State Capital',
    latitude: 23.2156,
    longitude: 72.6369,
  ),
  _CitySpec(
    slug: 'chandigarh',
    name: 'Chandigarh',
    state: 'Haryana & Punjab',
    category: 'State Capital',
    latitude: 30.7333,
    longitude: 76.7794,
    altitude: 321.0,
  ),
  _CitySpec(
    slug: 'shimla',
    name: 'Shimla',
    state: 'Himachal Pradesh',
    category: 'State Capital',
    latitude: 31.1048,
    longitude: 77.1734,
    altitude: 2206.0,
  ),
  _CitySpec(
    slug: 'ranchi',
    name: 'Ranchi',
    state: 'Jharkhand',
    category: 'State Capital',
    latitude: 23.3441,
    longitude: 85.3096,
    altitude: 651.0,
  ),
  _CitySpec(
    slug: 'bengaluru',
    name: 'Bengaluru',
    state: 'Karnataka',
    category: 'State Capital',
    latitude: 12.9716,
    longitude: 77.5946,
    altitude: 920.0,
  ),
  _CitySpec(
    slug: 'thiruvananthapuram',
    name: 'Thiruvananthapuram',
    state: 'Kerala',
    category: 'State Capital',
    latitude: 8.5241,
    longitude: 76.9366,
  ),
  _CitySpec(
    slug: 'bhopal',
    name: 'Bhopal',
    state: 'Madhya Pradesh',
    category: 'State Capital',
    latitude: 23.2599,
    longitude: 77.4126,
    altitude: 527.0,
  ),
  _CitySpec(
    slug: 'mumbai',
    name: 'Mumbai',
    state: 'Maharashtra',
    category: 'State Capital',
    latitude: 19.0760,
    longitude: 72.8777,
  ),
  _CitySpec(
    slug: 'imphal',
    name: 'Imphal',
    state: 'Manipur',
    category: 'State Capital',
    latitude: 24.8170,
    longitude: 93.9368,
    altitude: 786.0,
  ),
  _CitySpec(
    slug: 'shillong',
    name: 'Shillong',
    state: 'Meghalaya',
    category: 'State Capital',
    latitude: 25.5788,
    longitude: 91.8933,
    altitude: 1496.0,
  ),
  _CitySpec(
    slug: 'aizawl',
    name: 'Aizawl',
    state: 'Mizoram',
    category: 'State Capital',
    latitude: 23.7271,
    longitude: 92.7176,
    altitude: 1132.0,
  ),
  _CitySpec(
    slug: 'kohima',
    name: 'Kohima',
    state: 'Nagaland',
    category: 'State Capital',
    latitude: 25.6751,
    longitude: 94.1086,
    altitude: 1444.0,
  ),
  _CitySpec(
    slug: 'bhubaneswar',
    name: 'Bhubaneswar',
    state: 'Odisha',
    category: 'State Capital',
    latitude: 20.2961,
    longitude: 85.8245,
  ),
  _CitySpec(
    slug: 'jaipur',
    name: 'Jaipur',
    state: 'Rajasthan',
    category: 'State Capital',
    latitude: 26.9124,
    longitude: 75.7873,
    altitude: 431.0,
  ),
  _CitySpec(
    slug: 'gangtok',
    name: 'Gangtok',
    state: 'Sikkim',
    category: 'State Capital',
    latitude: 27.3314,
    longitude: 88.6138,
    altitude: 1650.0,
  ),
  _CitySpec(
    slug: 'chennai',
    name: 'Chennai',
    state: 'Tamil Nadu',
    category: 'State Capital',
    latitude: 13.0827,
    longitude: 80.2707,
  ),
  _CitySpec(
    slug: 'hyderabad',
    name: 'Hyderabad',
    state: 'Telangana',
    category: 'State Capital',
    latitude: 17.3850,
    longitude: 78.4867,
    altitude: 505.0,
  ),
  _CitySpec(
    slug: 'agartala',
    name: 'Agartala',
    state: 'Tripura',
    category: 'State Capital',
    latitude: 23.8315,
    longitude: 91.2868,
  ),
  _CitySpec(
    slug: 'lucknow',
    name: 'Lucknow',
    state: 'Uttar Pradesh',
    category: 'State Capital',
    latitude: 26.8467,
    longitude: 80.9462,
  ),
  _CitySpec(
    slug: 'dehradun',
    name: 'Dehradun',
    state: 'Uttarakhand',
    category: 'State Capital',
    latitude: 30.3165,
    longitude: 78.0322,
    altitude: 640.0,
  ),
  _CitySpec(
    slug: 'kolkata',
    name: 'Kolkata',
    state: 'West Bengal',
    category: 'State Capital',
    latitude: 22.5726,
    longitude: 88.3639,
  ),

  // 25 Non-Capital Major Cities
  _CitySpec(
    slug: 'varanasi',
    name: 'Varanasi',
    state: 'Uttar Pradesh',
    category: 'Major City',
    latitude: 25.3176,
    longitude: 82.9739,
  ),
  _CitySpec(
    slug: 'pune',
    name: 'Pune',
    state: 'Maharashtra',
    category: 'Major City',
    latitude: 18.5204,
    longitude: 73.8567,
    altitude: 560.0,
  ),
  _CitySpec(
    slug: 'ahmedabad',
    name: 'Ahmedabad',
    state: 'Gujarat',
    category: 'Major City',
    latitude: 23.0225,
    longitude: 72.5714,
  ),
  _CitySpec(
    slug: 'surat',
    name: 'Surat',
    state: 'Gujarat',
    category: 'Major City',
    latitude: 21.1702,
    longitude: 72.8311,
  ),
  _CitySpec(
    slug: 'indore',
    name: 'Indore',
    state: 'Madhya Pradesh',
    category: 'Major City',
    latitude: 22.7196,
    longitude: 75.8577,
    altitude: 553.0,
  ),
  _CitySpec(
    slug: 'ujjain',
    name: 'Ujjain',
    state: 'Madhya Pradesh',
    category: 'Major City',
    latitude: 23.1765,
    longitude: 75.7885,
    altitude: 494.0,
  ),
  _CitySpec(
    slug: 'nagpur',
    name: 'Nagpur',
    state: 'Maharashtra',
    category: 'Major City',
    latitude: 21.1458,
    longitude: 79.0882,
    altitude: 310.0,
  ),
  _CitySpec(
    slug: 'kanpur',
    name: 'Kanpur',
    state: 'Uttar Pradesh',
    category: 'Major City',
    latitude: 26.4499,
    longitude: 80.3319,
  ),
  _CitySpec(
    slug: 'agra',
    name: 'Agra',
    state: 'Uttar Pradesh',
    category: 'Major City',
    latitude: 27.1767,
    longitude: 78.0081,
  ),
  _CitySpec(
    slug: 'prayagraj',
    name: 'Prayagraj',
    state: 'Uttar Pradesh',
    category: 'Major City',
    latitude: 25.4358,
    longitude: 81.8463,
  ),
  _CitySpec(
    slug: 'mathura',
    name: 'Mathura',
    state: 'Uttar Pradesh',
    category: 'Major City',
    latitude: 27.4924,
    longitude: 77.6737,
  ),
  _CitySpec(
    slug: 'ayodhya',
    name: 'Ayodhya',
    state: 'Uttar Pradesh',
    category: 'Major City',
    latitude: 26.7922,
    longitude: 82.1998,
  ),
  _CitySpec(
    slug: 'haridwar',
    name: 'Haridwar',
    state: 'Uttarakhand',
    category: 'Major City',
    latitude: 29.9457,
    longitude: 78.1642,
    altitude: 314.0,
  ),
  _CitySpec(
    slug: 'amritsar',
    name: 'Amritsar',
    state: 'Punjab',
    category: 'Major City',
    latitude: 31.6340,
    longitude: 74.8723,
    altitude: 234.0,
  ),
  _CitySpec(
    slug: 'ludhiana',
    name: 'Ludhiana',
    state: 'Punjab',
    category: 'Major City',
    latitude: 30.9010,
    longitude: 75.8573,
    altitude: 244.0,
  ),
  _CitySpec(
    slug: 'kochi',
    name: 'Kochi',
    state: 'Kerala',
    category: 'Major City',
    latitude: 9.9312,
    longitude: 76.2673,
  ),
  _CitySpec(
    slug: 'madurai',
    name: 'Madurai',
    state: 'Tamil Nadu',
    category: 'Major City',
    latitude: 9.9252,
    longitude: 78.1198,
  ),
  _CitySpec(
    slug: 'coimbatore',
    name: 'Coimbatore',
    state: 'Tamil Nadu',
    category: 'Major City',
    latitude: 11.0168,
    longitude: 76.9558,
    altitude: 411.0,
  ),
  _CitySpec(
    slug: 'tirupati',
    name: 'Tirupati',
    state: 'Andhra Pradesh',
    category: 'Major City',
    latitude: 13.6288,
    longitude: 79.4192,
  ),
  _CitySpec(
    slug: 'visakhapatnam',
    name: 'Visakhapatnam',
    state: 'Andhra Pradesh',
    category: 'Major City',
    latitude: 17.6868,
    longitude: 83.2185,
  ),
  _CitySpec(
    slug: 'mysuru',
    name: 'Mysuru',
    state: 'Karnataka',
    category: 'Major City',
    latitude: 12.2958,
    longitude: 76.6394,
    altitude: 763.0,
  ),
  _CitySpec(
    slug: 'mangaluru',
    name: 'Mangaluru',
    state: 'Karnataka',
    category: 'Major City',
    latitude: 12.9141,
    longitude: 74.8560,
  ),
  _CitySpec(
    slug: 'vadodara',
    name: 'Vadodara',
    state: 'Gujarat',
    category: 'Major City',
    latitude: 22.3072,
    longitude: 73.1812,
  ),
  _CitySpec(
    slug: 'nashik',
    name: 'Nashik',
    state: 'Maharashtra',
    category: 'Major City',
    latitude: 19.9975,
    longitude: 73.7898,
    altitude: 584.0,
  ),
  _CitySpec(
    slug: 'gaya',
    name: 'Gaya',
    state: 'Bihar',
    category: 'Major City',
    latitude: 24.7914,
    longitude: 85.0002,
  ),
];

/// Generates `docs/data/cities.json` and `docs/data/cities/<slug>.json`
/// for New Delhi, all 28 Indian state capitals, and 25 major non-capital cities.
/// Run with: `flutter test tool/generate_panchang_site.dart`
void main() {
  test('generate multi-city panchang site data', () async {
    final jyotish = Jyotish();
    await jyotish.initialize(ephemerisPath: p.absolute('ephe'));

    try {
      final nowIst = DateTime.now().toUtc().add(
        const Duration(hours: 5, minutes: 30),
      );
      final startIstDate = DateTime.utc(
        nowIst.year,
        nowIst.month,
        nowIst.day,
      ).subtract(const Duration(days: 1));

      const totalDays = 15;
      final citiesDir = Directory(p.join('docs', 'data', 'cities'));
      citiesDir.createSync(recursive: true);

      final generatedAtUtc = DateTime.now().toUtc().toIso8601String();
      final cityIndex = <Map<String, dynamic>>[];

      for (final city in _cities) {
        final loc = GeographicLocation(
          latitude: city.latitude,
          longitude: city.longitude,
          altitude: city.altitude,
          timezone: 'Asia/Kolkata',
        );

        final days = <Map<String, dynamic>>[];
        for (var i = 0; i < totalDays; i++) {
          final d = startIstDate.add(Duration(days: i));
          final morningUtc = DateTime.utc(d.year, d.month, d.day)
              .subtract(const Duration(hours: 5, minutes: 30))
              .add(const Duration(hours: 6));

          final panchanga = await jyotish.calculatePanchanga(
            dateTime: morningUtc,
            location: loc,
          );
          final tithiTransitions = await jyotish.getDailyTithiTransitions(
            date: morningUtc,
            location: loc,
          );
          final nakTransitions = await jyotish.getDailyNakshatraTransitions(
            date: morningUtc,
            location: loc,
          );
          final yogaTransitions = await jyotish.getDailyYogaTransitions(
            date: morningUtc,
            location: loc,
          );
          final karanaTransitions = await jyotish.getDailyKaranaTransitions(
            date: morningUtc,
            location: loc,
          );

          final samvatsara = await jyotish.getSamvatsara(
            dateTime: morningUtc,
            location: loc,
          );
          final samvatsaraTransition = jyotish.getSamvatsaraTransition(
            gregorianYear: d.year,
          );

          final abhijit = await jyotish.calculateAbhijitMuhurta(
            date: morningUtc,
            location: loc,
          );
          final brahma = await jyotish.calculateBrahmaMuhurta(
            date: morningUtc,
            location: loc,
          );
          final vijaya = await jyotish.calculateVijayaMuhurta(
            date: morningUtc,
            location: loc,
          );
          final godhuli = await jyotish.calculateGodhuliMuhurta(
            date: morningUtc,
            location: loc,
          );
          final pratahSandhya = await jyotish.calculatePratahSandhya(
            date: morningUtc,
            location: loc,
          );
          final sayahnaSandhya = await jyotish.calculateSayahnaSandhya(
            date: morningUtc,
            location: loc,
          );
          final nishita = await jyotish.calculateNishitaMuhurta(
            date: morningUtc,
            location: loc,
          );

          final muhurta = jyotish.calculateMuhurta(
            date: morningUtc,
            sunrise: panchanga.sunrise,
            sunset: panchanga.sunset,
            location: loc,
            tithiPeriods: tithiTransitions
                .map((t) => (t.value.number, t.start, t.end))
                .toList(),
            nakshatraPeriods: nakTransitions
                .map((n) => (n.value.number, n.start, n.end))
                .toList(),
          );

          final gowri = await jyotish.getCurrentGowriPanchangam(
            dateTime: morningUtc,
            location: loc,
          );
          final udayaLagnas = await jyotish.calculateUdayaLagnas(
            date: morningUtc,
            sunrise: panchanga.sunrise,
            location: loc,
          );
          final panchakaSchedule = await jyotish.getDailyPanchakaRahitaSchedule(
            date: morningUtc,
            location: loc,
          );
          final chart = await jyotish.calculateVedicChart(
            dateTime: morningUtc,
            location: loc,
          );
          final sunLon = chart.planets[Planet.sun]?.longitude ?? 0.0;
          final suryaBaana = jyotish.calculateSuryaBaana(sunLongitude: sunLon);
          final homahuti = jyotish.getHomahutiDeity(
            weekday: panchanga.vara.weekday,
            nakshatraNumber: panchanga.nakshatra.number,
          );
          final rahuVasa = jyotish.getRahuVasa(nakshatra: panchanga.nakshatra);
          final nakShool = jyotish.getNakshatraShool(
            nakshatraNumber: panchanga.nakshatra.number,
          );
          final nak28Idx = panchanga.nakshatra.number >= 22
              ? panchanga.nakshatra.number
              : panchanga.nakshatra.number - 1;
          final anandadi = jyotish.getAnandadiYoga(
            weekday: panchanga.vara.weekday,
            nakshatra28Index: nak28Idx,
          );
          final tamilYoga = jyotish.getTamilYoga(
            nakshatraNumber: panchanga.nakshatra.number,
            weekday: panchanga.vara.weekday,
          );
          final monthlyPanchaka = jyotish.calculateMonthlyPanchaka(
            moonLongitude: panchanga.nakshatra.longitude,
            weekday: panchanga.vara.weekday,
          );

          days.add({
            'date': _fmtDate(d),
            'samvatsara': samvatsara,
            'samvatsaraTransition': samvatsaraTransition.nextSamvatsara,
            'vara': {
              'name': panchanga.vara.name,
              'lord': panchanga.vara.rulingPlanet.displayName,
            },
            'sunMoon': {
              'sunrise': _fmtIstTime(panchanga.sunrise),
              'sunset': _fmtIstTime(panchanga.sunset),
              'moonrise': panchanga.moonrise != null
                  ? _fmtIstTime(panchanga.moonrise!)
                  : '—',
              'moonset': panchanga.moonset != null
                  ? _fmtIstTime(panchanga.moonset!)
                  : '—',
            },
            'tithi': {
              'number': panchanga.tithi.number,
              'name': panchanga.tithi.name,
              'paksha': panchanga.tithi.paksha.sanskrit,
              'transitions': tithiTransitions
                  .map(
                    (t) => {
                      'name': '${t.value.paksha.sanskrit} ${t.value.name}',
                      'start': _fmtIstTimeWithDay(t.start, d),
                      'end': _fmtIstTimeWithDay(t.end, d),
                    },
                  )
                  .toList(),
            },
            'nakshatra': {
              'number': panchanga.nakshatra.number,
              'name': panchanga.nakshatra.name,
              'pada': panchanga.nakshatra.pada,
              'lord': panchanga.nakshatra.rulingPlanet.displayName,
              'transitions': nakTransitions
                  .map(
                    (n) => {
                      'name': n.value.name,
                      'lord': n.value.rulingPlanet.displayName,
                      'start': _fmtIstTimeWithDay(n.start, d),
                      'end': _fmtIstTimeWithDay(n.end, d),
                    },
                  )
                  .toList(),
            },
            'yoga': {
              'name': panchanga.yoga.name,
              'transitions': yogaTransitions
                  .map(
                    (y) => {
                      'name': y.value.name,
                      'start': _fmtIstTimeWithDay(y.start, d),
                      'end': _fmtIstTimeWithDay(y.end, d),
                    },
                  )
                  .toList(),
            },
            'karana': {
              'name': panchanga.karana.name,
              'transitions': karanaTransitions
                  .map(
                    (k) => {
                      'name': k.value.name,
                      'start': _fmtIstTimeWithDay(k.start, d),
                      'end': _fmtIstTimeWithDay(k.end, d),
                    },
                  )
                  .toList(),
            },
            'auspicious': {
              'brahmaMuhurta':
                  '${_fmtIstTime(brahma.startTime)} – ${_fmtIstTime(brahma.endTime)}',
              'pratahSandhya':
                  '${_fmtIstTime(pratahSandhya.start)} – ${_fmtIstTime(pratahSandhya.end)}',
              'abhijitMuhurta':
                  '${_fmtIstTime(abhijit.startTime)} – ${_fmtIstTime(abhijit.endTime)}',
              'vijayaMuhurta':
                  '${_fmtIstTime(vijaya.start)} – ${_fmtIstTime(vijaya.end)}',
              'godhuliMuhurta':
                  '${_fmtIstTime(godhuli.start)} – ${_fmtIstTime(godhuli.end)}',
              'sayahnaSandhya':
                  '${_fmtIstTime(sayahnaSandhya.start)} – ${_fmtIstTime(sayahnaSandhya.end)}',
              'nishitaMuhurta':
                  '${_fmtIstTime(nishita.start)} – ${_fmtIstTime(nishita.end)}',
            },
            'inauspicious': {
              'rahuKalam': muhurta.inauspiciousPeriods.rahukalam != null
                  ? _fmtPeriod(muhurta.inauspiciousPeriods.rahukalam!)
                  : '—',
              'gulikaKalam': muhurta.inauspiciousPeriods.gulikalam != null
                  ? _fmtPeriod(muhurta.inauspiciousPeriods.gulikalam!)
                  : '—',
              'yamagandam': muhurta.inauspiciousPeriods.yamagandam != null
                  ? _fmtPeriod(muhurta.inauspiciousPeriods.yamagandam!)
                  : '—',
              'durMuhurtam':
                  (muhurta.inauspiciousPeriods.durMuhurtam ?? const [])
                      .map(_fmtPeriod)
                      .toList(),
            },
            'choghadiya': {
              'day': muhurta.choghadiya.daytimePeriods
                  .map(
                    (c) => {
                      'name': c.type.name,
                      'auspicious': c.type.isAuspicious,
                      'start': _fmtIstTime(c.startTime),
                      'end': _fmtIstTime(c.endTime),
                    },
                  )
                  .toList(),
              'night': muhurta.choghadiya.nighttimePeriods
                  .map(
                    (c) => {
                      'name': c.type.name,
                      'auspicious': c.type.isAuspicious,
                      'start': _fmtIstTimeWithDay(c.startTime, d),
                      'end': _fmtIstTimeWithDay(c.endTime, d),
                    },
                  )
                  .toList(),
            },
            'hora': muhurta.horaPeriods
                .map(
                  (h) => {
                    'lord': h.lord.displayName,
                    'daytime': h.isDaytime,
                    'start': _fmtIstTimeWithDay(h.startTime, d),
                    'end': _fmtIstTimeWithDay(h.endTime, d),
                  },
                )
                .toList(),
            'panchakaRahita': panchakaSchedule
                .map(
                  (p) => {
                    'type': p.type.displayName,
                    'auspicious': p.type.isAuspicious,
                    'start': _fmtIstTimeWithDay(p.startTime, d),
                    'end': _fmtIstTimeWithDay(p.endTime, d),
                  },
                )
                .toList(),
            'udayaLagna': udayaLagnas
                .map(
                  (u) => {
                    'sign': u.rashiName,
                    'start': _fmtIstTimeWithDay(u.startTime, d),
                    'end': _fmtIstTimeWithDay(u.endTime, d),
                  },
                )
                .toList(),
            'specialYogas': muhurta.specialYogas
                .map(
                  (y) => {
                    'name': y.type.displayName,
                    'auspicious': y.type.isAuspicious,
                    'start': _fmtIstTimeWithDay(y.startTime, d),
                    'end': _fmtIstTimeWithDay(y.endTime, d),
                  },
                )
                .toList(),
            'extras': {
              'gowriMorning': gowri.type.name,
              'anandadiYoga': anandadi.name,
              'tamilYoga': tamilYoga.displayName,
              'homahuti': homahuti.displayName,
              'suryaBaana': suryaBaana.type.displayName,
              'rahuVasa': rahuVasa.location,
              'nakshatraShool': nakShool.direction,
              'monthlyPanchaka': monthlyPanchaka.isActive
                  ? (monthlyPanchaka.type?.displayName ?? 'Active')
                  : 'None',
            },
          });
        }

        final cityPayload = {
          'generatedAtUtc': generatedAtUtc,
          'library': 'jyotish v2.20.8',
          'location': {
            'slug': city.slug,
            'name': '${city.name}, ${city.state}',
            'latitude': city.latitude,
            'longitude': city.longitude,
            'altitude': city.altitude,
            'timezone': 'IST (UTC+05:30)',
          },
          'days': days,
        };

        File(
          p.join(citiesDir.path, '${city.slug}.json'),
        ).writeAsStringSync(jsonEncode(cityPayload));

        cityIndex.add({
          'slug': city.slug,
          'name': city.name,
          'state': city.state,
          'category': city.category,
          'latitude': city.latitude,
          'longitude': city.longitude,
        });
      }

      File(p.join('docs', 'data', 'cities.json')).writeAsStringSync(
        jsonEncode({
          'generatedAtUtc': generatedAtUtc,
          'defaultSlug': 'new-delhi',
          'cities': cityIndex,
        }),
      );

      expect(cityIndex.length, _cities.length);
    } finally {
      jyotish.dispose();
    }
  });
}

DateTime _toIst(DateTime dt) =>
    dt.toUtc().add(const Duration(hours: 5, minutes: 30));

String _fmtDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

String _fmtIstTime(DateTime dt) {
  final ist = _toIst(dt);
  final h24 = ist.hour;
  final h12 = h24 == 0 ? 12 : (h24 > 12 ? h24 - 12 : h24);
  final m = ist.minute.toString().padLeft(2, '0');
  final ampm = h24 >= 12 ? 'PM' : 'AM';
  return '${h12.toString().padLeft(2, '0')}:$m $ampm';
}

String _fmtIstTimeWithDay(DateTime dt, DateTime baseIstDate) {
  final ist = _toIst(dt);
  final baseStr = _fmtIstTime(dt);
  final dtDate = DateTime.utc(ist.year, ist.month, ist.day);
  final diff = dtDate.difference(baseIstDate).inDays;
  if (diff > 0) return '$baseStr (+${diff}d)';
  if (diff < 0) return '$baseStr (${diff}d)';
  return baseStr;
}

String _fmtPeriod(TimePeriod p) =>
    '${_fmtIstTime(p.start)} – ${_fmtIstTime(p.end)}';
