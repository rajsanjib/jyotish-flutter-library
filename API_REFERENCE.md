# Jyotish Library API Reference

A comprehensive API reference for the Jyotish Flutter library - production-ready Vedic astrology using Swiss Ephemeris.

---

## Table of Contents

- [Quick Start](#quick-start)
- [Core Classes](#core-classes)
  - [Jyotish](#jyotish)
  - [GeographicLocation](#geographiclocation)
  - [CalculationFlags](#calculationflags)
- [New in v2.14.0 — Natal Dosha Detection Engine](#new-in-v2140-natal-dosha-detection-engine)
- [New in v2.13.0 — Natal & Raja Yoga Detection Engine](#new-in-v2130-natal-raja-yoga-detection-engine)
- [New in v2.12.0 — Tajika Varshapal (Solar Return) Engine Suite](#new-in-v2120-tajika-varshapal-solar-return-engine-suite)
- [New in v2.11.0 — Advanced Jyotish Feature Suite](#new-in-v2110-advanced-jyotish-feature-suite)
- [New in v2.10.0 — Tree Shaking & Module Isolation](#new-in-v2100-tree-shaking-module-isolation)
- [New in v2.9.0 & v2.9.1 — JSON, Sanskrit, Jaimini, and Julian Day](#new-in-v290-v291-json-sanskrit-jaimini-and-julian-day)
- [New in v2.7.0 — Performance & Modernization](#new-in-v270-performance-modernization)
- [New in v2.6.0 — High-Precision Eclipse Reporting](#new-in-v260-high-precision-eclipse-reporting)
- [New in v2.5.0 — AstrologicalSystem](#new-in-v250-astrologicalsystem)
- [New in v2.4.0](#new-in-v240)
  - [Bhava Chalit (Cuspal Chart)](#bhava-chalit-cuspal-chart)
  - [Pancha-Vargeeya Maitri (5-fold Friendship)](#pancha-vargeeya-maitri)
  - [Ayanamsa Utility](#ayanamsa-utility)
  - [Reference Chart Test Suite](#reference-chart-test-suite)
- [New in v2.3.0](#new-in-v230)
  - [Professional Features Suite](#professional-features-suite)
  - [Graha Avastha & Strength Reports](#graha-avastha-strength-reports)
  - [Event Timing Engine](#event-timing-engine)
  - [Sarvatobhadra Chakra](#sarvatobhadra-chakra)
  - [Tajaka Enhancements](#tajaka-enhancements)
- [Services](#services)
  - [EphemerisService](#ephemerisservice)
  - [EclipseService](#eclipseservice)
  - [VedicChartService](#vedicchartservice)
  - [DashaService](#dashaservice)
  - [VarshapalService](#varshapalservice)
  - [PanchangaService](#panchangaservice)
  - [AshtakavargaService](#ashtakavargaservice)
  - [AspectService](#aspectservice)
  - [TransitService](#transitservice)
  - [SpecialTransitService](#specialtransitservice)
  - [DivisionalChartService](#divisionalchartservice)
  - [ShadbalaService](#shadbalaservice)
  - [KPService](#kpservice)
  - [MuhurtaService](#muhurtaservice)
  - [MuhurtaScoringService](#muhurtascoringservice)
  - [MasaService](#masaservice)
  - [SudarshanChakraService](#sudarshanchakraservice)
  - [PlanetaryRelationshipService](#planetaryrelationshipservice)
  - [GocharaVedhaService](#gocharavedhaservice)
  - [HoraService](#horaservice)
  - [ChoghadiyaService](#choghadiyaservice)
  - [GowriPanchangamService](#gowripanchangamservice)
  - [BhavaBalaService](#bhavabalaservice)
  - [BhavaChalitService](#bhavachalitservice)
  - [GrahaAvasthaService](#grahaavasthaservice)
  - [GrahaYuddhaService](#grahayuddhaservice)
  - [SpecialLagnasService](#speciallagnasservice)
  - [JaiminiService](#jaiminiservice)
  - [ArudhaPadaService](#arudhapadaservice)
  - [ArgalaService](#argalaservice)
  - [PrashnaService](#prashnaservice)
  - [HouseStrengthService](#housestrengthservice)
  - [StrengthReportService](#strengthreportservice)
  - [NadiService](#nadiservice)
  - [ProgenyService](#progenyservice)
  - [CareerAnalysisService](#careeranalysisservice)
  - [EventTimingService](#eventtimingservice)
  - [SarvatobhadraService](#sarvatobhadraservice)
  - [TajakaService](#tajakaservice)
  - [YogaService](#yogaservice)
  - [DoshaService](#doshaservice)
  - [CompatibilityService](#compatibilityservice)
  - [PanchangStrengthService](#panchangstrengthservice)
  - [UdayaLagnaService](#udayalagnaservice)
  - [RitualService](#ritualservice)
  - [AstrologyTimeService](#astrologytimeservice)
- [Models](#models)
  - [VedicChart](#vedicchart)
  - [PlanetPosition](#planetposition)
  - [VedicPlanetInfo](#vedicplanetinfo)
  - [Panchanga](#panchanga)
  - [MasaInfo](#masainfo)
  - [SamvatInfo](#samvatinfo)
  - [Ayana](#ayana)
  - [PravishteInfo](#pravishteinfo)
  - [DashaResult](#dasharesult)
  - [Varshapal](#varshapal)
  - [VarshapalPeriod](#varshapalperiod)
  - [Ashtakavarga](#ashtakavarga)
  - [VimshopakBala](#vimshopakbala)
  - [CombustionInfo](#combustioninfo)
  - [YogaPindaResult](#yogapindaresult)
  - [ShodhyaPindaResult](#shodhyapindaresult)
  - [VedhaResult](#vedharesult)
  - [PlanetVisibility](#planetvisibility)
  - [EclipseData](#eclipsedata)
  - [AbhijitMuhurta](#abhijitmuhurta)
  - [BrahmaMuhurta](#brahmamuhurta)
  - [SpecialYoga](#specialyoga)
  - [SpecialYogaType](#specialyogatype)
  - [NighttimeInauspiciousPeriods](#nighttimeinauspiciousperiods)
  - [MoonPhaseDetails](#moonphasedetails)
  - [YogaDetails](#yogadetails)
  - [GowriPanchangamInfo](#gowripanchangaminfo)
  - [GowriType](#gowritype)
  - [BhavaBalaResult](#bhavabalaresult)
  - [BhavaStrengthCategory](#bhavastrengthcategory)
  - [HoraPeriod](#horaperiod)
  - [Choghadiya](#choghadiya)
  - [ChoghadiyaType](#choghadiyatype)
  - [ArudhaPadaInfo](#arudhapadainfo)
  - [ArudhaPadaResult](#arudhapadaresult)
  - [ArgalaInfo](#argalainfo)
  - [KarakamsaInfo](#karakamsainfo)
  - [RashiDrishtiInfo](#rashidrishtiinfo)
  - [PrashnaSphutas](#prashnasphutas)
  - [SudarshanChakraResult](#sudarshanchakraresult)
  - [VimsopakaBalaResult](#vimsopakabalaresult)
  - [VimsopakaCategory](#vimsopakacategory)
  - [EnhancedBhavaBalaResult](#enhancedbhavabalaresult)
  - [NadiInfo](#nadiinfo)
  - [NadiChart](#nadichart)
  - [NadiType](#naditype)
  - [ProgenyResult](#progenyresult)
  - [ProgenyStrength](#progenystrength)
  - [CompatibilityResult](#compatibilityresult)
  - [CompatibilityReport](#compatibilityreport)
  - [GunaScores](#gunascores)
  - [CompatibilityLevel](#compatibilitylevel)
  - [PindaResult](#pindaresult)
  - [TransitSnapshot](#transitsnapshot)
  - [FavorablePeriod](#favorableperiod)
  - [IshtaKashtaResult](#ishtakashtaresult)
  - [VimshopakStrength](#vimshopakstrength)
  - [PlanetaryFriendship](#planetaryfriendship)
  - [YogaPindaRating](#yogapindarating)
  - [GrahaYuddha](#grahayuddha)
  - [SpecialLagnas](#speciallagnas)
  - [PrastaraResult](#prastararesult)
  - [FullDoshaReport](#fulldoshareport)
  - [NatalYoga](#natalyoga)
- [Enums](#enums)
- [Error Handling](#error-handling)
- [Best Practices](#best-practices)


---

## Quick Start

```dart
import 'package:jyotish/jyotish.dart';

// 1. Initialize
final jyotish = Jyotish();
await jyotish.initialize();

// 2. Define location
final location = GeographicLocation(
  latitude: 27.7172,   // Kathmandu, Nepal
  longitude: 85.3240,
  altitude: 1400,
  timezone: 'Asia/Kathmandu',
);

// 3. Calculate birth chart
final chart = await jyotish.calculateVedicChart(
  dateTime: DateTime(1990, 5, 15, 14, 30),
  location: location,
);

// 4. Access chart data
print('Ascendant: ${chart.ascendantSign}');
print('Moon: ${chart.getPlanet(Planet.moon)?.zodiacSign}');

// 5. Cleanup
jyotish.dispose();
```

---

## Core Classes

### Jyotish

The main entry point for all library operations. Provides a high-level API wrapping all services.

#### Initialization

```dart
final jyotish = Jyotish();
await jyotish.initialize({String? ephemerisPath});
```

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `ephemerisPath` | `String?` | No | Custom path to Swiss Ephemeris data files |

| Property | Type | Description |
|----------|------|-------------|
| `isInitialized` | `bool` | Whether the library has been initialized |

#### Configuration & Caching Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `clearCache()` | `void` | Clears all cached Swiss Ephemeris FFI calculations (planetary positions, houses, rise/set times) |
| `loadTimezoneDatabase(bytes)` | `static void` | Dynamically loads a newer IANA zoneinfo database at runtime |

#### Direct Service Access (`jyotish.<service>`)

In addition to top-level helper methods, `Jyotish` exposes direct instances for all 44 domain services (also accessible via `jyotish.systems.<service>`):

```dart
// Direct service access
final transitAspects = jyotish.transit.calculateTransitAspects(transitPos, natalChart);
final sahams = jyotish.tajaka.calculateSahams(annualChart);
final vedhas = jyotish.sarvatobhadra.getVedhaNakshatras(nakshatra);
final sadeSati = await jyotish.specialTransit.calculateSadeSati(...);
final nadi = jyotish.nadi.getNadiInfo(42);
final bhavaLord = jyotish.bhavaBala.getHouseLord(chart, 1);
```

| Getter | Type | Description |
|---|---|---|
| `jyotish.ephemeris` | `EphemerisService` | Swiss Ephemeris FFI wrapper |
| `jyotish.eclipse` | `EclipseService` | High-precision solar/lunar eclipse predictions |
| `jyotish.chart` | `VedicChartService` | Vedic chart calculation and ascendant |
| `jyotish.dasha` | `DashaService` | Vimshottari, Yogini, Kalachakra, Ashtottari |
| `jyotish.varshapal` | `VarshapalService` | Tajaka annual solar return charts & Mudda dasha |
| `jyotish.panchanga` | `PanchangaService` | Tithi, Vara, Nakshatra, Yoga, Karana |
| `jyotish.ashtakavarga` | `AshtakavargaService` | BAV, SAV, Prastara, and Shodhana reductions |
| `jyotish.aspect` | `AspectService` | Graha Drishti, orbs, and planetary aspects |
| `jyotish.transit` | `TransitService` | Transit positions, events, aspects, windows |
| `jyotish.specialTransit` | `SpecialTransitService` | Sade Sati, Dhaiya, Panchak tracking |
| `jyotish.divisionalChart` | `DivisionalChartService` | D1-D60 and D249 divisional vargas |
| `jyotish.shadbala` | `ShadbalaService` | Classical 6-fold planetary strength |
| `jyotish.kp` | `KPService` | Krishnamurti Paddhati sub-lords & significators |
| `jyotish.muhurta` | `MuhurtaService` | Auspicious timing, Abhijit, Brahma muhurta |
| `jyotish.muhurtaScoring` | `MuhurtaScoringService` | 0-100% suitability activity scoring |
| `jyotish.masa` | `MasaService` | Amanta/Purnimanta lunar months & Samvatsara |
| `jyotish.sudarshanChakra`| `SudarshanChakraService` | Triple-perspective (Lagna, Moon, Sun) |
| `jyotish.relationship` | `PlanetaryRelationshipService` | Panchadha Maitri & friendship matrix |
| `jyotish.vedha` | `GocharaVedhaService` | Transit obstruction rules & remedies |
| `jyotish.hora` | `HoraService` | Planetary hours |
| `jyotish.choghadiya` | `ChoghadiyaService` | Day & night Choghadiya periods |
| `jyotish.gowri` | `GowriPanchangamService` | South Indian Gowri Panchangam |
| `jyotish.bhavaBala` | `BhavaBalaService` | 12 house strengths & category rankings |
| `jyotish.chalit` | `BhavaChalitService` | Sripati / Placidus mid-cusp house shifts |
| `jyotish.avastha` | `GrahaAvasthaService` | Baladi & Jagratadi avasthas |
| `jyotish.yuddha` | `GrahaYuddhaService` | Planetary war victor, loser, and light deficit |
| `jyotish.specialLagnas` | `SpecialLagnasService` | Bhava, Hora, Ghati, Varnada, Sree, Pranapada, Indu |
| `jyotish.jaimini` | `JaiminiService` | Chara Karakas, Chara & Narayana Dashas |
| `jyotish.arudha` | `ArudhaPadaService` | Arudha Lagna, Upapada, and house padas |
| `jyotish.argala` | `ArgalaService` | Interventions and Virodha argala |
| `jyotish.prashna` | `PrashnaService` | Horary sphutas (Trisphuta, Chatursphuta) |
| `jyotish.houseStrength` | `HouseStrengthService` | Detailed bhava bala components |
| `jyotish.strengthReport` | `StrengthReportService` | Comprehensive chart strength reports |
| `jyotish.nadi` | `NadiService` | 150 Nadi amshas (Chandra Kala Nadi) |
| `jyotish.progeny` | `ProgenyService` | Kshetra/Beeja sphuta, Sthira Karakas, D7 |
| `jyotish.career` | `CareerAnalysisService` | D10 Dashamsha career indicators |
| `jyotish.timing` | `EventTimingService` | Combined Dasha + Transit search windows |
| `jyotish.sarvatobhadra` | `SarvatobhadraService` | 81-square Sarvatobhadra chakra vedhas |
| `jyotish.tajaka` | `TajakaService` | Annual Tajaka yogas, Sahams, Panchavargiya |
| `jyotish.yoga` | `YogaService` | 280+ natal and Raja yogas |
| `jyotish.dosha` | `DoshaService` | Kala Sarpa, Manglik, Pitru, Guru Chandala |
| `jyotish.compatibility` | `CompatibilityService` | Ashtakoota Guna Milan (36 points) |
| `jyotish.panchangStrength`| `PanchangStrengthService` | Chandrabalam & Tarabalam |
| `jyotish.udayaLagna` | `UdayaLagnaService` | Ascendant rising time intervals |
| `jyotish.ritual` | `RitualService` | Agnivasa, Shivavasa, Homahuti |
| `jyotish.astrologyTime` | `AstrologyTimeService` | Ghatis, Vighatis, Vedic time conversions |

#### Planetary Position Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getPlanetPosition({planet, dateTime, location, flags?})` | `Future<PlanetPosition>` | Calculate single planet position |
| `getMultiplePlanetPositions({planets, dateTime, location, flags?})` | `Future<Map<Planet, PlanetPosition>>` | Calculate multiple planets |
| `getAllPlanetPositions({dateTime, location, flags?})` | `Future<Map<Planet, PlanetPosition>>` | All major planets (Sun-Pluto) |

#### Chart Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateVedicChart({required dateTime, required location, houseSystem = 'W', includeOuterPlanets = false, flags?})` | `Future<VedicChart>` | Complete Vedic birth chart |
| `getDivisionalChart({required rashiChart, required type, config?})` | `VedicChart` | Calculate divisional chart (D1-D60, D249) |
| `calculateNatalChart(...)` | `Future<VedicChart>` | Legacy alias for `calculateVedicChart` |
| `calculateSpecialLagnas(chart, sunrise, {sunLongitudeAtSunrise})` | `SpecialLagnas` | Calculates Bhava, Hora, Ghati, Varnada, Sree, Pranapada, and Indu Lagnas |

#### Aspect Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getAspects({dateTime, location, config?})` | `Future<List<AspectInfo>>` | All planetary aspects |
| `getAspectsForPlanet({planet, dateTime, location})` | `Future<List<AspectInfo>>` | Aspects for specific planet |
| `getChartAspects(chart, {config?})` | `List<AspectInfo>` | Aspects within a chart |
| `getRashiAspects(chart, {activeOnly?})` | `List<RashiDrishtiInfo>` | Jaimini Sign Aspects (Movable/Fixed/Dual) |

#### Dasha Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getVimshottariDasha({required natalChart, levels = 3, birthTimeUncertainty?, yearLength?})` | `Future<DashaResult>` | Vimshottari Dasha (120-year). yearLength: 365.25 (default) or 360.0 for Savana year |
| `getYoginiDasha({required natalChart, levels = 3, birthTimeUncertainty?})` | `Future<DashaResult>` | Yogini Dasha (36-year) |
| `getCharaDasha({required natalChart, levels?})` | `Future<CharaDashaResult>` | Chara Dasha (Jaimini) |
| `getNarayanaDasha({required chart, levels?})` | `Future<NarayanaDashaResult>` | Narayana Dasha (Jaimini) |
| `getAshtottariDasha({required natalChart, scheme = AshtottariScheme.ardra, forceCalculation = false})` | `Future<DashaResult>` | Ashtottari Dasha (108-year) |
| `getKalachakraDasha({required natalChart, levels = 2})` | `Future<DashaResult>` | Kalachakra Dasha (levels 1=MD, 2=AD) |
| `getCurrentDasha({required natalChart, required targetDate, type?})` | `Future<List<DashaPeriod>>` | Current active period hierarchy |

#### Professional Analysis Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getStrengthReport(chart)` | `Future<ChartStrengthReport>` | Combined planetary strength summary |
| `getPlanetStrengthReport(chart)` | `Future<StrengthReport>` | Classical Shadbala & Vimshopaka summary |
| `getHouseStrengthSummary(chart)` | `Future<HouseStrengthSummary>` | Bhava Bala summary for all 12 houses |
| `getGrahaAvastha(planet, chart)` | `GrahaAvastha` | Baladi & Jagratadi states |
| `checkGrahaYuddha(chart)` | `GrahaYuddha?` | Detects planetary war (<1° separation) |
| `findEventTimingWindows(request)` | `Future<List<EventTimingWindow>>` | Search for dates matching Dasha+Transit criteria |
| `getD10CareerAnalysis({required natalChart})` | `D10CareerAnalysis` | Career specialization from Dashamsha |
| `getKPDivisionTable()` | `List<KPDivisionEntry>` | Full 249 sub-lord boundary table |
| `analyzeSarvatobhadra({required natalChart, required transitPositions})` | `Future<SarvatobhadraAnalysis>` | Transit Vedha analysis on 81-square grid |
| `getTajakaEnhancements({required natalChart, required annualChart, required age})` | `TajakaEnhancement` | Muntha, Sahams, and Tajaka Yogas |

#### Varshapal (Annual Chart) Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getVarshapal({required birthDateTime, required varshaDateTime, required location, houseSystem?, checkDate?, flags?})` | `Future<Varshapal>` | Annual chart for specific year |
| `getCurrentVarshapal({required birthDateTime, required location, houseSystem?, checkDate?, flags?})` | `Future<Varshapal>` | Current year's annual chart |

#### Transit Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getTransitPositions({required natalChart, transitDateTime?, location})` | `Future<Map<Planet, TransitInfo>>` | Transit positions vs natal |
| `getTransitEvents({required natalChart, required startDate, required endDate, location, planets?})` | `Future<List<TransitEvent>>` | Transit events in date range |
| `calculateSpecialTransits({required natalChart, checkDate?, location})` | `Future<SpecialTransits>` | Sade Sati, Dhaiya, Panchak |
| `predictSadeSatiPeriods(natalChart, {yearsBefore?, yearsAfter?})` | `List<Map<String, dynamic>>` | Past/future Sade Sati periods |
| `getFavorableTransitSigns(planet, chart)` | `List<int>` | Favorable transit signs from natal Ashtakavarga |

#### Sunrise/Sunset & Rise/Set Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getSunriseSunset({required date, required location, atpress?, attemp?, hinduRising = false})` | `Future<(DateTime?, DateTime?)>` | High-precision sunrise/sunset (set `hinduRising: true` for disc center, no refraction) |
| `getRiseSet({required planet, required date, required location, required rsmi, atpress?, attemp?})` | `Future<DateTime?>` | Planet rise/set/transit time |
| `getMeridianTransit({required planet, required date, required location})` | `Future<DateTime?>` | Exact meridian transit moment |
| `getPlanetVisibility(planet, dateTime, location)` | `Future<PlanetVisibility>` | Planetary visibility and elongation |
| `getEclipseData(time, location, type)` | `Future<EclipseData?>` | Eclipse visibility, magnitude, and timings |

#### Panchanga Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `calculatePanchanga({required dateTime, required location, atmosphericPressure?, atmosphericTemperature?})` | `Future<Panchanga>` | Complete Panchanga (5 limbs) |
| `getTithi({required dateTime, required location})` | `Future<TithiInfo>` | Lunar day |
| `getTithiJunction({required targetTithiNumber, required startDate, required location})` | `Future<DateTime>` | Exact time a Tithi begins/ends |
| `getTithiEndTime({required dateTime, required location})` | `Future<DateTime>` | Precise Tithi end time |
| `getNakshatraJunction({required targetNakshatraNumber, required startDate, required location})` | `Future<DateTime>` | Exact time a Nakshatra begins/ends |
| `getNakshatraEndTime({required dateTime, required location})` | `Future<DateTime>` | Precise Nakshatra end time |
| `getYogaJunction({required targetYogaNumber, required startDate, required location})` | `Future<DateTime>` | Exact time a Yoga begins/ends |
| `getYogaEndTime({required dateTime, required location})` | `Future<DateTime>` | Precise Yoga end time |
| `getYoga({required dateTime, required location})` | `Future<YogaInfo>` | Sun-Moon combination |
| `getKarana({required dateTime, required location})` | `Future<KaranaInfo>` | Half-Tithi |
| `getVara({required dateTime, required location})` | `Future<VaraInfo>` | Weekday/planetary lord |
| `getNakshatra({required dateTime, required location})` | `Future<NakshatraInfo>` | Moon's nakshatra |
| `getNakshatraWithAbhijit({required dateTime, required location})` | `Future<NakshatraInfo>` | With 28th nakshatra |
| `calculateAbhijitMuhurta({required date, required location})` | `Future<AbhijitMuhurta>` | Auspicious midday period |
| `calculateBrahmaMuhurta({required date, required location})` | `Future<BrahmaMuhurta>` | Auspicious pre-dawn period |
| `calculateNighttimeInauspicious({required date, required location})` | `Future<NighttimeInauspiciousPeriods>` | Nighttime inauspicious times |
| `getMoonPhaseDetails({required dateTime, required location})` | `Future<MoonPhaseDetails>` | Illumination, age, velocity |

#### Ashtakavarga Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateAshtakavarga(natalChart)` | `Ashtakavarga` | Complete Ashtakavarga |
| `calculateAshtakavargaWithShodhana(natalChart)` | `AshtakavargaWithShodhana` | Raw + Shodhana Reductions |
| `calculatePrastaraAshtakavarga(chart, planet)` | `PrastaraResult` | Prastara Ashtakavarga grid for planet |
| `analyzeAshtakavargaTransit({required ashtakavarga, required transitPlanet, required transitSign, transitDate?})` | `TransitAnalysis` | Transit strength analysis |
| `getAshtakavargaReductions(ashtakavarga, {trikonaReduction = true, ekadhipatiReduction = true})` | `Ashtakavarga` | Reduced Ashtakavarga |
| `calculatePinda(ashtakavarga)` | `Map<Planet, PindaResult>` | Rashi + Graha Pinda strength |
| `calculateYogaPinda(ashtakavarga)` | `Map<Planet, YogaPindaResult>` | Auspicious Yoga Pinda |
| `calculateShodhyaPinda(ashtakavarga)` | `ShodhyaPindaResult` | Reduced Shodhya Pinda |
| `calculateHousePinda(ashtakavarga, houseNumber)` | `double` | Pinda for specific house |
| `calculateAllHousesPinda(ashtakavarga)` | `Map<int, double>` | Pinda for all 12 houses |
| `applyTrikonaShodhana(ashtakavarga)` | `Ashtakavarga` | Applies trine reduction |
| `applyEkadhipatiShodhana(ashtakavarga)` | `Ashtakavarga` | Applies lordship reduction |
| `scoreTransits(chart, transitPositions)` | `Map<Planet, AshtakavargaTransit>` | Score transits against natal Ashtakavarga |

#### KP System Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateKPData(natalChart, {useNewAyanamsa = true})` | `Future<KPCalculations>` | Complete KP data (Sub-Lords, ABCD significators) |
| `getKPCalculations(chart)` | `Future<KPCalculations>` | Alias for `calculateKPData` |
| `getSubLord(longitude)` | `Planet?` | Sub-Lord for longitude |
| `getSubSubLord(longitude)` | `Planet?` | Sub-Sub-Lord |
| `getSubSubSubLord(longitude)` | `Planet?` | Sub-Sub-Sub-Lord |
| `getHouseGroupSignificators(significators)` | `KPHouseGroupSignificators` | House group significators |
| `calculateTransitKPDivisions(transitPositions)` | `Map<Planet, KPDivision>` | Transit KP divisions |
| `compareTransitToNatal({required natalChart, natalKP?, transitDateTime?, location, useNewAyanamsa = true})` | `Future<List<KPTransitComparison>>` | Transit vs natal Sub-Lord comparison |
| `getKPRulingPlanets({required chart, useNewAyanamsa = true})` | `Future<KPRulingPlanets>` | Seven KP Ruling Planets for a query moment |

> **Accuracy note (v2.2.0)**: C and D significators use the chart's actual Placidus house cusps (`getOwnedHousesFromChart`) instead of the fixed natural Aries Lagna sign map.

#### Muhurta Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateMuhurta({required date, required sunrise, required sunset, required location, tithiPeriods?, nakshatraPeriods?})` | `Muhurta` | Complete Muhurta with Special Yogas |
| `calculateMuhurtaScore({required dateTime, required location, birthChart?, category?, requiredActivity?})` | `Future<MuhurtaScore>` | 0-100% composite suitability score |
| `scanMuhurtaSuitability({required startDate, required endDate, required location, birthChart?, intervalMinutes = 30, category?})` | `Future<List<MuhurtaSuitabilityWindow>>` | Scans windows for optimal timing |
| `getHoraPeriods({required date, required sunrise, required sunset})` | `List<HoraPeriod>` | Planetary hours |
| `getCurrentHora({required dateTime, required location})` | `Future<HoraPeriod>` | Current planetary hour |
| `getHorasForDay({required date, required location})` | `Future<List<HoraPeriod>>` | All Horas for a day |
| `getHoraLordForHour({required date, required hour, required location})` | `Future<Planet>` | Lord of a specific hora |
| `getChoghadiya({required date, required sunrise, required sunset})` | `ChoghadiyaPeriods` | Choghadiya periods |
| `getCurrentChoghadiya({required dateTime, required location})` | `Future<Choghadiya>` | Current Choghadiya |
| `getInauspiciousPeriods({required date, required sunrise, required sunset})` | `InauspiciousPeriods` | Rahukalam, Gulikalam, Yamagandam |
| `findBestMuhurta({required muhurta, required activity})` | `List<MuhurtaPeriod>` | Best times for activity |
| `getCurrentGowriPanchangam({required dateTime, required location})` | `Future<GowriPanchangamInfo>` | Current Gowri Panchangam |
| `calculateHoraLordsForDay({required date, required location})` | `Future<List<Planet>>` | All 24 Hora lords for a day |

#### Nakshatra Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getNakshatra({required dateTime, required location})` | `Future<NakshatraInfo>` | Moon's nakshatra |
| `getNakshatraWithAbhijit({required dateTime, required location})` | `Future<NakshatraInfo>` | With 28th nakshatra |
| `getNakshatraForPlanet({required planet, required dateTime, required location})` | `Future<NakshatraInfo>` | Nakshatra for any planet |
| `isInAbhijitNakshatra(longitude)` | `bool` | Check if longitude is in Abhijit |
| `getAbhijitBoundaries()` | `(double, double)` | Abhijit start/end longitude |
| `getNakshatraEndTime({required dateTime, required location})` | `Future<DateTime>` | Precise Nakshatra end time |
| `getVara({required dateTime, required location})` | `Future<VaraInfo>` | Weekday/planetary lord |

#### Masa Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getMasa({required dateTime, required location, type = MasaType.amanta})` | `Future<MasaInfo>` | Lunar month |
| `getAmantaMasa({required dateTime, required location})` | `Future<MasaInfo>` | Amanta system |
| `getPurnimantaMasa({required dateTime, required location})` | `Future<MasaInfo>` | Purnimanta system |
| `getSamvatsara({required dateTime, required location})` | `Future<String>` | 60-year Jovian cycle name |
| `getSamvatInfo({required dateTime, required location})` | `Future<SamvatInfo>` | Vikram/Shaka/Gujarati Samvat and Samvatsara number |
| `getAyana({required dateTime, required location})` | `Future<Ayana>` | Uttarayana or Dakshinayana |
| `getPravishte({required dateTime, required location})` | `Future<PravishteInfo>` | Solar day (1-31) and solar Rashi month |
| `getMasaListForYear({required year, required location, type = MasaType.amanta})` | `Future<List<MasaInfo>>` | All months in year |
| `getRitu(masaInfo)` | `Ritu` | Hindu season |
| `getRituDetails({required dateTime, required location})` | `Future<RituInfo>` | Detailed season info |

#### Ephemeris Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateHouses({required dateTime, required location, houseSystem = 'W'})` | `Future<Map<String, List<double>>>` | House cusps and ascendant/MC |

#### Shadbala & Strength Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getShadbala(chart)` | `Future<Map<Planet, ShadbalaResult>>` | Six-fold planetary strength |
| `getVimshopakBala(planet, chart)` | `double` | 20-fold planetary strength for one planet |
| `getAllPlanetsVimshopakBala(chart)` | `Map<Planet, VimshopakBala>` | 20-fold strength for all planets (sync) |
| `getAllPlanetsVimshopakBalaAsync(chart)` | `Future<Map<Planet, VimshopakBala>>` | 20-fold strength for all planets (background) |
| `getIshtaphala(planet, chart, shadbala)` | `double` | Auspicious potential (0-60) |
| `getKashtaphala(planet, chart, shadbala)` | `double` | Inauspicious potential (0-60) |
| `getChartStrengthReport(chart)` | `Future<ChartStrengthReport>` | Comprehensive strength report |
| `getAllGrahaAvasthas(chart)` | `Map<Planet, GrahaAvastha>` | Avasthas for all planets |

#### Panchang Strength, Udaya Lagna & Rituals

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateChandrabalam({required currentMoonNakshatra})` | `ChandrabalamInfo` | Moon strength for all 12 Rashis |
| `calculateTarabalam({required birthNakshatraIndex, required currentNakshatra})` | `TarabalamInfo` | Star strength (Janma, Sampat, Vipat…) |
| `calculateUdayaLagnas({required date, required location, required sunrise})` | `Future<List<UdayaLagnaPeriod>>` | 12 daily ascendant rising periods |
| `calculateRitualElements({required panchanga})` | `RitualElements` | Homahuti, Agnivasa, Shivavasa, Kumbha Chakra |

#### Timezone Utilities (Static)

No initialization required — call directly on the class.

| Method | Returns | Description |
|--------|---------|-------------|
| `Jyotish.localToUtc(DateTime localDt, String zoneId)` | `DateTime` | Convert local time to UTC using IANA timezone |
| `Jyotish.getTimezoneOffset(DateTime date, String zoneId)` | `Duration` | UTC offset for a timezone on a specific date (DST-aware) |
| `Jyotish.availableTimezones` | `List<String>` | All available IANA timezone identifiers |
| `Jyotish.getCurrentVarshaNumber(DateTime date, {int? referenceYear})` | `int` | Current Jovian Samvatsara varsha number (1-60, 1987 Prabhava reference epoch) |

#### Sudarshan Chakra & Bhava Bala

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateSudarshanChakra(chart)` | `SudarshanChakraResult` | Triple-perspective strength analysis |
| `getSudarshanChakra(chart)` | `SudarshanChakraResult` | Alias for `calculateSudarshanChakra` |
| `getBhavaBala(chart)` | `Future<Map<int, BhavaBalaResult>>` | House Strength (Bhava Bala service) |
| `getStrengthBhavaBala({required chart, required shadbalaResults})` | `Map<int, double>` | House Strength (Strength Analysis service) |

#### Gochara Vedha (Transit Obstruction)

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateGocharaVedha({required transitPlanet, required houseFromMoon, required moonNakshatra, otherTransits = const {}})` | `Future<VedhaResult>` | Check Vedha for single transit |
| `calculateMultipleGocharaVedha({required transits, required moonNakshatra})` | `Future<List<VedhaResult>>` | Check Vedha for multiple transits |
| `hasMutualVedha(planet1, house1, planet2, house2)` | `bool` | Check bidirectional obstruction |
| `findFavorablePeriodsWithoutVedha(transitsOverTime)` | `List<FavorablePeriod>` | Find clear transit windows |
| `getVedhaRemedies(vedhaResult)` | `List<String>` | Suggest remedies for obstruction |

#### Extended Dasha Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getCharaDasha({required natalChart, levels?})` | `Future<CharaDashaResult>` | Chara Dasha (Jaimini) — sign-based periods |
| `getNarayanaDasha({required chart, levels?})` | `Future<NarayanaDashaResult>` | Narayana Dasha (Jaimini) — starting sign by Lagna vs 7th strength |

#### Prashna (Horary) Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `calculatePrashnaArudha(seed)` | `Rashi` | Arudha based on seed (1-249) |
| `calculatePrashnaSphutas(chart)` | `Future<PrashnaSphutas>` | Trisphuta, Chatursphuta, etc. |
| `calculateGulikaSphuta(chart)` | `Future<double>` | Gulika position |

#### House Strength & Vimsopaka Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getEnhancedBhavaBala(chart)` | `Future<Map<int, EnhancedBhavaBalaResult>>` | Enhanced house strength |
| `getVimsopakaBala(chart)` | `Map<Planet, VimsopakaBalaResult>` | Divisional chart strength (sync) |
| `getVimsopakaBalaAsync(chart)` | `Future<Map<Planet, VimsopakaBalaResult>>` | Divisional chart strength (background isolate) |

#### Nadi Astrology Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateNadiChart(chart)` | `NadiChart` | Complete Nadi positions |
| `getNadiFromLongitude(longitude)` | `NadiInfo` | Nadi for longitude |
| `getNadiInterpretation(nadiNumber)` | `String` | Nadi prediction |
| `identifyNadiSeed(nakshatra, pada)` | `NadiSeedResult` | Primary Nadi seed |

#### Progeny (Child) Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `analyzeProgeny(chart)` | `ProgenyResult` | Complete progeny analysis |
| `analyzeFifthHouse(chart)` | `FifthHouseStrength` | 5th house analysis |
| `analyzeJupiterCondition(chart)` | `JupiterCondition` | Jupiter as child karaka |
| `detectChildYogas(chart)` | `List<ChildYoga>` | Favorable combinations |
| `analyzeD7Chart(chart)` | `D7Analysis` | D7 chart analysis for progeny |

#### Natal & Raja Yoga Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `detectNatalYogas(chart)` | `List<NatalYoga>` | Detects 280+ standard solar, lunar, Nabhasa, and Raja yogas |

#### Dosha Detection Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `checkNatalDoshas(chart)` | `FullDoshaReport` | Full report of all individual natal doshas |
| `checkKalaSarpaDosha(chart)` | `KalaSarpaDoshaResult` | Scans if all planets are hemmed between Rahu and Ketu |
| `checkManglikDoshaWithRamanExceptions(chart)` | `ManglikDoshaResult` | Checks Manglik placement applying 17 Raman exceptions |
| `checkPitruDosha(chart)` | `PitruDoshaResult` | Scans Sun/Moon/9th house node afflictions |
| `checkGuruChandalaDosha(chart)` | `GuruChandalaDoshaResult` | Jupiter conjoined Rahu/Ketu with strength mitigation |
| `checkGandaMoolaDosha(chart)` | `GandaMoolaDoshaResult` | Moon birth in Ketu/Mercury junction Nakshatras |
| `checkKalathraDosha(chart)` | `KalathraDoshaResult` | Malefics in spouse houses (1, 2, 4, 7, 8, 12) from Lagna/Moon |
| `checkGhataDosha(chart)` | `ConjunctionDoshaResult` | Mars and Saturn conjoined in the same house |
| `checkShrapitDosha(chart)` | `ConjunctionDoshaResult` | Saturn and Rahu conjoined in the same house |

#### Marriage Compatibility Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateCompatibility(boyChart, girlChart)` | `CompatibilityResult` | Full compatibility + doshas |
| `calculateCompatibilityReport(boyChart, girlChart)` | `CompatibilityReport` | Comprehensive breakdown report |
| `calculateGunaMilan(boyChart, girlChart)` | `GunaScores` | All 8 Ashtakoota scores |
| `calculateVashya(boyChart, girlChart)` | `int` | Rashi-based classification (0-2 pts) |
| `calculateYoni(boyNakshatra, girlNakshatra)` | `int` | Standard 14x14 matrix scoring (0-4 pts) |
| `checkManglikDosha(chart)` | `ManglikDoshaResult` | Mars in 1/2/4/7/8/12 houses |
| `checkNadiDosha(boyChart, girlChart)` | `NadiDoshaResult` | Nadi match with cancellation rules |
| `checkBhakootDosha(boyChart, girlChart)` | `BhakootDoshaResult` | 2/12, 5/9, 6/8 pairs with cancellation rules |
| `checkDoshas(boyChart, girlChart)` | `DoshaCheck` | All dosha checks combined |
| `calculateDashaCompatibility(boyChart, girlChart)` | `DashaCompatibility` | Dasha timing compatibility |

#### Jaimini Astrology Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getAtmakaraka(chart, {useEightKarakaScheme = true})` | `Planet` | Soul planet (highest degree) |
| `getCharaKarakas(chart, {useEightKarakaScheme = true})` | `CharaKarakaResult` | All 7 or 8 Chara Karakas |
| `getKarakamsa({required rashiChart, required navamsaChart})` | `KarakamsaInfo` | Soul planet in Navamsa |
| `getRashiDrishti(chart)` | `List<RashiDrishtiInfo>` | Sign-based aspects |
| `getActiveRashiDrishti(chart)` | `List<RashiDrishtiInfo>` | Aspects from occupied signs |
| `getArudhaPadas(chart)` | `ArudhaPadaResult` | Arudha Padas for all houses |
| `getArudhaLagna(chart)` | `ArudhaPadaInfo` | Arudha Lagna (AL) |
| `getUpapada(chart)` | `ArudhaPadaInfo` | Upapada Lagna (UL) |
| `getAllArgalas(chart)` | `Map<int, List<ArgalaInfo>>` | Argalas for all houses |
| `getArgalaForHouse(chart, house)` | `List<ArgalaInfo>` | Argala for specific house |

#### Compatibility & Miscellaneous Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `getPlanetaryRelationships({required natalChart})` | `List<PlanetaryRelationship>` | Panchadha Maitri (flat list) |
| `getPlanetaryRelationshipsMatrix(chart)` | `Map<Planet, Map<Planet, PlanetaryRelationship>>` | 5-fold friendship matrix (O(1) lookup) |
| `getBhavaChalit(chart)` | `BhavaChalit` | Cuspal chart with mid-cusp boundaries |
| `getAyanamsa({required dateTime, mode?, location?})` | `Future<double>` | Ayanamsa offset for a date/mode |
| `getPlanetaryRelationship(planet, other, chart)` | `PlanetaryRelationship` | Relationship between two planets |

#### Cleanup

```dart
jyotish.dispose();
```

---

## New in v2.4.0

### Bhava Chalit (Cuspal Chart)

Bhava Chalit redistributes planets to houses based on **mid-cusp boundaries** (midpoint between
adjacent house cusps) rather than fixed 30┬░ sign edges. This distinction is most significant with
non-Whole-Sign house systems (Placidus, KochΓÇª) and is key for transit/dasha timing.

```dart
// Get the Rashi chart first
final rashiChart = await jyotish.calculateVedicChart(
  dateTime: birthDate,
  location: location,
  houseSystem: 'P', // Placidus ΓÇö most meaningful for Chalit
);

// Compute Bhava Chalit
final chalit = jyotish.getBhavaChalit(rashiChart);

// See which planets shifted
for (final s in chalit.shiftedPlanets) {
  print('${s.planet.displayName}: Rashi H${s.rashiHouse} ΓåÆ Chalit H${s.bhavaHouse}');
}

// Query a specific planet
final jupBhava = chalit.getBhavaForPlanet(Planet.jupiter);

// Query by longitude
final bhavaNum = chalit.getBhavaForLongitude(56.7);
```

**BhavaChalit properties:**

| Property | Type | Description |
|----------|------|-------------|
| `bhavas` | `List<BhavaInfo>` | 12 bhavas with mid-cusp boundaries |
| `chart` | `VedicChart` | Source Rashi chart |
| `shiftedPlanets` | `List<({planet, rashiHouse, bhavaHouse})>` | Planets that changed house |

**BhavaInfo properties:**

| Property | Type | Description |
|----------|------|-------------|
| `houseNumber` | `int` | 1ΓÇô12 |
| `midCuspStart` | `double` | Entry longitude (┬░) |
| `midCuspEnd` | `double` | Exit longitude (┬░) |
| `cusp` | `double` | Actual house cusp (┬░) |
| `planets` | `List<Planet>` | Planets in this bhava |

---

### Pancha-Vargeeya Maitri

The 5-fold friendship table combines Naisargika (natural) + Tatkalika (temporal) relationships
into the Panchadha Maitri compound result.

```dart
// Flat list ΓÇö one entry per ordered pair (7├ù6 = 42 items)
final rels = jyotish.getPlanetaryRelationships(natalChart: chart);
for (final r in rels) {
  print('${r.planet.displayName}ΓåÆ${r.otherPlanet.displayName}: ${r.compound.displayName}');
}

// Matrix ΓÇö nested map for O(1) pair lookups
final matrix = jyotish.getPlanetaryRelationshipsMatrix(chart);
final sunJupiter = matrix[Planet.sun]![Planet.jupiter]!;
print('Natural: ${sunJupiter.natural}')    // friend
print('Temporal: ${sunJupiter.temporary}') // depends on chart
print('Compound: ${sunJupiter.compound}')  // Panchadha result
```

**PlanetaryRelationship fields:**

| Field | Type | Description |
|-------|------|-------------|
| `natural` | `RelationshipType` | Naisargika Maitri |
| `temporary` | `RelationshipType` | Tatkalika Maitri (chart placement) |
| `compound` | `RelationshipType` | Panchadha Maitri (combined) |

**Panchadha Maitri combination rule:**

| Natural | Temporal | Compound |
|---------|----------|----------|
| Friend | Friend | `greatFriend` |
| Friend | Enemy | `neutral` |
| Neutral | Friend | `friend` |
| Neutral | Enemy | `enemy` |
| Enemy | Friend | `neutral` |
| Enemy | Enemy | `greatEnemy` |

---

### Ayanamsa Utility

```dart
// Get Lahiri ayanamsa for a date
final lah = await jyotish.getAyanamsa(dateTime: date);
print('Lahiri: ${lah.toStringAsFixed(4)}┬░');

// Compare with KP ayanamsa
final kp = await jyotish.getAyanamsa(
  dateTime: date,
  mode: SiderealMode.krishnamurtiVP291,
);
print('KP: ${kp.toStringAsFixed(4)}┬░');
print('Difference: ${(kp - lah).abs().toStringAsFixed(4)}┬░');
```

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `dateTime` | `DateTime` | required | Date for calculation |
| `mode` | `SiderealMode` | `lahiri` | Ayanamsa system |
| `location` | `GeographicLocation?` | null | Optional for timezone |

---

### Reference Chart Test Suite

A validated regression test suite is provided at `test/reference_charts_test.dart`.
The primary reference chart is **India Independence (15 Aug 1947, 00:00 IST, New Delhi)**.

Run with:
```bash
dart test test/reference_charts_test.dart
```

Requires Swiss Ephemeris data files in the `ephe/` directory (same as integration tests).

Tests cover:
- Planetary sign placements (all 7 planets + Rahu)
- House placements (Whole Sign, Taurus Ascendant)
- Planetary dignities
- Vimshottari dasha starting lord
- `getAyanamsa()` values and `CalculationFlags.kp()` mode
- `getBhavaChalit()` output for Whole Sign chart
- `getPlanetaryRelationshipsMatrix()` for known pairs


### GeographicLocation

Represents a geographic location on Earth.

#### Constructors

```dart
// Decimal degrees
GeographicLocation({
  required double latitude,    // -90 to 90 (North positive)
  required double longitude,   // -180 to 180 (East positive)
  double altitude = 0.0,       // Meters above sea level
  String? timezone,            // IANA timezone ID
});

// From DMS
GeographicLocation.fromDMS({
  required int latDegrees,
  required int latMinutes,
  required double latSeconds,
  required bool isNorth,
  required int lonDegrees,
  required int lonMinutes,
  required double lonSeconds,
  required bool isEast,
  double altitude = 0.0,
  String? timezone,
});

// From JSON
GeographicLocation.fromJson(Map<String, dynamic> json);
```

#### Properties

| Property | Type | Description |
|----------|------|-------------|
| `latitude` | `double` | Latitude (-90 to 90) |
| `longitude` | `double` | Longitude (-180 to 180) |
| `altitude` | `double` | Meters above sea level |
| `timezone` | `String?` | IANA timezone ID |
| `latitudeDMS` | `Map<String, dynamic>` | Latitude in DMS format |
| `longitudeDMS` | `Map<String, dynamic>` | Longitude in DMS format |

#### Methods

| Method | Returns | Description |
|--------|---------|-------------|
| `copyWith({...})` | `GeographicLocation` | Create modified copy |
| `toJson()` | `Map<String, dynamic>` | Convert to JSON |

---

### CalculationFlags

Controls calculation behavior for planetary positions.

#### Factory Constructors

```dart
// Default flags (Deprecated - use traditionalist/modernPrecision)
@Deprecated('Use traditionalist() or modernPrecision()')
CalculationFlags.defaultFlags();

// Traditional Vedic standard (Mean Node, Lahiri) — system: traditional
CalculationFlags.traditionalist();

// Modern precision standard (True Node, Lahiri) — system: traditional
CalculationFlags.modernPrecision();

// Jagannatha Hora / PVRNR preset (True Pushya, True Node) — system: traditional
CalculationFlags.jhora();

// B.V. Raman preset (Raman Ayanamsa, Mean Node) — system: traditional
CalculationFlags.bvRaman();

// KP system (Krishnamurti VP291 ayanamsa) — system: kp
// Automatically selects Placidus ('P') house system in VedicChartService
CalculationFlags.kp();

// Sidereal with Lahiri ayanamsa — system: traditional
CalculationFlags.siderealLahiri();

// Custom sidereal mode — system: traditional
CalculationFlags.sidereal(SiderealMode mode);

// Topocentric calculations — system: traditional
CalculationFlags.topocentric();

// Specify node type (Mean vs True Node) — system: traditional
CalculationFlags.withNodeType(NodeType nodeType);
```

> **v2.4.0**: `CalculationFlags.kp()` added — uses `SiderealMode.krishnamurtiVP291` (the
> correct KP New Ayanamsa). Distinct from `SiderealMode.krishnamurti` (old Krishnamurti).
> Always use `kp()` for Krishnamurti Paddhati charts.
>
> **v2.5.0**: All factory constructors now carry an explicit `AstrologicalSystem` tag.
> `CalculationFlags.kp()` sets `system: AstrologicalSystem.kp`; all others set
> `system: AstrologicalSystem.traditional`. Use `.isKP` / `.isTraditional` getters to
> branch logic at runtime. See [New in v2.5.0](#new-in-v250-astrologicalsystem).

#### Main Constructor

```dart
CalculationFlags({
  AstrologicalSystem system = AstrologicalSystem.traditional, // NEW v2.5.0
  SiderealMode? siderealMode,
  bool useTopocentric = false,
  bool calculateSpeed = true,
  NodeType nodeType = NodeType.meanNode,
});
```

#### Properties

| Property | Type | Description |
|----------|------|-------------|
| `system` | `AstrologicalSystem` | **NEW v2.5.0** — Paradigm: `traditional` or `kp` |
| `isKP` | `bool` | **NEW v2.5.0** — `true` when `system == kp` |
| `isTraditional` | `bool` | **NEW v2.5.0** — `true` when `system == traditional` |
| `siderealMode` | `SiderealMode` | Ayanamsa mode |
| `useTopocentric` | `bool` | Use topocentric calculations |
| `calculateSpeed` | `bool` | Calculate planetary speed |
---

## New in v2.3.0

### Professional Features Suite

The "Professional Features" suite adds high-level analysis engines that aggregate core library data into predictive and strength-based reports.

### Graha Avastha & Strength Reports

Strength analysis now considers the **Avastha** (state) of the planet:
- **Baladi Avastha**: 5 states (Bala, Kumara, Yuva, Vriddha, Mrita) based on longitude parity in signs.
- **Jagratadi Avastha**: 3 states (Jagrat, Swapna, Sushupti) based on dignity.

The `StrengthReport` aggregates Shadbala, Vimshopaka, Dignity, and Avastha into a single score.

### Event Timing Engine

The `EventTimingService` searches for optimal windows by scoring:
1. **Dasha Favorability**: Active Dasha/Antardasha lords.
2. **Transit Support**: Transit positions of Dasha lords.
3. **Gochara Vedha**: Obstructions from other transiting planets.
4. **House Activation**: Transits through houses relevant to the event category (e.g., 2nd/7th for Marriage).

### Sarvatobhadra Chakra

A comprehensive transit analysis grid. It maps the 27 Nakshatras onto a square lattice and identifies **Vedha** (aspects) cast by transiting planets onto natal points (Moon, Ascendant, Sun).

### Tajaka Enhancements

Expands the annual `Varshapal` chart with:
- **Muntha**: The progressed Ascendant sign for the year.
- **Sahams**: Arabic Parts (Punya, Vidya, etc.) calculated from Sun/Moon/Ascendant.
- **Tajaka Yogas**: Specific annual aspects like *Itthasala* (applying) and *Ishrafa* (separating).

---

## Services

Services provide low-level access to specific calculation domains. For most use cases, use the `Jyotish` class which wraps these services.

### EphemerisService

Core planetary position calculations using Swiss Ephemeris.

```dart
final service = EphemerisService();
await service.initialize();
```

> **Thread Safety (v2.7.0)**: All FFI-dependent methods are now serialized via an internal `Lock`. This ensures that concurrent asynchronous calls (e.g., from multiple UI components) do not corrupt the global state of the Swiss Ephemeris C-library.


| Method | Returns | Description |
|--------|---------|-------------|
| `calculatePlanetPosition({planet, dateTime, location, flags})` | `Future<PlanetPosition>` | Calculate planet position |
| `getAyanamsa({dateTime, mode, timezoneId?})` | `Future<double>` | Get ayanamsa value |
| `calculateHouses({dateTime, location, houseSystem?})` | `Future<HouseSystem>` | Calculate house cusps |
| `getRiseSet({planet, date, location, rsmi, atpress?, attemp?, searchFromExactTime?})` | `Future<DateTime?>` | Rise/set time. `searchFromExactTime` (default false) allows finding the correct moonset after a specific moonrise time. |
| `getSunriseSunset({date, location, atpress?, attemp?, hinduRising = false})` | `Future<(DateTime?, DateTime?)>` | Sunrise and sunset (`hinduRising: true` uses `bitHinduRising`; Vedic services default to `true`) |
| `getPlanetRiseSet({planet, date, location})` | `Future<(DateTime?, DateTime?)>` | Rise/set for any planet |
| `getMeridianTransit({planet, date, location, upperCulmination})` | `Future<DateTime?>` | Upper/lower culmination |
| `getPlanetVisibility({planet, date, location})` | `Future<PlanetVisibility>` | Heliacal rise/set |
| `getEclipseData({date, location, eclipseType})` | `Future<EclipseData?>` | Solar/lunar eclipse info |
| `getJulianDay(dateTime, {timezoneId?})` | `double` | DateTime to Julian Day |
| `dateTimeToJulianDay(dateTime, {timezoneId?})` | `double` | Converts a DateTime to Julian Day number |
| `dispose()` | `void` | Release resources |
| `isInitialized` | `bool` | Whether the service has been initialized |

---

### EclipseService

Predicts future and past solar and lunar eclipses.

```dart
final service = EclipseService(ephemerisService.bindings);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `predictLunarEclipses({startDate, count})` | `Future<List<EclipseData>>` | Predicts the next `count` lunar eclipses globally |
| `predictSolarEclipses({startDate, count, location?})` | `Future<List<EclipseData>>` | Predicts the next `count` solar eclipses. If `location` is provided, filters for visibility at that location, otherwise searches globally. |
| `predictEclipses({startDate, count, location?, type})` | `Future<List<EclipseData>>` | Predicts the next `count` solar/lunar eclipses starting from `startDate` |
| `predictEclipsesInYear({year, location?})` | `Future<List<EclipseData>>` | Predicts all eclipses occurring in a specific Gregorian year |

---

### VedicChartService

Calculates complete Vedic astrology charts.

```dart
final service = VedicChartService(ephemerisService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateChart({dateTime, location, houseSystem?, includeOuterPlanets?, flags?})` | `Future<VedicChart>` | Complete Vedic chart |

**Planetary Dignity Priority (BPHS order)**

| Priority | Dignity | Rule |
|----------|---------|------|
| 1 | `exalted` | Planet in its exaltation sign |
| 2 | `debilitated` | Planet in its debilitation sign |
| 3 | `moolaTrikona` | Planet within BPHS MT degree range in MT sign |
| 4 | `ownSign` | Planet in its own sign (outside MT range) |
| 5 | `friendSign` / `enemySign` / `neutralSign` | Sign-lord friendship |

**Moola Trikona Degree Ranges (BPHS)**

| Planet | Sign | MT Range |
|--------|------|----------|
| Sun | Leo | 0┬░ΓÇô20┬░ |
| Moon | Taurus | 4┬░ΓÇô20┬░ |
| Mars | Aries | 0┬░ΓÇô12┬░ |
| Mercury | Virgo | 16┬░ΓÇô20┬░ |
| Jupiter | Sagittarius | 0┬░ΓÇô10┬░ |
| Venus | Libra | 0┬░ΓÇô15┬░ |
| Saturn | Aquarius | 0┬░ΓÇô20┬░ |

**Debilitation Degree Corrections (v2.3.0)**

| Planet | Old value | Correct value |
|--------|-----------|---------------|
| Venus | 165.0┬░ (15┬░ Virgo) | 177.0┬░ (27┬░ Virgo) |

**Rahu/Ketu Dignity (v2.3.0)**
- Both `Planet.meanNode` and `Planet.trueNode` are supported for exaltation and debilitation
- **Rahu**: Exalted in Gemini, Debilitated in Sagittarius
- **Ketu**: Exalted in Sagittarius, Debilitated in Gemini (opposite Rahu)

**Planetary Relationships (v2.2.0)**
- MoonΓåÆVenus: corrected to **neutral** (0) per BPHS (was incorrectly set to enemy)
- Rahu/Ketu: full natural relationship sets added for Panchadha Maitri support.

---

### DashaService

Vedic dasha period calculations.

```dart
final service = DashaService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateVimshottariDasha({moonLongitude, birthDateTime, levels?, birthTimeUncertainty?, yearLength?, yearType?})` | `DashaResult` | Vimshottari (120-year) dasha with configurable `DashaYearType` |
| `streamVimshottariDasha({moonLongitude, birthDateTime, maxLevel?, yearLength?, yearType?})` | `Stream<DashaPeriod>` | Memory-efficient lazy Vimshottari stream |
| `calculateYoginiDasha({moonLongitude, birthDateTime, levels?, birthTimeUncertainty?})` | `DashaResult` | Yogini (36-year) dasha ΓÇö durations computed in **milliseconds** for precision |
| `calculateCharaDasha(rashiChart, {levels?})` | `CharaDashaResult` | Chara (Jaimini) dasha |
| `getNarayanaDasha(rashiChart, {levels?})` | `NarayanaDashaResult` | Jaimini sign-based dasha (4-tier Jaimini Rashi strength & odd/even progression) |
| `getAshtottariDasha(chart, {scheme?, forceCalculation?, levels?})` | `DashaResult` | 108-year cycle dasha (group-span nakshatra balance & nested Antardashas) |
| `getKalachakraDasha(chart)` | `KalachakraDashaResult` | Nakshatra-based dasha ΓÇö `balanceOfFirstDasha` computed from Moon's actual pada position |
| `getShoolaDasha(chart, {levels?, yearLength?, yearType?})` | `DashaResult` | Jaimini Shoola longevity dasha (12 signs x 9 years = 108 years) |
| `getDrigDasha(chart, {levels?, yearLength?, yearType?})` | `DashaResult` | Jaimini Drig dasha (Rashi-aspect sequence from 9th-12th houses) |
| `isAshtottariApplicable(chart)` | `bool` | Determines if Ashtottari Dasha is applicable per BPHS rules |
| `defaultYearLength` | `static const double` | Default Julian year length = 365.25 |
| `gregorianYearLength` | `static const double` | Gregorian solar year length = 365.2425 |
| `siderealYearLength` | `static const double` | Sidereal solar year length = 365.256363 |
| `savanaYearLength` | `static const double` | Savana year length = 360.0 |
| `lunarYearLength` | `static const double` | Lunar synodic year length = 354.36707 |
| `vimshottariSequence` | `static const List<Planet>` | Vimshottari planet order |

**`DashaYearType` values:** `julian` (365.25d), `gregorian` (365.2425d), `sidereal` (365.256363d), `savana` (360.0d), `lunar` (354.36707d).

> **Accuracy Fixes (v2.3.0)**:
> - **Yogini Dasha (Issue 8)**: Antardasha and Pratyantardasha durations now accumulated in milliseconds to eliminate day-rounding drift across sub-period chains.
> - **Kalachakra Dasha (Issue 12)**: `DashaResult.balanceOfFirstDasha` is now the actual remaining days calculated from the Moon's proportional position within its pada (was hardcoded to 0).
> - **Narayana Dasha (Issue 13)**: The 12-sign sequence now follows consecutive zodiacal order (forward for odd starting signs, reverse for even) per the Jaimini rule, replacing the incorrect `i ├ù 6` modulo formula.

---

### VarshapalService

Varshapal (Annual Chart) calculations. The annual chart is calculated from the birthday each year.

```dart
final service = VarshapalService(ephemerisService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateVarshapal({birthDateTime, varshaDateTime, location, houseSystem?, checkDate?})` | `Future<Varshapal>` | Annual chart for a specific year |
| `calculateCurrentVarshapal({birthDateTime, location, houseSystem?, checkDate?})` | `Future<Varshapal>` | Current year's annual chart |
| `calculateSolarReturn({birthDateTime, targetYear, location, flags?})` | `Future<DateTime>` | Exact millisecond the transiting Sun returns to its natal longitude |
| `calculatePanchavargiyaBala(Planet planet, VedicChart chart)` | `PanchavargiyaBalaResult` | Calculates the five-fold strength of a planet |
| `determineVarshesh({natalChart, annualChart, balaMap, varshaDateTime, birthDateTime})` | `Planet` | Selects Year Lord based on classical Panchadhikari rules |
| `calculateMuddaDasha({birthDateTime, varshaDateTime, annualChart, location, flags})` | `Future<List<VarshapalPeriod>>` | Calculates scaled Vimshottari periods for the annual year |
| `getVarshapal(...)` | `Future<Varshapal>` | Alias for `calculateVarshapal` |
| `calculateCurrentVarshapal(...)` | `Future<Varshapal>` | Alias for `calculateCurrentVarshapal` (corrected description/redundancy check) |
| `getSamvatsaraName(int yearNumber)` | `static String` | Gets Samvatsara name from year number (1-60) |
| `getCurrentVarshaNumber(DateTime date, {int? referenceYear})` | `static int` | Gets current varsha number (1-60). `referenceYear` defaults to `DateTime.now().year`; reference epoch: 1987 = Prabhava (year 1). |

> **Classical Parity & Accuracy (v2.20.7)**:
> - **Prabhava Epoch**: Fixed Jovian 60-year North Indian cycle anchor to 1987 = Prabhava (year 1).
> - **Hayanaratna Bounds**: Egyptian term (Hadda) boundaries strictly follow classical Tajaka *Hayanaratna* (e.g., Gemini, Leo, Scorpio distributions) rather than Western Ptolemaic variants.
> - **Diurnal Sect**: IsDay calculation accurately reflects the birth chart's diurnal/nocturnal sectarian status for Panchadhikari selection.

---

### PanchangaService

Panchanga (five limbs) calculations.

```dart
final service = PanchangaService(ephemerisService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculatePanchanga({dateTime, location, atmosphericPressure?, atmosphericTemperature?})` | `Future<Panchanga>` | Complete Panchanga |
| `getTithi({dateTime, location})` | `Future<TithiInfo>` | Tithi (lunar day) |
| `getYoga({dateTime, location})` | `Future<YogaInfo>` | Yoga (Sun+Moon combination) |
| `getKarana({dateTime, location})` | `Future<KaranaInfo>` | Karana (half-Tithi) |
| `getVara(date, location)` | `Future<VaraInfo>` | Vara (weekday lord) |
| `getNakshatra({dateTime, location})` | `Future<NakshatraInfo>` | Moon's nakshatra |
| `getTithiEndTime({dateTime, location})` | `Future<DateTime>` | Precise Tithi end |
| `getNakshatraEndTime({dateTime, location})` | `Future<DateTime>` | Precise Nakshatra end |
| `getYogaEndTime({dateTime, location})` | `Future<DateTime>` | Precise Yoga end |
| `getTithiJunction({targetTithiNumber, startDate, location})` | `Future<DateTime>` | Microsecond-precision Tithi change |
| `getNakshatraJunction({targetNakshatraNumber, startDate, location})` | `Future<DateTime>` | Microsecond-precision Nakshatra change |
| `getYogaJunction({targetYogaNumber, startDate, location})` | `Future<DateTime>` | Microsecond-precision Yoga change |
| `calculateAbhijitMuhurta({date, location})` | `Future<AbhijitMuhurta>` | 8th Muhurta (1/15th of daytime) |
| `calculateBrahmaMuhurta({date, location})` | `Future<BrahmaMuhurta>` | 14th Muhurta of night (uses previous sunset → today sunrise) |
| `calculateNighttimeInauspicious({date, location})` | `Future<NighttimeInauspiciousPeriods>` | Night Rahu/Gulika/Yamagandam |
| `getMoonPhaseDetails({dateTime, location})` | `Future<MoonPhaseDetails>` | Comprehensive lunar data |

> **API Change (v2.1.0)**: `TithiInfo.tithiNames` has been replaced.
> Use `TithiInfo.nameFromNumber(int tithiNumber)` to get the correct name for
> any Tithi (1–30). This correctly returns **"Purnima"** for Shukla Tithi 15
> and **"Amavasya"** for Krishna Tithi 15. Direct access via `shuklaTithiNames`
> and `krishnaTithiNames` lists is also available.
>
> **API Change (v2.1.0)**: `MoonPhaseDetails.illumination` now uses the correct
> cosine formula. New Moon (elongation=0°) = **0%**, Full Moon (180°) = **100%**.
> The old formula was inverted.

---

### AshtakavargaService

Ashtakavarga (eightfold division) calculations.

```dart
final service = AshtakavargaService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateAshtakavarga(natalChart)` | `Ashtakavarga` | Complete Ashtakavarga |
| `analyzeTransit({ashtakavarga, transitPlanet, transitSign, transitDate?})` | `TransitAnalysis` | Transit strength |
| `getFavorableTransitSigns(planet, chart)` | `List<int>` | Favorable signs (>28 bindus) |
| `getBinduDetailsForSign(ashtakavarga, signIndex)` | `Map<Planet, int>` | Bindus per planet |
| `applyTrikonaShodhana(ashtakavarga)` | `Ashtakavarga` | Apply trine reduction |
| `applyEkadhipatiShodhana(ashtakavarga)` | `Ashtakavarga` | Apply lordship reduction |
| `calculatePinda(ashtakavarga)` | `Map<Planet, PindaResult>` | Rashi + Graha Pinda strength |
| `calculateYogaPinda(ashtakavarga)` | `Map<Planet, YogaPindaResult>` | Auspicious Yoga Pinda |
| `calculateShodhyaPinda(ashtakavarga)` | `ShodhyaPindaResult` | Reduced strength |
| `calculateHousePinda(ashtakavarga, houseNumber)` | `double` | House strength |
| `calculateAllHousesPinda(ashtakavarga)` | `Map<int, double>` | All house strengths |

---

### AspectService

Vedic planetary aspects (Graha Drishti).

```dart
final service = AspectService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateAspects(positions, {config?})` | `List<AspectInfo>` | All aspects (whole-sign by default) |
| `getAspectsForPlanet(planet, positions, {config?})` | `List<AspectInfo>` | Aspects involving planet |
| `getAspectsCastBy(planet, positions, {config?})` | `List<AspectInfo>` | Aspects cast by planet |
| `getAspectsReceivedBy(planet, positions, {config?})` | `List<AspectInfo>` | Aspects received by planet |
| `getPlanetsAspectingSign(houseSignIndex, positions, {useWholeSign?})` | `List<Planet>` | Planets aspecting sign (whole-sign default) |
| `getRashiAspects(chart, {activeOnly?})` | `List<RashiDrishtiInfo>` | Jaimini sign-based aspects (Movable/Fixed/Dual rules) |

**AspectConfig**

| Preset | `useWholeSignAspects` | Description |
|--------|-----------------------|-------------|
| `AspectConfig.vedic` *(default)* | `true` | Sign-to-sign Parashari aspects — planets aspect the entire sign, strength = 1.0 |
| `AspectConfig.western` | `false` | Degree + orb system for Western / KP use |

```dart
// Vedic (whole-sign) — default
final aspects = service.calculateAspects(positions);

// Western/KP (degree-based)
final aspects = service.calculateAspects(
  positions,
  config: AspectConfig.western,
);

// Custom: whole-sign with special aspects disabled
final config = AspectConfig(
  useWholeSignAspects: true,
  includeSpecialAspects: false,
);
```

**Vedic Special Aspects (whole-sign)**

| Planet | Houses Aspected |
|--------|----------------|
| All planets | 7th (opposition) |
| Mars | 4th, 7th, 8th |
| Jupiter | 5th, 7th, 9th |
| Saturn | 3rd, 7th, 10th |

> **Accuracy Fix (v2.3.0)**: Aspects are now calculated sign-to-sign (Parashari whole-sign model) rather than degree+orb. A planet in sign X aspects every planet in the target sign regardless of exact degree separation. Strength is always `1.0`. Use `AspectConfig.western` to retain degree-based orb calculations for KP or Western use.

---

### TransitService

Transit position calculations.

```dart
final service = TransitService(ephemerisService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateTransits({natalChart, transitDateTime, location})` | `Future<Map<Planet, TransitInfo>>` | Transit positions |
| `findTransitEvents({natalChart, config, location})` | `Future<List<TransitEvent>>` | Transit events |
| `calculateTransitAspects(transitPositions, natalChart)` | `List<TransitAspect>` | Calculate transit-to-natal aspects |

> **Dynamic Windowing & Node Traversal (v2.20.7)**:
> - **Transit Events**: `findTransitEvents` dynamically calculates step spans via `exactOrb / relativeSpeed`, preventing fast bodies (like Moon) from skipping window boundaries. `exactOrb` is strictly non-negative.
> - **Retrograde Nodes**: Rahu and Ketu transit step projections correctly advance backward through the zodiac.

---

### SpecialTransitService

Special transit features (Sade Sati, Dhaiya, Panchak).

```dart
final service = SpecialTransitService(ephemerisService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateSpecialTransits({natalChart, checkDate?, location})` | `Future<SpecialTransits>` | All special transits |
| `predictSadeSatiPeriods(natalChart, {yearsBefore?, yearsAfter?})` | `Future<List<SadeSatiPeriod>>` | Past/future Sade Sati |
| `calculateSadeSati({natalMoonLongitude, transitSaturnLongitude, checkDate?, signEntryAccuracy?})` | `Future<SadeSatiStatus>` | Calculate Sade Sati status, phase (Rising/Peak/Setting), and dates |
| `calculateDhaiya({natalMoonLongitude, transitSaturnLongitude, checkDate?, signEntryAccuracy?})` | `Future<DhaiyaStatus>` | Calculate Dhaiya (Small Panoti / Kantaka Shani in 4th or 8th house) |
| `calculatePanchak({transitMoonLongitude, checkDate})` | `PanchakStatus` | Check Panchak transit status (Dhanishta 3rd/4th pada through Revati) |

> **1-Based Classical House Counting (v2.20.7)**:
> House-from-Moon is calculated via `((saturnSign - moonSign) % 12 + 12) % 12 + 1`. This accurately maps:
> - **12th House**: Rising phase (first 2.5 years)
> - **1st House**: Peak phase (Janma Shani, middle 2.5 years)
> - **2nd House**: Setting phase (last 2.5 years)
> - **4th & 8th Houses**: Kantaka Dhaiya and Ashtama Shani

---

### DivisionalChartService

Divisional charts (Varga) calculations.
> **Performance (v2.7.0)**: This service now includes instance-level memoization. Repeated requests for the same divisional chart type from the same natal chart (identified by time, location, and ayanamsa) are served from a `HashMap` cache, providing O(1) performance for subsequent calls.


```dart
final service = DivisionalChartService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateDivisionalChart(rashiChart, type)` | `VedicChart` | Any divisional chart |

**Supported Chart Types**: D1 (Rashi), D2 (Hora), D3 (Drekkana), D4 (Chaturthamsa), D5 (Panchamsa), D6 (Shashthamsa), D7 (Saptamsa), D8 (Ashtamsa), D9 (Navamsa), D10 (Dasamsa), D11 (Rudramsa), D12 (Dwadasamsa), D16 (Shodasamsa), D20 (Vimsamsa), D24 (Chaturvimshamsa), D27 (Saptavimshamsa), D30 (Trimsamsa), D40 (Khavedamsa), D45 (Akshavedamsa), D60 (Shashtiamsa), D150 (Nadi Amsa), D249 (KP micro-divisions)

---

### ShadbalaService

Six-fold planetary strength calculations.

```dart
final service = ShadbalaService(ephemerisService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateShadbala(chart)` | `Future<Map<Planet, ShadbalaResult>>` | Complete Shadbala |
| `getUchchaBalaOnly(planet, longitude)` | `double` | Uchcha Bala (exaltation strength) for a planet |
| `calculateHoraLordsForDay({date, location})` | `Future<List<Planet>>` | 24 Hora lords |
| `checkCombustion({planet, planetLongitude, sunLongitude, planetSpeed?})` | `CombustionInfo` | Detailed combustion status. Refined orbs (v2.2.0) + retrograde logic |
| `calculateVimshopakaBala(planet, chart)` | `double` | Calculates 20-fold strength |

**Shadbala Components**:
1. **Sthana Bala** - Positional strength (Uchcha, Saptavargaja, Ojayugma, Drekkana, Kendra)
2. **Dig Bala** - Directional strength (uses `chart.houses.midheaven` MC/IC for 10th/4th cusps)
3. **Kala Bala** - Temporal strength (Natonnata, Paksha, Tribhaga, VMDH, Ayana)
4. **Chesta Bala** - Motional strength (Vakra retrograde, Vikala stationary)
5. **Naisargika Bala** - Natural strength
6. **Drik Bala** - Aspectual strength (linear interpolation, partial aspects)

> **Accuracy Fix (v2.3.0) — Paksha Bala (Issue 9)**:
> Paksha Bala now correctly peaks for **benefics** (Jupiter, Venus) at Full Moon (elongation = 180°) and for **malefics** (Sun, Mars, Saturn) at New Moon (elongation = 0°), per BPHS. The previous formula was using a simple linear elongation ratio which gave malefics maximum strength at Full Moon — the opposite of classical texts. Moon's own Paksha Bala still peaks at Full Moon irrespective of paksha type.

---

### KPService

Krishnamurti Paddhati (KP) system calculations.

> **v2.5.0 — System Guard-Rail**: `calculateKPData()` and `calculateRulingPlanets()` now
> assert that the supplied chart was created with `CalculationFlags.kp()`. A descriptive
> `StateError` is thrown if a traditional-system chart is passed by mistake. This prevents
> the silent bug of KP Sub-Lord tables being calculated against Lahiri ayanamsa.
> See [New in v2.5.0](#new-in-v250-astrologicalsystem) for the migration guide.

```dart
final service = KPService(ephemerisService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateKPData(natalChart, {useNewAyanamsa?})` | `Future<KPCalculations>` | Complete KP data with cusp-based ABCD significators. **Requires KP flags (v2.5.0).** |
| `getSubLord(longitude)` | `Planet?` | Sub-Lord for longitude |
| `getSubSubLord(longitude)` | `Planet?` | Sub-Sub-Lord |
| `getSubSubSubLord(longitude)` | `Planet?` | Sub-Sub-Sub-Lord |
| `getHouseGroupSignificators(significators)` | `KPHouseGroupSignificators` | House group significators |
| `calculateTransitKPDivisions(transitPositions)` | `Map<Planet, KPDivision>` | Transit KP divisions |
| `compareTransitToNatal({natalKP, transitDivisions})` | `List<KPTransitComparison>` | Sync transit Sub-Lords against natal; sorted by match strength |
| `calculateRulingPlanets(chart, {useNewAyanamsa?})` | `Future<KPRulingPlanets>` | Seven KP Ruling Planets (Day, Asc Sign/Star/Sub, Moon Sign/Star/Sub). **Requires KP flags (v2.5.0).** |
| `generateKPDivisionTable()` | `List<KPDivisionEntry>` | Generates the complete KP 249 Sub-Lord table |

**ABCD Significator Grades**:
- **A**: Houses *occupied* by the planet's Sign Lord  
- **B**: Houses *occupied* by the planet's Star Lord  
- **C**: Houses *owned* by the planet (based on actual chart cusps ΓÇö v2.2.0 fix)  
- **D**: Houses *owned* by the planet's Sign Lord (based on actual chart cusps ΓÇö v2.2.0 fix)  

**Transit Comparison** (`compareTransitToNatal`):
- Checks Star-Lord match, Sub-Lord match, and common house significators
- Returns list sorted by `matchStrength` (0ΓÇô3)
- `isActive` is true when any of the three triggers fire

**Ruling Planets** (`calculateRulingPlanets` / `getKPRulingPlanets`):
- Computes Sign, Star, and Sub lords of the Ascendant and Moon
- Adds the weekday Day Lord
- Deduplicates by priority order; returns `KPRulingPlanets.rulingPlanets`

---

### MuhurtaService

Muhurta (auspicious timing) calculations.

```dart
final service = MuhurtaService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateMuhurta({date, sunrise, sunset, location})` | `Muhurta` | Complete Muhurta |
| `getHoraPeriods({date, sunrise, sunset})` | `List<HoraPeriod>` | Planetary hours (24) |
| `getChoghadiya({date, sunrise, sunset})` | `List<ChoghadiyaPeriod>` | Choghadiya periods (16) |
| `getInauspiciousPeriods({date, sunrise, sunset})` | `InauspiciousPeriods` | Rahukalam/Gulikalam/Yamagandam |
| `findBestMuhurta({muhurta, activity})` | `List<TimePeriod>` | Best times for activity |
| `getHoraLordForHour(dateTime, sunrise)` | `Planet` | Gets Hora lord for a specific daytime hour |
| `calculateDurMuhurtam({date, sunrise, sunset, useSouthIndianMethod?})` | `List<TimePeriod>` | **Deprecated**: use `calculateDurmuhurtam` (1/15th-daytime Muhurta Chintamani) instead |
| `getDishashool({date})` | `DishashoolInfo` | Unfavorable travel direction for a date |
| `getRahuVasa({nakshatra})` | `RahuVasaInfo` | Rahu's residence (Sky/Earth/Underworld) based on Nakshatra |
| `getChandraVasa({moonLongitude})` | `ChandraVasaInfo` | Moon's directional residence (East/South/West/North) based on longitude |
| `calculateVarjyam({nakshatra, nakshatraStart, nakshatraEnd})` | `TimePeriod?` | Varjyam (Thyajya) inauspicious 4-ghati window within a Nakshatra transit |

---

### MuhurtaScoringService

Auspicious Muhurtas Comprehensive Scoring Engine that calculates time suitability scores (0-100%) and scans time ranges.

```dart
final service = MuhurtaScoringService(muhurtaService);
// Or via Jyotish facade:
// final score = await jyotish.muhurtaScoring.calculateScore(...);
// final score = await jyotish.calculateMuhurtaScore(...);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateScore({required dateTime, required location, birthChart?, category?, requiredActivity?})` | `Future<MuhurtaScore>` | 0-100% composite suitability score combining Tithi, Nakshatra, Vara, Yoga, Karana, and optional Tarabalam/Chandrabalam |
| `scanSuitabilityWindows({required startDate, required endDate, required location, birthChart?, interval, category?})` | `Future<List<MuhurtaSuitabilityWindow>>` | Scans time range for optimal timing windows, sorted descending by score |

---

### VedicTime & VedicClock

Converts standard Gregorian time to traditional Vedic time units since local Sunrise, and provides interactive Flutter widgets.

#### VedicTime Model

Represents the Vedic time elapsed since Sunrise.

```dart
final vedicTime = await VedicTime.calculate(
  time: DateTime.now(),
  location: location,
  getSunriseSunset: jyotish.getSunriseSunset,
);
```

| Property | Type | Description |
|----------|------|-------------|
| `ghati` | `int` | Ghatis elapsed since Sunrise (0 to 59) |
| `vighati` | `int` | Vighatis elapsed within the current Ghati (0 to 59) |
| `lipta` | `int` | Liptas elapsed within the current Vighati (0 to 59) |
| `prana` | `int` | Pranas (breaths) elapsed within the current Vighati (0 to 5) |
| `currentSunrise` | `DateTime` | Sunrise starting the current Vedic day |
| `nextSunrise` | `DateTime` | Sunrise ending the current Vedic day |
| `totalGhatis` | `double` | Raw elapsed Ghatis as a double (0.0 to 60.0) |
| `format({includeLipta, includePr})` | `String` | Formats time as a String (e.g. `32 : 15 : 04`) |

#### Vedic Clock Widgets

Reusable Flutter widgets to display live Vedic Time.

- **`VedicDigitalClock`**: Digital clock displaying `Ghatis : Vighatis : Liptas` with optional local time and sunrise display.
- **`VedicAnalogClock`**: CustomPainter-based circular clock face divided into 60 Ghatis with smooth hands.

---

### MasaService

Lunar month (Masa) and calendar calculations.

```dart
final service = MasaService(ephemerisService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateMasa({dateTime, location, type?})` | `Future<MasaInfo>` | Lunar month info |
| `getSamvatsara({dateTime, location})` | `Future<String>` | 60-year cycle name |
| `getNakshatraWithAbhijit({dateTime, location})` | `Future<NakshatraInfo>` | With 28th nakshatra |
| `calculateNakshatraFromLongitude(longitude)` | `NakshatraInfo` | Nakshatra from longitude |
| `getMasaListForYear({year, location, type?})` | `Future<List<MasaInfo>>` | All months in year |
| `getRitu(masaInfo)` | `Ritu` | Hindu season |
| `getRituDetails({dateTime, location})` | `Future<RituDetails>` | Season details |
| `getNakshatraWithAbhijit(dateTime, location)` | `Future<NakshatraInfo>` | Gets nakshatra including 28th Abhijit |
| `calculateNakshatraFromLongitude(longitude)` | `NakshatraInfo` | Core nakshatra calculation from longitude |

---

### SudarshanChakraService

Service for calculating Sudarshan Chakra strength from Lagna, Moon, and Sun perspectives.

```dart
final service = SudarshanChakraService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateSudarshanChakra(chart)` | `SudarshanChakraResult` | Calculate triple-perspective strength |

---

### StrengthAnalysisService

Advanced planetary strength and house analysis.

```dart
final service = StrengthAnalysisService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `getIshtaphala({planet, chart, shadbalaStrength})` | `double` | Ishtaphala (auspicious fruit) |
| `getKashtaphala({planet, chart, shadbalaStrength})` | `double` | Kashtaphala (inauspicious fruit) |
| `getBhavaBala({chart, shadbalaResults})` | `Map<int, double>` | Strength for all 12 houses |
| `getVimshopakBala({chart, planet})` | `VimshopakBala` | 20-fold strength for planet |
| `getAllPlanetsVimshopakBala(chart)` | `Map<Planet, VimshopakBala>` | Vimshopak Bala for all planets |

---

### HoraService

Planetary hour (Hora) calculations. Each day is divided into 24 Horas (12 daytime, 12 nighttime), each ruled by a planet in Chaldean order.

```dart
final service = HoraService(ephemerisService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `getCurrentHora({dateTime, location})` | `Future<HoraPeriod>` | Current planetary hour |
| `getHorasForDay({date, location})` | `Future<List<HoraPeriod>>` | All 24 horas for a day |
| `chaldeanOrder` | `static const List<Planet>` | Chaldean planetary order list |

**Chaldean Order**: Saturn -> Jupiter -> Mars -> Sun -> Venus -> Mercury -> Moon

---

### ChoghadiyaService

Choghadiya periods - 8 auspicious/inauspicious periods during day and night.

```dart
final service = ChoghadiyaService(ephemerisService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `getCurrentChoghadiya({dateTime, location})` | `Future<Choghadiya>` | Current Choghadiya period |

**Choghadiya Types**: Amrit (Nectar), Shubh (Auspicious), Labh (Gain), Char (Moving), Udveg (Anxiety), Kaal (Death), Rog (Disease)

---

### GowriPanchangamService

Traditional South Indian electional system dividing day and night into 8 parts each.

```dart
final service = GowriPanchangamService(ephemerisService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `getCurrentGowriPanchangam({dateTime, location})` | `Future<GowriPanchangamInfo>` | Current Gowri period |

**Gowri Types**: Uthi, Amrit, Rogam, Labhamu, Dhana, Soolai, Visham, Nirkku

---

### BhavaBalaService

House strength (Bhava Bala) calculations.

```dart
final service = BhavaBalaService(shadbalaService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateBhavaBala(chart)` | `Future<Map<int, BhavaBalaResult>>` | Strength for all 12 houses |
| `getBhavaStrengthCategory(strength)` | `BhavaStrengthCategory` | Category ranking for house strength |
| `getHouseLord(chart, houseNumber)` | `Planet` | Ruling planet of a house |
| `calculateBhavaDigBala(houseNumber, ascendant)` | `double` | Directional strength of a house |

---

### BhavaChalitService

Computes the Bhava Chalit (Cuspal) chart using mid-cusp boundaries to redistribute planets into their true bhava positions.

```dart
final service = const BhavaChalitService();
// Or via Jyotish facade:
// final chalit = jyotish.chalit.calculateBhavaChalit(rashiChart);
// final chalit = jyotish.getBhavaChalit(rashiChart);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateBhavaChalit(VedicChart chart)` | `BhavaChalit` | Computes mid-cusp boundaries for all 12 bhavas and determines planet house shifts |

---

### GrahaAvasthaService

Calculates planetary states including Baladi Avastha (age/infancy states) and Jagratadi Avastha (states of consciousness).

```dart
final service = const GrahaAvasthaService();
// Or via Jyotish facade:
// final avastha = jyotish.avastha.calculateAvastha(planetInfo);
// final avasthas = jyotish.getAllGrahaAvasthas(chart);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateAllAvasthas(VedicChart chart)` | `Map<Planet, GrahaAvastha>` | Calculates Baladi, Jagratadi, and Deeptadi avasthas for all non-node planets |
| `calculateAvastha(VedicPlanetInfo planetInfo)` | `GrahaAvastha` | Calculates composite avastha and effective strength factor (0.25 - 1.0) |

---

### GrahaYuddhaService

Detects planetary war (*Graha Yuddha*) occurring between true planets (Mars, Mercury, Jupiter, Venus, Saturn) within 1° longitude.

```dart
final service = const GrahaYuddhaService();
// Or via Jyotish facade:
// final war = jyotish.yuddha.checkChartForWar(chart);
// final war = jyotish.checkGrahaYuddha(chart);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `evaluateWar(PlanetPosition p1, PlanetPosition p2, {double? diameter1, double? diameter2})` | `GrahaYuddhaResult?` | Evaluates planetary war between two planets based on northern latitude/declination and apparent diameter |
| `checkChartForWar(VedicChart chart)` | `List<GrahaYuddhaResult>` | Scans complete birth chart for any pairs of conflicting planets |

---

### SpecialLagnasService

Calculates special mathematical and time-proportionate ascendants (Bhava, Hora, Ghati, Varnada, Sree, Pranapada, and Indu Lagnas).

```dart
final service = const SpecialLagnasService();
// Or via Jyotish facade:
// final lagnas = jyotish.specialLagnas.calculateSpecialLagnas(chart, sunrise, sunLongitudeAtSunrise: sunLong);
// final lagnas = jyotish.calculateSpecialLagnas(chart, sunrise);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateSpecialLagnas(VedicChart chart, DateTime sunrise, {double? sunLongitudeAtSunrise})` | `SpecialLagnas` | Calculates all special lagnas anchored at sunrise. Sun position is rewound to sunrise using `longitudeSpeed` unless pinned via `sunLongitudeAtSunrise`. |

---

### JaiminiService

Jaimini astrology calculations including Atmakaraka, Karakamsa, and Rashi Drishti.

```dart
final service = JaiminiService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `getAtmakaraka(chart)` | `Planet` | Planet with highest degree (7 or 8 karaka) |
| `getKarakamsa({rashiChart, navamsaChart})` | `KarakamsaInfo` | Soul planet in Navamsa |
| `calculateRashiDrishti(chart)` | `List<RashiDrishtiInfo>` | Sign-based aspects |
| `calculateActiveRashiDrishti(chart)` | `List<RashiDrishtiInfo>` | Aspects from occupied signs |
| `getRashiDrishti(chart, [sign])` | `List<RashiDrishtiInfo>` | Legacy method, overloaded for single-sign and full-chart queries |
| `getRashiDrishtiList(chart)` | `List<RashiDrishtiInfo>` | Alias for `calculateRashiDrishti` |
| `getActiveRashiDrishti(chart)` | `List<RashiDrishtiInfo>` | Alias for `calculateActiveRashiDrishti` |

---

### ArudhaPadaService

Arudha Lagna and Upapada calculations.

```dart
final service = ArudhaPadaService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateArudhaPadas(chart)` | `ArudhaPadaResult` | Arudha Padas for all houses |
| `calculateArudhaLagna(chart)` | `ArudhaPadaInfo` | Arudha Lagna (AL) |
| `calculateUpapada(chart)` | `ArudhaPadaInfo` | Upapada Lagna (UL) |
| `getArudhaPadas(chart)` | `ArudhaPadaResult` | Alias for `calculateArudhaPadas` |
| `getArudhaLagna(chart)` | `ArudhaPadaInfo` | Alias for `calculateArudhaLagna` |
| `getUpapada(chart)` | `ArudhaPadaInfo` | Alias for `calculateUpapada` |

---

### ArgalaService

Argalas (planetary strengths/interruptions) for houses.

```dart
final service = ArgalaService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateAllArargalas(chart)` | `Map<int, List<ArgalaInfo>>` | Argalas for all houses |
| `calculateArgalaForHouse(chart, house)` | `List<ArgalaInfo>` | Argalas for specific house |
| `getAllArgalas(chart)` | `Map<int, List<ArgalaInfo>>` | Alias for `calculateAllArgalas` |
| `getArgalaForHouse(chart, house)` | `List<ArgalaInfo>` | Alias for `calculateArgalaForHouse` |
| `calculateArgalaForPlanet(chart, planet)` | `List<ArgalaInfo>` | Calculates which houses a specific planet causes Argala on |

---

### PrashnaService

Horary astrology (Prashna) calculations.

```dart
final service = PrashnaService(ephemerisService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculatePrashnaArudha(seed)` | `Rashi` | Arudha based on seed (1-249) |
| `calculateSphutas(chart)` | `Future<PrashnaSphutas>` | Trisphuta, Chatursphuta |
| `calculateGulikaSphuta(chart)` | `Future<double>` | Gulika longitude |

---

### GocharaVedhaService

Transit obstruction (Vedha) analysis.

```dart
final service = GocharaVedhaService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateVedha({transitPlanet, houseFromMoon, moonNakshatra, otherTransits})` | `VedhaResult` | Check Vedha for single transit |
| `calculateMultipleVedha({transits, moonNakshatra})` | `List<VedhaResult>` | Check Vedha for multiple transits |
| `findFavorablePeriodsWithoutVedha(transitSnapshots)` | `List<TimePeriod>` | Find periods free from obstruction |
| `getVedhaRemedies(vedhaResult)` | `List<String>` | Remedies for obstruction |

---

### HouseStrengthService

Enhanced house strength calculations with Vimsopaka Bala integration.

```dart
final service = HouseStrengthService(shadbalaService);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateEnhancedBhavaBala(chart)` | `Future<Map<int, EnhancedBhavaBalaResult>>` | Enhanced house strength |
| `calculateVimsopakaBala(chart)` | `Map<Planet, VimsopakaBalaResult>` | Divisional chart strength |
| `getHouseStrengthSummary(results)` | `HouseStrengthSummary` | Summary of all houses |

**Vimsopaka Categories**: Atipoorna (18-20), Poorna (16-18), Atimadhya (14-16), Madhya (12-14), Adhama (10-12), Durga (8-10), Sangat Durga (5-8)

---

### StrengthReportService

Aggregates all planetary strength metrics (Shadbala, Vimshopaka, Dig Bala, Avasthas, Ishtaphala, Kashtaphala) into a unified report.

```dart
final service = StrengthReportService(
  shadbalaService: shadbalaService,
  houseStrengthService: houseStrengthService,
  grahaAvasthaService: grahaAvasthaService,
  strengthAnalysisService: strengthAnalysisService,
);
// Or via Jyotish facade:
// final report = await jyotish.strengthReport.generateChartReport(chart);
// final report = await jyotish.getStrengthReport(chart);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `generateChartReport(VedicChart chart)` | `Future<ChartStrengthReport>` | Full composite report ranking all 7 classical planets by strength and minimum threshold compliance |
| `getPlanetReport(Planet planet, VedicChart chart)` | `Future<PlanetStrengthReport>` | Detailed strength breakdown for a single classical planet |

---

### NadiService

Nadi astrology identification system (150 Nadi Amshas based on Chandra Kala Nadi / Deva Keralam).

```dart
final service = const NadiService();
// Or via Jyotish facade:
// final info = jyotish.nadi.getNadiInfo(42);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateNadiChart(chart)` | `NadiChart` | Complete Nadi positions for all planets and ascendant |
| `getNadiFromLongitude(longitude)` | `NadiInfo` | Nadi for a specific ecliptic longitude |
| `getNadiInterpretation(nadiNumber)` | `String` | Classical Nadi prediction and trait text |
| `identifyNadiSeed(nakshatra, pada)` | `NadiSeedResult` | Primary Nadi seed |
| `getNadiInfo(int absoluteNadiNumber)` | `NadiInfo` | Comprehensive Nadi info by absolute number (1-150) |
| `getNadiType(int absoluteNadiNumber)` | `NadiType` | Nadi lineage classification |
| `getNadiRulingPlanet(int absoluteNadiNumber)` | `Planet` | Ruling planet of the Nadi Amsha |
| `getNadiElement(int absoluteNadiNumber)` | `String` | Classical element (Fire, Earth, Air, Water) |
| `getNadiCharacteristics(int absoluteNadiNumber)` | `List<String>` | Personality and life path characteristics |

**Nadi Types**: Agasthiya, Bhrigu, Saptarshi, Nandi, Bharga, Chandra

---

### PlanetaryRelationshipService

Calculates the 5-fold planetary relationship (Panchadha Maitri) combining Naisargika (natural) and Tatkalika (temporal) friendship rules.

```dart
final service = PlanetaryRelationshipService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `getAllRelationships(chart)` | `Map<Planet, Map<Planet, PlanetaryRelationship>>` | Full 7×7 relationship matrix for all traditional planets |
| `getRelationship(planet, otherPlanet, chart)` | `PlanetaryRelationship` | Pancha-fold relationship between two specific planets |
| `describeRelationship(planet, otherPlanet, chart)` | `String` | Human-readable summary e.g. "Sun → Saturn: Great Enemy (Natural: Enemy, Temporal: Enemy)" |

---

### ProgenyService

Child prediction and progeny analysis.

```dart
final service = ProgenyService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `analyzeProgeny(chart)` | `ProgenyResult` | Complete progeny analysis |
| `analyzeFifthHouse(chart)` | `FifthHouseStrength` | 5th house strength |
| `analyzeJupiterCondition(chart)` | `JupiterCondition` | Jupiter as child karaka |
| `analyzeD7Chart(chart)` | `D7Analysis` | Saptamsa analysis |
| `detectChildYogas(chart)` | `List<ChildYoga>` | Favorable combinations |
| `analyzeD7Chart(chart)` | `D7Analysis` | Analyzes the D7 (Saptamsa) chart for progeny |
| `analyzeKalatrakaraka(chart)` | `KalatrakarakaInfo` | Analyzes Kalatrakaraka (spouse/child karaka) |

---

### CareerAnalysisService

Analyzes Dashamsha (D10) divisional chart to identify career indications, professional strengths, and dominant karmic spheres.

```dart
final service = const CareerAnalysisService();
// Or via Jyotish facade:
// final career = jyotish.career.analyzeCareer(d10Chart);
// final career = jyotish.getD10CareerAnalysis(natalChart: chart);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `analyzeCareer(VedicChart d10Chart)` | `D10CareerAnalysis` | Analyzes 10th house lord, exalted/moolatrikona placements in D10, and provides career domain suggestions |

---

### EventTimingService

Combines Vimshottari Dasha periods and Planetary Transits to locate optimal timing windows for life events (career, marriage, finance, health).

```dart
final service = EventTimingService(
  dashaService: dashaService,
  gocharaVedhaService: gocharaVedhaService,
  ephemerisService: ephemerisService,
);
// Or via Jyotish facade:
// final windows = await jyotish.timing.findEventTimingWindows(request);
// final windows = await jyotish.findEventTimingWindows(request);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `findEventTimingWindows(EventTimingRequest request)` | `Future<List<EventTimingWindow>>` | Searches a date interval for favorable combinations of active Dasha lords and unobstructed transits |

---

### SarvatobhadraService

Analyzes transit aspects (*Vedhas*) on the classical 81-square Sarvatobhadra Chakra lattice.

```dart
final service = const SarvatobhadraService();
// Or via Jyotish facade:
// final analysis = await jyotish.sarvatobhadra.analyze(natalChart: chart, transitPositions: transits);
// final analysis = await jyotish.analyzeSarvatobhadra(...);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `analyze({required VedicChart natalChart, required Map<Planet, TransitInfo> transitPositions})` | `Future<SarvatobhadraAnalysis>` | Complete Sarvatobhadra grid evaluation detecting front, right, and left vedhas on natal Moon, Ascendant, and Sun |
| `getVedhaNakshatras(int nakshatra)` | `List<int>` | Returns the aspected nakshatras on the 81-square grid |
| `getNakshatra(double longitude)` | `int` | Converts ecliptic longitude to nakshatra index (0-26) |

---

### TajakaService

Annual solar return chart (*Varshapal*) enhancements including Muntha, Sahams (Arabic Parts), Panchavargiya Bala, and Tajaka yogas.

```dart
final service = const TajakaService();
// Or via Jyotish facade:
// final sahams = jyotish.tajaka.calculateSahams(annualChart);
// final yogas = jyotish.tajaka.detectYogas(annualChart, Planet.sun, Planet.jupiter);
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateMuntha({required int age, required int birthAscendantSign})` | `int` | Progressed Muntha sign index (0-11) for the annual year |
| `calculateSahams(VedicChart annualChart)` | `List<Saham>` | Calculates classical Arabic Parts (Punya, Vidya, Yashas, Mitra, etc.) |
| `calculatePanchavargiyaBala(VedicChart annualChart)` | `Map<Planet, PanchavargiyaBala>` | Five-fold strength for all planets in the annual chart |
| `detectYogas(VedicChart annualChart, Planet planet1, Planet planet2)` | `List<TajakaYoga>` | Detects annual Tajaka yogas (Ithasala, Ishrafa, Nakta, Yamaya, etc.) |
| `enhanceAnnualChart({required VedicChart natalChart, required VedicChart annualChart, required int age})` | `TajakaEnhancement` | Combined annual analysis bundling Muntha, Sahams, and active yogas |

---

### YogaService

A comprehensive yoga detection module to identify natal, Raja, and Nabhasa yogas at par with PyJHora.

```dart
final service = const YogaService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `detectNatalYogas(chart)` | `List<NatalYoga>` | Detects 280+ classical solar, lunar, Nabhasa, and Raja yogas |

> **Classical Parity & Accuracy (v2.20.7)**:
> - **Vajra & Yava Yogas**: Evaluated using authentic classical presence rules per BPHS / PyJHora (benefics in 1st/7th and malefics in 4th/10th for Vajra; vice versa for Yava).
> - **Vipareetha Raja Yoga**: Strictly enforces cross-placement (lords of 6th, 8th, or 12th must occupy alternate dusthanas rather than self-placement).

#### Example Usage
```dart
final jyotish = Jyotish();
final chart = await jyotish.calculateChart(...);

// Detect yogas using the core delegator
final yogas = jyotish.detectNatalYogas(chart);

for (final yoga in yogas.where((y) => y.isPresent)) {
  print('Yoga: ${yoga.name}');
  print('Criteria: ${yoga.description}');
  print('Effects: ${yoga.benefits}');
  print('Explanation: ${yoga.explanation}');
}
```
### DoshaService

Analyzes natal planetary afflictions (Doshas) on individual birth charts (parity with PyJHora).

```dart
final service = DoshaService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateFullDoshaReport(chart)` | `FullDoshaReport` | Computes all 8 natal doshas at once |
| `checkKalaSarpaDosha(chart)` | `KalaSarpaDoshaResult` | Evaluates Kala Sarpa axis and sub-type |
| `checkManglikDoshaWithRamanExceptions(chart)` | `ManglikDoshaResult` | Evaluates Mars placement applying 17 Raman exceptions |
| `checkPitruDosha(chart)` | `PitruDoshaResult` | Identifies ancestral afflictions (Sun/Moon/Nodes) |
| `checkGuruChandalaDosha(chart)` | `GuruChandalaDoshaResult` | Conjunction of Jupiter-Rahu/Ketu with mitigation checks |
| `checkGandaMoolaDosha(chart)` | `GandaMoolaDoshaResult` | Identifies Mercury/Ketu sandhi Nakshatra births |
| `checkKalathraDosha(chart)` | `KalathraDoshaResult` | Checks malefic placements in spouse/partner houses |
| `checkGhataDosha(chart)` | `ConjunctionDoshaResult` | Evaluates Mars-Saturn conjunction |
| `checkShrapitDosha(chart)` | `ConjunctionDoshaResult` | Evaluates Saturn-Rahu conjunction |

#### Example Usage
```dart
final jyotish = Jyotish();
final chart = await jyotish.calculateChart(...);

// Get the full report
final report = jyotish.checkNatalDoshas(chart);

if (report.kalaSarpa.hasDosha) {
  print('Kala Sarpa type: ${report.kalaSarpa.type}');
  print('Description: ${report.kalaSarpa.description}');
}

if (report.guruChandala.hasDosha) {
  print('Guru Chandala is active? ${!report.guruChandala.jupiterIsStronger}');
}
```

---

### CompatibilityService

Marriage compatibility (Kundli Milan) calculations.

```dart
final service = CompatibilityService();
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateCompatibility(boyChart, girlChart)` | `CompatibilityResult` | Full compatibility analysis |
| `calculateGunaMilan(boyChart, girlChart)` | `GunaScores` | Ashtakoota scores |
| `checkManglikDosha(chart)` | `ManglikDoshaResult` | Mars placement analysis |
| `checkNadiDosha(boyChart, girlChart)` | `NadiDoshaResult` | Nadi compatibility |
| `checkBhakootDosha(boyChart, girlChart)` | `BhakootDoshaResult` | Moon sign compatibility |
| `calculateDashaCompatibility(boyChart, girlChart)` | `DashaCompatibility` | Dasha period matching |
| `calculateVarna(boyNak, girlNak)` | `int` | Varna Koota scoring (max 1 pt) |
| `calculateTara(boyNak, girlNak, boyIdx, girlIdx)` | `double` | Tara Koota scoring (max 3 pts) |
| `calculateGrahaMaitri(boyChart, girlChart)` | `double` | Graha Maitri scoring (max 5 pts) |
| `calculateGana(boyNak, girlNak)` | `int` | Gana Koota scoring (max 6 pts) |
| `calculateBhakoot(boyChart, girlChart)` | `int` | Bhakoot Koota scoring (max 7 pts) |
| `calculateNadi(boyChart, girlChart)` | `int` | Nadi Koota scoring (max 8 pts) |

**Ashtakoota (36 Guna) Points**:
- Varna (1), Vashya (2), Tara (3), Yoni (4)
- GrahaMaitri (5), Gana (6), Bhakoot (7), Nadi (8)


---

### PanchangStrengthService

Calculates Chandrabalam and Tarabalam — auspiciousness metrics derived from the Moon's position.

```dart
final service = PanchangStrengthService();
// Or use via Jyotish facade (preferred):
// jyotish.calculateChandrabalam(...)
// jyotish.calculateTarabalam(...)
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateChandrabalam({currentMoonNakshatra})` | `ChandrabalamInfo` | Moon strength for all 12 Rashis. Strong at houses 1, 3, 6, 7, 10, 11 from Moon's Rashi. |
| `calculateTarabalam({birthNakshatraIndex, currentNakshatra})` | `TarabalamInfo` | Star strength (9 Tara types) relative to birth Nakshatra |

**ChandrabalamInfo properties:**

| Property | Type | Description |
|---|---|---|
| `moonRashiIndex` | `int` | Moon's current Rashi index (0-11) |
| `entries` | `List<ChandrabalamEntry>` | Strength entry for each of the 12 Rashis |

**ChandrabalamEntry properties:**

| Property | Type | Description |
|---|---|---|
| `rashiIndex` | `int` | Rashi being evaluated (0-11) |
| `level` | `ChandrabalamLevel` | `strong`, `moderate`, or `weak` |
| `position` | `int` | House count from Moon's Rashi (1-12) |

**TarabalamInfo properties:**

| Property | Type | Description |
|---|---|---|
| `currentNakshatraIndex` | `int` | Current Nakshatra index (0-26) |
| `birthNakshatraIndex` | `int` | Birth Nakshatra index (0-26) |
| `taraType` | `TaraType` | One of 9 Tara types |
| `isAuspicious` | `bool` | Whether this Tarabalam is auspicious |

**TaraType values:** `janma`, `sampat`, `vipat`, `kshema`, `pratyak`, `sadhana`, `naidhana`, `mitra`, `paramMitra`

---

### UdayaLagnaService

Calculates the 12 daily rising-sign (Udaya Lagna) periods from sunrise to next sunrise.

```dart
final service = UdayaLagnaService(ephemerisService);
// Or use via Jyotish facade (preferred):
// jyotish.calculateUdayaLagnas(...)
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateUdayaLagnas({date, location, sunrise})` | `Future<List<UdayaLagnaPeriod>>` | 12 Lagna periods for a full day |

**UdayaLagnaPeriod properties:**

| Property | Type | Description |
|---|---|---|
| `rashiIndex` | `int` | Zodiac sign index (0 = Aries, 11 = Pisces) |
| `rashiName` | `String` | Sanskrit name of the Rashi |
| `startTime` | `DateTime` | Period start time |
| `endTime` | `DateTime` | Period end time |

> **Note:** Requires an `EphemerisService` to instantiate directly. Use the `Jyotish` facade for simpler access.

---

### RitualService

Calculates ceremonial ritual indicators for a day based on Panchanga data.

```dart
final service = RitualService();
// Or use via Jyotish facade (preferred):
// jyotish.calculateRitualElements(panchanga: panchanga)
```

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateRitualElements({panchanga})` | `RitualElements` | All four ritual elements for the day |

**RitualElements properties:**

| Property | Type | Description |
|---|---|---|
| `homahuti` | `HomahutiLevel` | Fire-offering suitability (`siddha`, `auspicious`, `inauspicious`) |
| `agnivasa` | `String` | Fire's residence — Earth (auspicious), Sky, or Underworld |
| `shivavasa` | `String` | Shiva's abode for the day (7-cycle, e.g. 'Mount Kailash') |
| `kumbhaChakra` | `KumbhaChakraLevel` | Kumbha Chakra level (`excellent`, `good`, `neutral`, `bad`) |

---

### AstrologyTimeService

High-precision historical timezone conversion using the IANA/Olson database. All methods are **static** — no instantiation required.

```dart
// Automatically initialized by Jyotish.initialize().

// Via Jyotish static proxies (preferred for discoverability):
final utc = Jyotish.localToUtc(localDt, 'Asia/Kolkata');
final offset = Jyotish.getTimezoneOffset(date, 'America/New_York');
final zones = Jyotish.availableTimezones;

// Or directly on the service:
final utc = AstrologyTimeService.localToUtc(localDt, 'Asia/Kolkata');
final offset = AstrologyTimeService.getOffset(date, 'America/New_York');
```

| Method | Signature | Returns | Description |
|--------|-----------|---------|-------------|
| `initialize()` | `static void initialize()` | `void` | Initialize IANA timezone database. Called automatically by `Jyotish.initialize()`. |
| `localToUtc` | `static DateTime localToUtc(DateTime localDt, String zoneId)` | `DateTime` | Convert local time to UTC. Falls back to `toUtc()` if zone is unknown. |
| `getOffset` | `static Duration getOffset(DateTime date, String zoneId)` | `Duration` | UTC offset for a specific date and zone (DST-aware). Returns `Duration.zero` if zone is unknown. |
| `availableTimezones` | `static List<String> get availableTimezones` | `List<String>` | All IANA timezone identifiers from the bundled database. |

> **Important:** The `getOffset` parameter order is `(DateTime date, String zoneId)` — `DateTime` first, then the zone ID string. The Jyotish proxy method is named `getTimezoneOffset` to distinguish it from other offset APIs.

---

## Models

### VedicChart

Complete Vedic astrology chart data.

| Property | Type | Description |
|----------|------|-------------|
| `dateTime` | `DateTime` | Chart date/time |
| `location` | `GeographicLocation` | Chart location |
| `ayanamsa` | `double` | Ayanamsa value used |
| `ascendant` | `double` | Ascendant longitude |
| `ascendantSign` | `String` | Ascendant zodiac sign |
| `planets` | `Map<Planet, VedicPlanetInfo>` | All planetary data |
| `houses` | `HouseSystem` | House cusps |
| `rahu` | `VedicPlanetInfo` | Rahu position |
| `ketu` | `KetuPosition` | Ketu position |
| `calculationFlags` | `CalculationFlags?` | Stored flags (nullable, legacy) |
| `flags` | `CalculationFlags` | **NEW v2.5.0** — Non-nullable; defaults to `traditionalist()` for old charts |

| Method | Returns | Description |
|--------|---------|-------------|
| `getPlanet(planet)` | `VedicPlanetInfo?` | Get planet info |
| `getPlanetsInHouse(houseNumber)` | `List<VedicPlanetInfo>` | Planets in house |
| `toSVG({style, width, height, darkTheme})` | `String` | Exports chart as SVG vector string (South/North Indian styles) |
| `toJson()` | `Map<String, dynamic>` | Converts chart to JSON map |
| `VedicChart.fromJson(json)` | `VedicChart` | Creates chart instance from JSON map |
| `copyWith(...)` | `VedicChart` | Creates modified copy of chart |

---

### PlanetPosition

Calculated position of a celestial body.

| Property | Type | Description |
|----------|------|-------------|
| `planet` | `Planet` | The planet |
| `longitude` | `double` | Ecliptic longitude (0-360°) |
| `latitude` | `double` | Ecliptic latitude |
| `distance` | `double` | Distance from Earth (AU) |
| `longitudeSpeed` | `double` | Speed (degrees/day) |
| `zodiacSign` | `String` | Zodiac sign name |
| `signIndex` | `int` | Sign index (0-11) |
| `positionInSign` | `double` | Degrees in sign (0-30) |
| `nakshatra` | `String` | Nakshatra name |
| `nakshatraIndex` | `int` | Nakshatra index (0-26) |
| `nakshatraPada` | `int` | Pada (1-4) |
| `isRetrograde` | `bool` | Retrograde motion |
| `isCombust` | `bool` | Combustion status |
| `formattedPosition` | `String` | Human-readable position |

| Method | Returns | Description |
|--------|---------|-------------|
| `toJson()` | `Map<String, dynamic>` | Converts position to JSON map |
| `PlanetPosition.fromJson(json)` | `PlanetPosition` | Creates position instance from JSON map |
| `copyWith(...)` | `PlanetPosition` | Creates modified copy of position |

---

### VedicPlanetInfo

Extended Vedic planetary information.

| Property | Type | Description |
|----------|------|-------------|
| `planet` | `Planet` | The planet |
| `position` | `PlanetPosition` | Calculated position |
| `house` | `int` | House number (1-12) |
| `zodiacSign` | `String` | Zodiac sign name |
| `nakshatra` | `String` | Nakshatra name |
| `pada` | `int` | Nakshatra pada (1-4) |
| `dignity` | `PlanetaryDignity` | Dignity status |
| `isRetrograde` | `bool` | Retrograde status |
| `isCombust` | `bool` | Combustion status |

| Method | Returns | Description |
|--------|---------|-------------|
| `toJson()` | `Map<String, dynamic>` | Converts info to JSON map |
| `VedicPlanetInfo.fromJson(json)` | `VedicPlanetInfo` | Creates info instance from JSON map |
| `copyWith(...)` | `VedicPlanetInfo` | Creates modified copy of info |

---

### Panchanga

Complete Panchanga (five limbs) data.

| Property | Type | Description |
|----------|------|-------------|
| `dateTime` | `DateTime` | Calculation time |
| `tithi` | `TithiInfo` | Lunar day |
| `nakshatra` | `NakshatraInfo` | Moon's nakshatra |
| `yoga` | `YogaInfo` | Sun-Moon combination |
| `karana` | `KaranaInfo` | Half-Tithi |
| `vara` | `VaraInfo` | Weekday/lord |
| `sunrise` | `DateTime` | Sunrise time |
| `sunset` | `DateTime` | Sunset time |

---

### MasaInfo

Lunar month calculation result.

| Property | Type | Description |
|----------|------|-------------|
| `month` | `LunarMonth` | The lunar month enum |
| `monthNumber` | `int` | Month number (1-12) |
| `type` | `MasaType` | Amanta or Purnimanta system |
| `adhikaType` | `AdhikaMasaType` | None, Adhika, or Nija |
| `sunLongitude` | `double` | Sun's longitude |
| `tithiInfo` | `TithiInfo` | Current Tithi details |
| `displayName` | `String` | Formatted display name (with Adhika prefix) |

---

### SamvatInfo

Information about Hindu calendar eras and 60-year Jovian cycles.

| Property | Type | Description |
|----------|------|-------------|
| `vikramSamvat` | `int` | Vikram Samvat year (epoch 57 BCE) |
| `shakaSamvat` | `int` | Shaka Samvat year (epoch 78 CE) |
| `gujaratiSamvat` | `int` | Gujarati Samvat year (starts Kartika) |
| `samvatsaraName` | `String` | Name of 60-year Jovian cycle year |
| `samvatsaraNumber` | `int` | Index in 60-year cycle (0-59) |

---

### Ayana

Solar half-year enum (`uttarayana` or `dakshinayana`).

| Value | Sanskrit | Description |
|---|---|---|
| `uttarayana` | Uttarayana | Northern course of the Sun (Makara Sankranti to Karka Sankranti) |
| `dakshinayana` | Dakshinayana | Southern course of the Sun (Karka Sankranti to Makara Sankranti) |

---

### PravishteInfo

Solar date information (Gata / Pravishte).

| Property | Type | Description |
|----------|------|-------------|
| `day` | `int` | Solar day number within the solar month (1-31) |
| `monthName` | `String` | Solar month name based on Sun's Rashi (e.g. Mesha, Vrishabha) |

---

### DashaResult

Dasha calculation result.

| Property | Type | Description |
|----------|------|-------------|
| `system` | `DashaSystem` | Dasha system used |
| `birthDateTime` | `DateTime` | Birth date/time |
| `moonLongitude` | `double` | Moon longitude at birth |
| `startingNakshatra` | `String` | Birth nakshatra |
| `startingLord` | `Planet` | Starting dasha lord |
| `balanceAtBirth` | `double` | Balance of first dasha (days) |
| `mahadashas` | `List<MahadashaPeriod>` | All mahadasha periods |

| Method | Returns | Description |
|--------|---------|-------------|
| `getActivePeriodsAt(date)` | `List<DashaPeriod>` | Active periods at date |

---

### Varshapal

Annual chart data with periods.

| Property | Type | Description |
|----------|------|-------------|
| `chart` | `VedicChart` | The annual chart |
| `birthDateTime` | `DateTime` | Original birth date/time |
| `varshaDateTime` | `DateTime` | Annual chart date (birthday) |
| `varshaLord` | `Planet` | Ruling planet of the year |
| `varshaNumber` | `int` | Year number in 60-year cycle (1-60) |
| `samvatsaraName` | `String` | Traditional Samvatsara name |
| `allVarshaPeriods` | `List<VarshapalPeriod>` | All year periods |
| `allMaasaPeriods` | `List<VarshapalPeriod>` | All month periods |
| `allDinaPeriods` | `List<VarshapalPeriod>` | All day periods |
| `allHoraPeriods` | `List<VarshapalPeriod>` | All hour periods |

| Method | Returns | Description |
|--------|---------|-------------|
| `getCurrentPeriods(date)` | `VarshapalCurrentPeriods` | Current periods at date |
| `getCurrentPeriodString(date)` | `String` | Formatted period string |

---

### VarshapalPeriod

A period within the Varshapal system.

| Property | Type | Description |
|----------|------|-------------|
| `type` | `VarshapalPeriodType` | Period type (varsha/maasa/dina/hora) |
| `lord` | `Planet` | Ruling planet |
| `startDate` | `DateTime` | Period start |
| `endDate` | `DateTime` | Period end |
| `duration` | `Duration` | Period duration |

---

### Ashtakavarga

Complete Ashtakavarga data.

| Property | Type | Description |
|----------|------|-------------|
| `bhinnashtakavarga` | `Map<Planet, Bhinnashtakavarga>` | Individual planet scores |
| `sarvashtakavarga` | `List<int>` | Combined scores per sign |
| `samudaya` | `int` | Total points |

| Method | Returns | Description |
|--------|---------|-------------|
| `getTotalBindusForHouse(house)` | `int` | SAV for house |
| `getBindusForPlanet(planet, sign)` | `int` | BAV for planet in sign |

---

### VimshopakBala

20-fold strength result from `StrengthAnalysisService.getVimshopakBala()`.

| Property | Type | Description |
|----------|------|-------------|
| `planet` | `Planet` | The planet |
| `totalScore` | `double` | Total score (0-20) |
| `maxPossibleScore` | `double` | Maximum possible = 20.0 |
| `divisionalScores` | `Map<DivisionalChartType, double>` | Weighted score per varga |
| `strengthCategory` | `VimshopakStrength` | Category (excellent/good/moderate/weak/veryWeak) |
| `percentage` | `double` | Score as percentage of maximum |
| `isExcellent` | `bool` | True when category == excellent |
| `isStrong` | `bool` | True when `totalScore >= 12` |

---

### CombustionInfo

Detailed combustion status.

| Property | Type | Description |
|----------|------|-------------|
| `isCombust` | `bool` | Is planet combust |
| `distanceFromSun` | `double` | Distance from Sun in degrees |
| `combustionOrb` | `double` | Allowed orb for combustion |
| `severity` | `CombustionSeverity` | Severity (None, Partial, Deep, etc) |
| `remainingDegrees` | `double` | Degrees to exit combustion |

---

### YogaPindaResult

Yoga Pinda (auspicious strength) result per planet from `AshtakavargaService.calculateYogaPinda()`.

| Property | Type | Description |
|----------|------|-------------|
| `planet` | `Planet` | The planet |
| `totalYogaPinda` | `double` | Sum of (bindus × traditional multiplier) across all 12 signs |
| `signYogaPindas` | `Map<int, double>` | Yoga Pinda for each sign index (0-11) |
| `averageYogaPinda` | `double` | Average per sign |
| `strengthRating` | `YogaPindaRating` | Strength rating enum (excellent/veryGood/good/moderate/weak/veryWeak) |

| Method | Returns | Description |
|--------|---------|-------------|
| `getYogaPindaForSign(signIndex)` | `double` | Yoga Pinda for a specific sign |

---

### ShodhyaPindaResult

Complete reduced strength analysis after Trikona + Ekadhipati Shodhana, from `AshtakavargaService.calculateShodhyaPinda()`.

| Property | Type | Description |
|----------|------|-------------|
| `trikonaReducedAshtakavarga` | `Ashtakavarga` | After Trikona Shodhana |
| `ekadhipatiReducedAshtakavarga` | `Ashtakavarga` | After both reductions (final) |
| `reducedPinda` | `Map<Planet, PindaResult>` | Pinda after all reductions |
| `yogaPinda` | `Map<Planet, YogaPindaResult>` | Yoga Pinda after all reductions |
| `totalReducedPinda` | `double` | Sum of reduced Pinda across all planets |
| `totalYogaPinda` | `double` | Sum of Yoga Pinda across all planets |
| `averageReducedPinda` | `double` | Average reduced Pinda per planet |
| `averageYogaPinda` | `double` | Average Yoga Pinda per planet |
| `overallStrength` | `ShodhyaStrength` | Overall assessment (veryStrong/strong/moderate/weak/veryWeak) |

| Method | Returns | Description |
|--------|---------|-------------|
| `getYogaPindaForPlanet(planet)` | `YogaPindaResult?` | Yoga Pinda for a specific planet |
| `getReducedPindaForPlanet(planet)` | `PindaResult?` | Reduced Pinda for a specific planet |

---

### VedhaResult

Transit obstruction analysis result from `GocharaVedhaService`.

| Property | Type | Description |
|----------|------|-------------|
| `transitPlanet` | `String` | Transiting planet name (use getter) |
| `houseFromMoon` | `int` | House position from natal Moon (1-12) |
| `isFavorablePosition` | `bool` | Is in a generally favorable house |
| `isObstructed` | `bool` | Whether Vedha obstruction is present |
| `obstructingPlanets` | `List<Planet>` | Planets causing the obstruction |
| `obstructionDetails` | `List<String>` | Detailed obstruction descriptions |
| `vedhaStrength` | `double` | Strength of Vedha (0.0-1.0) |
| `resultEffectiveness` | `double` | Effectiveness of results (0.0-1.0) |
| `interpretation` | `String` | Text interpretation |
| `severity` | `VedhaSeverity` | Severity (none/mild/moderate/severe) |
| `isVedhaActive` | `bool` | Legacy alias for `isObstructed` |
| `isFullyFavorable` | `bool` | True when favorable AND not obstructed |
| `vedhaPlanet` | `String?` | Name of first obstructing planet |

---

### PindaResult

Rashi + Graha Pinda strength per planet, from `AshtakavargaService.calculatePinda()`.

| Property | Type | Description |
|----------|------|-------------|
| `planet` | `Planet` | The planet |
| `totalPinda` | `double` | Combined Rashi + Graha Pinda |
| `signPindas` | `Map<int, double>` | Rashi Pinda for each sign index (0-11) |
| `averagePinda` | `double` | Average Pinda per sign |

| Method | Returns | Description |
|--------|---------|-------------|
| `getPindaForSign(signIndex)` | `double` | Pinda for a specific sign |

---

### TransitSnapshot

Transit positions at a specific moment, used by `GocharaVedhaService.findFavorablePeriodsWithoutVedha()`.

| Property | Type | Description |
|----------|------|-------------|
| `date` | `DateTime` | Date of the snapshot |
| `transits` | `Map<Planet, int>` | House positions from natal Moon per planet |
| `moonNakshatra` | `int` | Moon's nakshatra at this time (1-27) |

---

### FavorablePeriod

A clear transit window without Vedha obstruction, returned by `findFavorablePeriodsWithoutVedha()`.

| Property | Type | Description |
|----------|------|-------------|
| `date` | `DateTime` | Date of the favorable period |
| `planets` | `List<Planet>` | Planets with favorable unobstructed transits |
| `description` | `String` | Human-readable description |

---

### IshtaKashtaResult

Ishtaphala-Kashtaphala balance for a planet, from `StrengthAnalysisService`.

| Property | Type | Description |
|----------|------|-------------|
| `planet` | `Planet` | The planet analyzed |
| `ishtaphala` | `double` | Auspicious fruit (0.0-1.0) |
| `kashtaphala` | `double` | Inauspicious fruit (0.0-1.0) |
| `netResult` | `double` | Net result = Ishta − Kashta (−1.0 to 1.0) |
| `interpretation` | `String` | Text interpretation |
| `isFavorable` | `bool` | True when `netResult > 0` |
| `overallScore` | `double` | Normalized score (0-100) |

---

### VimshopakStrength

Strength categories for `VimshopakBala.strengthCategory`.

| Value | Score Range | Meaning |
|-------|-------------|---------|
| `excellent` | 16-20 | Excellent varga strength |
| `good` | 12-16 | Good strength |
| `moderate` | 8-12 | Moderate strength |
| `weak` | 4-8 | Weak strength |
| `veryWeak` | 0-4 | Very weak |

---

### PlanetaryFriendship

Natural friendship levels used internally by `HouseStrengthService`.

| Value | Meaning |
|-------|---------|
| `own` | Same planet (lord of its own sign) |
| `greatFriend` | Great friend |
| `friend` | Ordinary friend |
| `neutral` | Neutral |
| `enemy` | Enemy |
| `greatEnemy` | Great enemy |

---

### YogaPindaRating

Strength rating for `YogaPindaResult.strengthRating`.

| Value | Min Points | Meaning |
|-------|------------|---------|
| `excellent` | 300 | Outstanding auspicious potential |
| `veryGood` | 225 | Very good |
| `good` | 150 | Good |
| `moderate` | 100 | Average |
| `weak` | 50 | Below average |
| `veryWeak` | 0 | Very limited potential |

---

### PlanetVisibility

Visibility analysis result.

| Property | Type | Description |
|----------|------|-------------|
| `isVisible` | `bool` | Is planet visible |
| `visibilityType` | `VisibilityType` | Type of visibility |
| `elongation` | `double` | Angle from Sun |
| `magnitude` | `double` | Approximate magnitude |
| `description` | `String` | Visibility description |

---

### EclipseData

Solar or lunar eclipse information.

| Property | Type | Description |
|----------|------|-------------|
| `date` | `DateTime` | Date of maximum eclipse |
| `eclipseType` | `EclipseType` | Solar or Lunar |
| `magnitude` | `double` | Umbral eclipse magnitude |
| `penumbralMagnitude` | `double?` | Fraction of Moon diameter in penumbra |
| `isVisible` | `bool` | Visible at location |
| `isTotal` | `bool` | Is total eclipse |
| `penumbralStartTime` | `DateTime?` | P1 – Penumbral start |
| `partialStartTime` | `DateTime?` | U1 – Partial start |
| `totalStartTime` | `DateTime?` | U2 – Total begins |
| `totalEndTime` | `DateTime?` | U3 – Total ends |
| `partialEndTime` | `DateTime?` | U4 – Partial ends |
| `penumbralEndTime` | `DateTime?` | P4 – Penumbral ends |
| `moonrise` | `DateTime?` | Observer's moonrise (UTC) |
| `moonset` | `DateTime?` | Observer's moonset (UTC) |
| `localStartTime` | `DateTime?` | Visible eclipse start (local window) |
| `localEndTime` | `DateTime?` | Visible eclipse end (local window) |
| `localDuration` | `Duration?` | Total duration visible at location |
| `sutakStartTime` | `DateTime?` | Sutak begin (anchored to local visibility) |
| `sutakEndTime` | `DateTime?` | Sutak end (matches U4) |
| `sutakForSensitive` | `DateTime?` | 3-hour Sutak for vulnerable groups |
| `description` | `String` | Eclipse description |

---

### AbhijitMuhurta

The 8th Muhurta of daytime. Calculated as 1/15th of daylight duration (traditional). Duration varies by season/location (~45-60 min).

| Property | Type | Description |
|----------|------|-------------|
| `startTime` | `DateTime` | Start time |
| `endTime` | `DateTime` | End time |
| `duration` | `Duration` | Length of muhurta |
| `description` | `String` | Description |

| Method | Returns | Description |
|--------|---------|-------------|
| `contains(dateTime)` | `bool` | Is time in muhurta |

---

### BrahmaMuhurta

The 14th Muhurta of night, ending at sunrise. Calculated as 1/15th of nighttime (traditional). Duration varies by season/location.

| Property | Type | Description |
|----------|------|-------------|
| `startTime` | `DateTime` | Start time |
| `endTime` | `DateTime` | End time |
| `duration` | `Duration` | Length of muhurta |
| `description` | `String` | Description |

---

### SpecialYoga

Special auspicious or repetitive Vedic Yogas (e.g., Sarvartha Siddhi Yog).

| Property | Type | Description |
|---|---|---|
| `type` | `SpecialYogaType` | The type of yoga |
| `startTime` | `DateTime` | Start time |
| `endTime` | `DateTime` | End time |
| `description` | `String?` | Optional description |
| `name` | `String` | Display name of the yoga |
| `isAuspicious` | `bool` | Whether the yoga is considered auspicious |

---

### SpecialYogaType

Supported special Yogas.

| Value | Display Name | Nature |
|---|---|---|
| `sarvarthaSiddhi` | Sarvartha Siddhi Yog | Auspicious (General Success) |
| `amritSiddhi` | Amrit Siddhi Yog | Highly Auspicious |
| `guruPushya` | Guru Pushya Yog | Auspicious (Thursday + Pushya) |
| `raviPushya` | Ravi Pushya Yog | Auspicious (Sunday + Pushya) |
| `dwiPushkar` | Dwi Pushkar Yog | Repetitive (Good/Bad results doubled) |
| `triPushkar` | Tri Pushkar Yog | Repetitive (Good/Bad results tripled) |

---

### NighttimeInauspiciousPeriods

Night inauspicious times.

| Property | Type | Description |
|----------|------|-------------|
| `rahuKaal` | `TimePeriod` | Night Rahu Kaal |
| `gulikaKaal` | `TimePeriod` | Night Gulika Kaal |
| `yamagandam` | `TimePeriod` | Night Yamagandam |

| Method | Returns | Description |
|--------|---------|-------------|
| `isInauspicious(dateTime)` | `bool` | Is time in any period |

---

### MoonPhaseDetails

Comprehensive Moon data.

| Property | Type | Description |
|----------|------|-------------|
| `phaseName` | `String` | Name of phase |
| `illumination` | `double` | % Illumination |
| `isWaxing` | `bool` | Waxing or Waning |
| `lunarAge` | `double` | Days since New Moon |
| `elongation` | `double` | Angle from Sun |
| `elongationVelocity` | `double` | Speed relative to Sun |
| `tithiNumber` | `int` | Current Tithi (1-30) |
| `isFullMoon` | `bool` | Is Full Moon |
| `isNewMoon` | `bool` | Is New Moon |

---

### YogaDetails

27 Nitya Yoga descriptions.

| Property | Type | Description |
|----------|------|-------------|
| `name` | `String` | Yoga name |
| `nature` | `String` | Nature (Benefic/Malefic) |
| `rulingPlanet` | `String` | Ruling planet |
| `description` | `String` | Description |
| `effects` | `String` | General effects |
| `recommendations` | `String` | Recommended activities |

| Method | Returns | Description |
|--------|---------|-------------|
| `isFavorableFor(activity)` | `bool` | Check activity |

---

### GowriPanchangamInfo

Gowri Panchangam period information.

| Property | Type | Description |
|----------|------|-------------|
| `type` | `GowriType` | Type of Gowri period |
| `startTime` | `DateTime` | Start time of period |
| `endTime` | `DateTime` | End time of period |
| `isDaytime` | `bool` | True if daytime, false if nighttime |
| `periodNumber` | `int` | Sequence number (1-8) |
| `description` | `String` | Human-readable description |

---

### GowriType

Enum for the 8 Gowri periods.

| Value | Sanskrit | Auspicious | Description |
|-------|----------|------------|-------------|
| `amrit` | α«àα««α«┐α«░α»ìα«ñα««α»ì | Yes | Nectar, success in all endeavors |
| `rogam` | α«░α»ïα«òα««α»ì | No | Disease, suffering |
| `uthi` | α«ëα«ñα«┐ | Yes | Progress, upliftment |
| `labhamu` | α«▓α«╛α«¬α««α»ì | Yes | Gain, profit |
| `dhana` | α«ñhana | Yes | Wealth, prosperity |
| `nirkku` | α«¿α«┐α«░α»ìα«òα»ìα«òα»ü | No | Obstacles, impediments |
| `visham` | α«╡α«┐α«╖α««α»ì | No | Poison, danger |
| `soolai` | α«Üα»éα«▓α»ê | No | Distress, pain |

---

### BhavaBalaResult

House strength calculation result.

| Property | Type | Description |
|----------|------|-------------|
| `houseNumber` | `int` | House number (1-12) |
| `strength` | `double` | Total strength value |
| `category` | `BhavaStrengthCategory` | Strength category |
| `lordStrength` | `double` | Strength from house lord (Shadbala) |
| `placementStrength` | `double` | Strength from planet placement |
| `aspectStrength` | `double` | Strength from aspects |
| `digBala` | `double` | Directional strength |

---

### BhavaStrengthCategory

House strength categories.

| Value | Range |
|-------|-------|
| `veryStrong` | 90-100 |
| `strong` | 70-90 |
| `moderate` | 50-70 |
| `weak` | 30-50 |
| `veryWeak` | 0-30 |

---

### HoraPeriod

Planetary hour period.

| Property | Type | Description |
|----------|------|-------------|
| `lord` | `Planet` | Ruling planet |
| `startTime` | `DateTime` | Start time |
| `endTime` | `DateTime` | End time |
| `hourNumber` | `int` | Hour number (1-12) |
| `isDaytime` | `bool` | True if daytime |

| Method | Returns | Description |
|--------|---------|-------------|
| `contains(time)` | `bool` | Check if time falls in period |
| `isFavorableFor(activity)` | `bool` | Check if favorable for activity |

---

### Choghadiya

Choghadiya period information.

| Property | Type | Description |
|----------|------|-------------|
| `type` | `ChoghadiyaType` | Type of Choghadiya |
| `startTime` | `DateTime` | Start time |
| `endTime` | `DateTime` | End time |
| `isDaytime` | `bool` | True if daytime |
| `periodNumber` | `int` | Period number (1-8) |
| `rulingPlanet` | `Planet?` | Ruling planet |

---

### ChoghadiyaType

Choghadiya period types.

| Value | Meaning | Auspicious | Favored Activities |
|-------|---------|------------|-------------------|
| `amrit` | Nectar | Yes | All auspicious |
| `shubh` | Auspicious | Yes | Beginnings, travel |
| `labh` | Gain | Yes | Business, investment |
| `char` | Moving | Yes | Travel, relocation |
| `udveg` | Anxiety | No | Routine work only |
| `kaal` | Death | No | Avoid auspicious |
| `rog` | Disease | No | Avoid procedures |

---

### ArudhaPadaInfo

Arudha Pada calculation result.

| Property | Type | Description |
|----------|------|-------------|
| `houseNumber` | `int` | House number |
| `sign` | `Rashi` | Sign of Arudha Pada |
| `longitude` | `double` | Longitude in degrees |
| `lord` | `Planet` | Sign lord |

---

### ArudhaPadaResult

Complete Arudha Padas for all houses.

| Property | Type | Description |
|----------|------|-------------|
| `arudhaPadas` | `Map<int, ArudhaPadaInfo>` | Arudha Padas for houses 1-12 |
| `arudhaLagna` | `ArudhaPadaInfo` | Arudha Lagna (AL) |
| `upapada` | `ArudhaPadaInfo` | Upapada Lagna (UL) |

---

### ArgalaInfo

Argala (planetary interruption) information.

| Property | Type | Description |
|----------|------|-------------|
| `planet` | `Planet` | Planet causing argala |
| `house` | `int` | House being aspected |
| `isFavorable` | `bool` | Is favorable argala |
| `strength` | `double` | Strength of argala |

---

### KarakamsaInfo

Karakamsa (soul planet in Navamsa) result.

| Property | Type | Description |
|----------|------|-------------|
| `atmakaraka` | `Planet` | Planet with highest degree |
| `karakamsaSign` | `Rashi` | Sign where AK is in Navamsa |
| `karakamsaLongitude` | `double` | Longitude in Navamsa |

---

### RashiDrishtiInfo

Jaimini sign aspect information.

| Property | Type | Description |
|----------|------|-------------|
| `fromSign` | `Rashi` | Sign casting aspect |
| `toSign` | `Rashi` | Sign receiving aspect |
| `aspectingPlanets` | `List<Planet>` | Planets casting aspect |
| `aspectStrength` | `double` | Strength of aspect |

---

### PrashnaSphutas

Prashna (horary) special points.

| Property | Type | Description |
|----------|------|-------------|
| `trisphuta` | `double` | Trisphuta longitude |
| `chatursphuta` | `double` | Chatursphuta longitude |
| `panchadhyayi` | `double` | Panchadhyayi point |
| `shadVarga` | `double` | Shad Varga point |
| `hora` | `double` | Hora point |
| `gulika` | `double` | Gulika longitude |

---

### SudarshanChakraResult

Sudarshan Chakra strength analysis result.

| Property | Type | Description |
|----------|------|-------------|
| `lagnaPerspective` | `Map<int, double>` | House strengths from Lagna |
| `chandraPerspective` | `Map<int, double>` | House strengths from Moon |
| `suryaPerspective` | `Map<int, double>` | House strengths from Sun |
| `overallStrength` | `double` | Overall chart strength |
| `strongHouses` | `List<int>` | Houses with strength >= 60% |
| `weakHouses` | `List<int>` | Houses with strength < 40% |

---

### VimsopakaBalaResult

Vimsopaka Bala (divisional chart strength) result.

| Property | Type | Description |
|----------|------|-------------|
| `planet` | `Planet` | Planet |
| `totalScore` | `double` | Score out of 20 |
| `vargaScore` | `double` | Varga component |
| `sambandhaScore` | `double` | Relationship component |
| `category` | `VimsopakaCategory` | Strength category |

### VimsopakaCategory

| Value | Score Range | Description |
|-------|------------|-------------|
| `atipoorna` | 18-20 | Exceptional |
| `poorna` | 16-18 | Very Good |
| `atimadhya` | 14-16 | Above Average |
| `madhya` | 12-14 | Average |
| `adhama` | 10-12 | Below Average |
| `durga` | 8-10 | Weak |
| `sangatDurga` | 5-8 | Very Weak |

### EnhancedBhavaBalaResult

Enhanced house strength with Vimsopaka integration.

| Property | Type | Description |
|----------|------|-------------|
| `houseNumber` | `int` | House 1-12 |
| `totalStrength` | `double` | Total strength |
| `category` | `EnhancedBhavaStrengthCategory` | Strength category |
| `lordStrength` | `double` | From house lord's Shadbala |
| `kendradiStrength` | `double` | Kendra/Panaphara/Apoklima |
| `drishtiStrength` | `double` | From aspects |
| `vimsopakaStrength` | `double` | From Vimsopaka Bala |

---

### NadiInfo

Nadi astrology information.

| Property | Type | Description |
|----------|------|-------------|
| `nadiNumber` | `int` | Nadi number (1-1800) |
| `nadiName` | `String` | Name of Nadi |
| `nadiType` | `NadiType` | Type (Agasthiya, etc.) |
| `startLongitude` | `double` | Starting longitude |
| `endLongitude` | `double` | Ending longitude |
| `rulingPlanet` | `Planet` | Ruling planet |
| `element` | `String` | Element (Fire, Earth, etc.) |
| `characteristics` | `List<String>` | Nadi characteristics |

### NadiChart

Complete Nadi chart for a Vedic chart.

| Property | Type | Description |
|----------|------|-------------|
| `moonNadi` | `NadiInfo` | Moon's Nadi |
| `sunNadi` | `NadiInfo` | Sun's Nadi |
| `ascendantNadi` | `NadiInfo` | Ascendant's Nadi |
| `planetNadis` | `Map<Planet, NadiInfo>` | All planets' Nadis |
| `nadiSeed` | `int` | Primary Nadi seed number |

### NadiType

| Value | Description |
|-------|-------------|
| `agasthiya` | Most comprehensive |
| `bhrigu` | Past life karma focus |
| `saptarshi` | General predictions |
| `nandi` | Dharma focused |
| `bharga` | Energy/vitality |
| `chandra` | Mind/emotions |

---

### ProgenyResult

Progeny analysis result.

| Property | Type | Description |
|----------|------|-------------|
| `strength` | `ProgenyStrength` | Overall strength category |
| `score` | `int` | Score (0-100) |
| `fifthHouseStrength` | `FifthHouseStrength` | 5th house analysis |
| `jupiterCondition` | `JupiterCondition` | Jupiter analysis |
| `d7Analysis` | `D7Analysis` | Saptamsa analysis |
| `childYogas` | `List<ChildYoga>` | Favorable yogas |
| `analysis` | `List<String>` | Detailed analysis |

### ProgenyStrength

| Value | Score Range |
|-------|------------|
| `strong` | 60-100 |
| `moderate` | 40-60 |
| `weak` | 20-40 |
| `veryWeak` | 0-20 |

---

### CompatibilityResult

Marriage compatibility result.

| Property | Type | Description |
|----------|------|-------------|
| `totalScore` | `int` | Score out of 36 |
| `level` | `CompatibilityLevel` | Compatibility level |
| `gunaScores` | `GunaScores` | Individual koota scores |
| `doshaCheck` | `DoshaCheck` | Dosha analysis |
| `dashaCompatibility` | `DashaCompatibility?` | Dasha matching |
| `analysis` | `List<String>` | Detailed analysis |

### GunaScores

Ashtakoota (36 Guna) scoring. All 8 Kootas are calculated per BPHS and
standard Vedic texts. Scores are added to produce the total out of 36.

| Koota | Max Points | Classification Basis |
|-------|------------|---------------------|
| `varna` | 1 | BPHS 4-tier: Brahmin / Kshatriya / Vaishya / Shudra per nakshatra |
| `vashya` | 2 | 5-category: Manava / Vanachara / Chatushpada / Jalajiva / Keeta per nakshatra |
| `tara` | 3 | Count from boy's nakshatra to girl's; groups of 9 (birth, sampat, vipatΓÇª) |
| `yoni` | 4 | Animal pair per nakshatra (all 27 correctly mapped); friend/enemy pairs scored |
| `grahaMaitri` | 5 | Natural friendship between Moon sign lords per BPHS friendship table |
| `gana` | 6 | BPHS: Deva / Manushya / Rakshasa ΓÇö same=6, Deva+Manushya=3, Rakshasa=0 |
| `bhakoot` | 7 | No dosha = 7; Dosha (2/12, 5/9, or 6/8 moon-sign relationship) = 0 |
| `nadi` | 8 | Cyclic modulo-3 grouping: 0% same Nadi (Dosha) = 0, different = 8 |

**Bhakoot Dosha** is checked for three problematic inter-sign relationships:
2/12 (financial stress), 5/9 (progeny issues), and 6/8 (health/longevity).

**Nadi** is determined by `nakshatraIndex % 3` (cyclic): 0=Adi, 1=Madhya, 2=Antya.
This differs from the old sequential block-of-9 approach which was incorrect.

### CompatibilityLevel

| Value | Score Range |
|-------|------------|
| `excellent` | 33-36 |
| `veryGood` | 25-32 |
| `good` | 18-24 |
| `average` | 12-17 |
| `poor` | 0-11 |

---

### CompatibilityReport

Comprehensive marriage compatibility analysis report with detailed breakdown and recommendations.

| Property | Type | Description |
|----------|------|-------------|
| `result` | `CompatibilityResult` | Composite compatibility result and Guna scores |
| `recommendations` | `List<String>` | Astrological recommendations |
| `strengths` | `List<String>` | High-scoring affinity areas |
| `challenges` | `List<String>` | Low-scoring or afflicted areas requiring remedies |

---

### GrahaYuddha

Represents the outcome of a planetary war (*Graha Yuddha*), also aliased as `GrahaYuddhaResult`.

| Property | Type | Description |
|----------|------|-------------|
| `planet1` | `Planet` | First competing planet |
| `planet2` | `Planet` | Second competing planet |
| `winner` | `Planet` | Victor of the planetary war |
| `loser` | `Planet` | Defeated planet in the war |
| `longitudeDifference` | `double` | Ecliptic separation in degrees (< 1.0°) |
| `winnerDeclination` | `double` | Declination/latitude of victor |
| `loserDeclination` | `double` | Declination/latitude of loser |

---

### SpecialLagnas

Container for all sunrise-anchored special mathematical ascendants.

| Property | Type | Description |
|----------|------|-------------|
| `bhavaLagna` | `double` | Bhava Lagna longitude |
| `horaLagna` | `double` | Hora Lagna longitude (wealth and resources) |
| `ghatiLagna` | `double` | Ghati Lagna longitude (power and status) |
| `varnadaLagna` | `double` | Varnada Lagna longitude |
| `sreeLagna` | `double` | Sree Lagna longitude (auspiciousness) |
| `pranapadaLagna` | `double` | Pranapada Lagna longitude (vitality) |
| `induLagna` | `double` | Indu Lagna longitude (financial prosperity) |

---

### PrastaraResult

Eight-fold Prastara Ashtakavarga grid showing individual contributor bindus across all 12 signs.

| Property | Type | Description |
|----------|------|-------------|
| `planet` | `Planet` | Planet evaluated |
| `matrix` | `Map<Planet, List<int>>` | 8 rows (7 planets + Ascendant) by 12 sign columns of 0/1 bindus |
| `columnSums` | `List<int>` | Total bindus in each sign (matching Bhinna Ashtakavarga) |

---

### FullDoshaReport

Comprehensive natal afflictions report aggregating 8 major classical doshas.

| Property | Type | Description |
|----------|------|-------------|
| `kalaSarpa` | `KalaSarpaDoshaResult` | Kala Sarpa evaluation and type |
| `manglik` | `ManglikDoshaResult` | Manglik Dosha evaluation with 17 Raman exceptions |
| `pitru` | `PitruDoshaResult` | Ancestral affliction status |
| `guruChandala` | `GuruChandalaDoshaResult` | Jupiter-Node conjunction affliction |
| `gandaMoola` | `GandaMoolaDoshaResult` | Sandhi/junction nakshatra birth |
| `kalathra` | `KalathraDoshaResult` | Spouse/partner house afflictions |
| `ghata` | `ConjunctionDoshaResult` | Mars-Saturn conjunction dosha |
| `shrapit` | `ConjunctionDoshaResult` | Saturn-Rahu conjunction dosha |

---

### NatalYoga

Detailed representation of an identified natal, Raja, or Nabhasa yoga.

| Property | Type | Description |
|----------|------|-------------|
| `name` | `String` | Classical name of the yoga (e.g. 'Gaja Kesari', 'Hamsa') |
| `category` | `YogaCategory` | Category (Raja, Dhana, Nabhasa, Solar, Lunar, etc.) |
| `isPresent` | `bool` | Whether the yoga criteria are fully satisfied in the chart |
| `description` | `String` | Formation rules and classical criteria |
| `benefits` | `String` | Astrological effects and auspicious results |
| `explanation` | `String` | Specific chart placements that formed this yoga |

---

## New in v2.5.0 — AstrologicalSystem

This release formalises the split between the **Traditional Parashari / KN Rao** paradigm
and the **Krishnamurti Paddhati (KP)** system at the API level.

### `AstrologicalSystem` enum

```dart
enum AstrologicalSystem { traditional, kp }
```

| Value | Ayanamsa | House System | Node | Exclusive services |
|---|---|---|---|---|
| `traditional` | Lahiri | Whole-Sign / Equal | Mean Node (BPHS) | All except `KPService` |
| `kp` | KP VP291 | **Placidus** (auto-selected) | True Node | `KPService` |

### What changed in `CalculationFlags`

| New member | Type | Description |
|---|---|---|
| `system` | `AstrologicalSystem` | The paradigm this flag set describes |
| `isKP` | `bool` | Shorthand: `system == kp` |
| `isTraditional` | `bool` | Shorthand: `system == traditional` |

All factory constructors now declare their system explicitly.  
`CalculationFlags.kp()` → `AstrologicalSystem.kp`  
All other factories → `AstrologicalSystem.traditional`

`copyWith` and `toString` are updated accordingly.

### What changed in `VedicChart`

- New **`flags`** getter (`CalculationFlags`, non-nullable). Returns `calculationFlags`
  or `CalculationFlags.traditionalist()` for backwards-compatible charts.

### KPService guard-rails

`calculateKPData()` and `calculateRulingPlanets()` now throw `StateError` if the chart
was not created with `CalculationFlags.kp()`. Error message includes the received
system and ayanamsa to guide the fix.

### Migration guide

```dart
// ❌ Before — silently wrong (Lahiri ayanamsa with KP Sub-Lord tables)
final chart = await jyotish.calculateVedicChart(dateTime: dt, location: loc);
final kp = await jyotish.calculateKPData(chart); // no guard-rail

// ✅ After — fails fast, clear error if wrong
final chart = await jyotish.calculateVedicChart(
  dateTime: dt,
  location: loc,
  houseSystem: 'P',              // Placidus — mandatory for KP
  flags: CalculationFlags.kp(),  // KP VP291 ayanamsa + system tag
);
final kp = await jyotish.calculateKPData(chart); // guard-rail passes
```

### Checking the system at runtime

```dart
if (chart.flags.isKP) {
  // safe to call any KPService method
}
if (chart.flags.isTraditional) {
  // safe to call Parashari / Jaimini / Shadbala methods
}
```

---

## Enums

### Planet

Celestial bodies supported by the library.

| Value | Description |
|-------|-------------|
| `sun`, `moon` | Luminaries |
| `mercury`, `venus`, `mars`, `jupiter`, `saturn` | Traditional planets |
| `uranus`, `neptune`, `pluto` | Outer planets |
| `meanNode`, `trueNode`, `ketu` | Lunar nodes |
| `chiron`, `ceres`, `pallas`, `juno`, `vesta` | Asteroids |

**Static Getters**: `majorPlanets`, `traditionalPlanets`, `outerPlanets`, `lunarNodes`, `asteroids`, `all`

---

### SiderealMode

Ayanamsa modes for sidereal calculations.

| Value | Description |
|-------|-------------|
| `lahiri` | Most common in Indian astrology |
| `krishnamurti` | KP astrology |
| `raman` | Raman ayanamsa |
| `faganBradley` | Western sidereal |
| ... | 40+ modes available |

---

### DivisionalChartType

Divisional chart types.

| Value | Description |
|-------|-------------|
| `d1` | Rashi (birth chart) |
| `d2` | Hora (wealth) |
| `d3` | Drekkana (siblings) |
| `d4` | Chaturthamsa (fortune) |
| `d7` | Saptamsa (children) |
| `d9` | Navamsa (marriage/dharma) |
| `d10` | Dasamsa (career) |
| `d12` | Dwadasamsa (parents) |
| `d16` | Shodasamsa (vehicles) |
| `d20` | Vimsamsa (spiritual) |
| `d24` | Chaturvimshamsa (education) |
| `d27` | Saptavimshamsa (strength) |
| `d30` | Trimsamsa (misfortune) |
| `d40` | Khavedamsa (auspiciousness) |
| `d45` | Akshavedamsa (general) |
| `d60` | Shashtiamsa (past karma) |
| `d249` | KP micro-divisions |

---

### PlanetaryDignity

Planetary dignity status.

| Value | English | Sanskrit |
|-------|---------|----------|
| `exalted` | Exalted | Uccha |
| `moolaTrikona` | Moola Trikona | Moola Trikona |
| `ownSign` | Own Sign | Swakshetra |
| `greatFriend` | Great Friend | Adhi-Mitra |
| `friendSign` | Friend's Sign | Mitra |
| `neutral` | Neutral | Sama |
| `enemySign` | Enemy's Sign | Shatru |
| `greatEnemy` | Great Enemy | Adhi-Shatru |
| `debilitated` | Debilitated | Neecha |

---

### NodeType

Lunar node calculation type.

| Value | Description |
|-------|-------------|
| `meanNode` | Mean Node (traditional, smoother) |
| `trueNode` | True Node (modern, precise) |

---

### MasaType

Lunar month system.

| Value | Description |
|-------|-------------|
| `amanta` | Starts from New Moon (South India, Gujarat) |
| `purnimanta` | Starts from Full Moon (North India) |

---

### LunarMonth

The 12 lunar months.

| Value | Sanskrit | Period |
|-------|----------|--------|
| `chaitra` | αñÜαÑêαññαÑìαñ░ | March-April |
| `vaishakha` | αñ╡αÑêαñ╢αñ╛αñû | April-May |
| `jyeshtha` | αñ£αÑìαñ»αÑçαñ╖αÑìαñá | May-June |
| `ashadha` | αñåαñ╖αñ╛αñóαñ╝ | June-July |
| `shravana` | αñ╢αÑìαñ░αñ╛αñ╡αñú | July-August |
| `bhadrapada` | αñ¡αñ╛αñªαÑìαñ░αñ¬αñª | August-September |
| `ashwina` | αñàαñ╢αÑìαñ╡αñ┐αñ¿ | September-October |
| `kartika` | αñòαñ╛αñ░αÑìαññαñ┐αñò | October-November |
| `margashirsha` | αñ«αñ╛αñ░αÑìαñùαñ╢αÑÇαñ░αÑìαñ╖ | November-December |
| `pausha` | αñ¬αÑîαñ╖ | December-January |
| `magha` | αñ«αñ╛αñÿ | January-February |
| `phalguna` | αñ½αñ╛αñ▓αÑìαñùαÑüαñ¿ | February-March |

---

### Ritu

Hindu seasons.

| Value | Description | Months |
|-------|-------------|--------|
| `vasanta` | Spring | Chaitra, Vaishakha |
| `grishma` | Summer | Jyeshtha, Ashadha |
| `varsha` | Monsoon | Shravana, Bhadrapada |
| `sharad` | Autumn | Ashwina, Kartika |
| `hemanta` | Pre-winter | Margashirsha, Pausha |
| `shishira` | Winter | Magha, Phalguna |

---

### VisibilityType

Planet visibility status.

| Value | Description |
|-------|-------------|
| `notVisible` | Too close to Sun |
| `heliacalRise` | First visible before sunrise |
| `heliacalSet` | Last visible after sunset |
| `daytime` | Visible in daylight |
| `evening` | Evening star |
| `morning` | Morning star |

---

### VarshapalPeriodType

Varshapal period types.

| Value | Description |
|-------|-------------|
| `varsha` | Year period (1 year) |
| `maasa` | Month period (~30 days) |
| `dina` | Day period (1 day) |
| `hora` | Hour period (1 hour) |

---

### EclipseType

Type of eclipse.

| Value | Description |
|-------|-------------|
| `solar` | Solar eclipse |
| `lunar` | Lunar eclipse |

## New in v2.14.0 — Natal Dosha Detection Engine

This update introduces a comprehensive engine to check and analyze individual natal and conjunction-based astrological flaws (Doshas), achieving complete parity with PyJHora/JHora.

### 1. Kala Sarpa Dosha
Evaluates whether all seven traditional planets are hemmed between the Rahu-Ketu axis, and determines the specific name/type of Kala Sarpa Dosha based on Rahu's house position:
- **12 Types Support**: `Anant` (1st house Rahu), `Kulik` (2nd house), `Vasuki` (3rd), `Shankhapal` (4th), `Padma` (5th), `Mahapadma` (6th), `Takshak` (7th), `Karkotak` (8th), `Shankhachur` (9th), `Ghatak` (10th), `Vishdhar` (11th), `Sheshnag` (12th).
- **Methods**:
  - `checkKalaSarpaDosha(chart)` on `Jyotish` facade or `DoshaService`.

#### Usage Example:
```dart
final result = jyotish.checkKalaSarpaDosha(chart);
if (result.hasDosha) {
  print('Detected Kala Sarpa type: ${result.type}');
  print('Description: ${result.description}');
}
```

### 2. Manglik Dosha with 17 BV Raman Exceptions
Evaluates Mars placement in standard houses (1, 2, 4, 7, 8, 12) from Lagna, Moon, and Venus. It integrates all 17 BV Raman exceptions (Pariharas) for accurate cancellation matching:
- **Exceptions Evaluated**: Mars in Leo/Aquarius, Mars in 2nd and in Gemini/Virgo, Mars in 4th and in Aries/Scorpio, Mars in 7th and in Cancer/Capricorn, Mars in 8th and in Sagittarius/Pisces, Mars in 12th and in Taurus/Libra, Mars conjoined/aspected by Jupiter/Saturn, Retrograde Mars, Combust or Rasi Sandhi Mars, Mars as Lagna Lord, Mars in own/exalted/friendly sign, Mars in movable signs, Yoga Karaka Lagna (Cancer/Leo), Mars conjoined Jupiter/Moon, and Jupiter/Venus in Lagna.
- **Methods**:
  - `checkManglikDoshaWithRamanExceptions(chart)` on `Jyotish` facade or `DoshaService`.

#### Usage Example:
```dart
final result = jyotish.checkManglikDoshaWithRamanExceptions(chart);
print('Is Manglik: ${result.isManglik}');
print('Severity: ${result.severity}');
print('Remedies: ${result.remedies}');
```

### 3. Pitru Dosha (Ancestral Afflictions)
Scans ancestral karmic afflictions using 5 classical JHora rules:
1. Sun, Moon, or Rahu in 9th house (Ancestral Lineage).
2. Ketu in 4th house (Maternal Karma).
3. Sun, Moon, Rahu, or Ketu conjoined/aspected by Mars/Saturn.
4. 9th Lord conjoined/aspected by Mars/Saturn.
5. 9th house containing Mars/Saturn.
- **Methods**:
  - `checkPitruDosha(chart)` on `Jyotish` facade or `DoshaService`.

#### Usage Example:
```dart
final result = jyotish.checkPitruDosha(chart);
if (result.hasDosha) {
  print('Factors matched: ${result.factorsMatched}');
  print('Remedies: ${result.remedies}');
}
```

### 4. Guru Chandala Dosha
Conjunction of Jupiter with Rahu, Ketu, or True Rahu. It includes an astronomical planetary strength comparison: if Jupiter's longitude position/dignity is stronger than the node, the dosha is mitigated.
- **Methods**:
  - `checkGuruChandalaDosha(chart)` on `Jyotish` facade or `DoshaService`.

#### Usage Example:
```dart
final result = jyotish.checkGuruChandalaDosha(chart);
if (result.hasDosha) {
  print('Guru Chandala caused by: ${result.conjoiningNode}');
  print('Is Mitigated by strong Jupiter? ${result.jupiterIsStronger}');
}
```

### 5. Ganda Moola Dosha
Evaluates if the natal Moon falls within the sandhi junction Nakshatras between Ketu and Mercury:
- **Nakshatras Checked**: Ashwini, Ashlesha, Magha, Jyeshtha, Mula, and Revati.
- **Methods**:
  - `checkGandaMoolaDosha(chart)` on `Jyotish` facade or `DoshaService`.

#### Usage Example:
```dart
final result = jyotish.checkGandaMoolaDosha(chart);
if (result.hasDosha) {
  print('Ganda Moola Nakshatra: ${result.nakshatra}');
}
```

### 6. Kalathra Dosha (Spouse/Partner Afflictions)
Identifies spouse/partner afflictions by checking for natural malefics (Mars, Saturn, Sun, Rahu, Ketu) placed in relationship houses (1, 2, 4, 7, 8, 12) from both Lagna and Moon.
- **Methods**:
  - `checkKalathraDosha(chart)` on `Jyotish` facade or `DoshaService`.

#### Usage Example:
```dart
final result = jyotish.checkKalathraDosha(chart);
if (result.hasDosha) {
  print('Causing malefics: ${result.causingMalefics}');
}
```

### 7. Ghata & Shrapit Conjunction Doshas
- **Ghata Dosha**: Mars and Saturn conjoined in the same house.
- **Shrapit Dosha**: Saturn and Rahu conjoined in the same house.
- **Methods**:
  - `checkGhataDosha(chart)` and `checkShrapitDosha(chart)` on `Jyotish` facade or `DoshaService`.

#### Usage Example:
```dart
final ghata = jyotish.checkGhataDosha(chart);
final shrapit = jyotish.checkShrapitDosha(chart);
print('Has Ghata: ${ghata.hasDosha}');
print('Has Shrapit: ${shrapit.hasDosha}');
```

---

## New in v2.13.0 — Natal & Raja Yoga Detection Engine

This major update introduces a comprehensive, high-precision yoga detection engine capable of evaluating 287 different standard and Raja yogas in natal charts:

### 1. Sun/Moon Flanking Configurations
Detects planetary placements relative to the Sun and Moon:
- **Vesi, Vosi, Sunapha, Anapha, Duradhara, and Kemadruma Yogas**.

### 2. Pancha Mahapurusha Yogas
Checks for the five major planetary configurations based on exalted or own-sign placement in quadrants (Kendras) from Lagna:
- **Ruchaka** (Mars), **Bhadra** (Mercury), **Hamsa** (Jupiter), **Malavya** (Venus), **Sasa** (Saturn).

### 3. Nabhasa Yogas Suite
- **Aasraya Yogas** (3 types), **Dala Yogas** (2 types), **Aakriti Yogas** (8 types), **Sankhya Yogas** (7 types).

### 4. Core Raja Yogas & Cancellations
Evaluates premier status configurations:
- **Dharma-Karmadhipati Yoga**: Conjunction/aspect/exchange of 9th and 10th lords.
- **Vipareetha Raja Yoga**: 6th, 8th, or 12th lords placed in other dusthanas without connection to benefics.
- **Neecha-Bhanga Raja Yoga**: 5 automatic debilitation cancellation rules (such as dispositor/exaltation lord in Kendra from Lagna/Moon).

### 5. Vedic Time Round-Trip Conversion
Added `toDateTime()` in `VedicTime` to convert traditional Vedic time (Ghati, Vighati, Lipta) back to standard Gregorian `DateTime`.

---

## New in v2.12.0 — Tajika Varshapal (Solar Return) Engine Suite

This update adds a suite of precise Tajika Varshapal calculations to the `jyotish` library:

### 1. True Solar Return Moment (calculateSolarReturn)
Calculates the exact millisecond the transiting Sun returns to its natal longitude, resolving leap-years and timezone drift using UTC binary search.
- Method on `VarshapalService`: `Future<DateTime> calculateSolarReturn({required DateTime birthDateTime, required int targetYear, required GeographicLocation location, CalculationFlags? flags})`

#### Usage Example:
```dart
final solarReturnTime = await jyotish.varshapal.calculateSolarReturn(
  birthDateTime: DateTime(1990, 5, 15, 14, 30),
  targetYear: 2026,
  location: location,
);
print('Exact Solar Return Moment: $solarReturnTime');
```

### 2. Panchavargiya Bala (5-fold planetary strength)
Natively calculates the five traditional strengths of any planet (Kshetra, Hadda, Drekkana, Navamsa, and Uccha Bala).
- Method on `VarshapalService`: `PanchavargiyaBalaResult calculatePanchavargiyaBala(Planet planet, VedicChart chart)`
- Properties on `PanchavargiyaBalaResult`: `kshetraBala`, `haddaBala`, `drekkanaBala`, `navamsaBala`, `ucchaBala`, `totalBala`, `vishwaBala`

#### Usage Example:
```dart
final result = jyotish.varshapal.calculatePanchavargiyaBala(Planet.sun, annualChart);
print('Sun Vishwa Bala: ${result.vishwaBala} / 20');
```

### 3. Varshesh (Year Lord) Determination
Selects the Year Lord from the five candidate planets (Panchadhikaris) using strict aspect checks to Lagna and Panchavargiya Bala tie-breakers.
- Method on `VarshapalService`: `Planet determineVarshesh(...)`

#### Usage Example:
```dart
final varshesh = jyotish.varshapal.determineVarshesh(
  natalChart: natalChart,
  annualChart: annualChart,
  balaMap: balaMap,
  varshaDateTime: varshaDateTime,
  birthDateTime: birthDateTime,
);
print('Varshesha for the year: ${varshesh.displayName}');
```

### 4. Mudda Dasha (Annual Dasha)
Calculates annual Vimshottari period durations scaled to the exact Varshapal year, starting with the Nakshatra ruler's balance.
- Method on `VarshapalService`: `Future<List<VarshapalPeriod>> calculateMuddaDasha(...)`

#### Usage Example:
```dart
final muddaPeriods = await jyotish.varshapal.calculateMuddaDasha(
  birthDateTime: birthDateTime,
  varshaDateTime: varshaDateTime,
  annualChart: annualChart,
  location: location,
  flags: flags,
);
```

---
## New in v2.11.0 — Advanced Jyotish Feature Suite

This update adds an extensive suite of advanced mathematical, divisional, and compatibility features to the `jyotish` library:

### 1. Configurable Divisional Chart Variations
Traditional Divisional Chart (Varga) calculations now support parampara-specific calculation variations across key divisional charts:
- **D2 (Hora)**: Standard Parashara, Labha Mandooka, Purva/Kura, and Kashinatha methods.
- **D3 (Drekkana)**: Parashara, Jagannatha (Somnath/Drekkana), Somanatha, and Parivritti (cycle) methods.
- **D9 (Navamsha)**: Parashara, Krishna Mishra, Somanatha, and Nadamsa methods.
- **D10 (Dashamsha)**: Standard Parashara and Kashinatha methods.

#### Usage Example:
```dart
final config = VargaConfiguration(
  horaMethod: HoraMethod.labhaMandooka,
  drekkanaMethod: DrekkanaMethod.somanatha,
  navamshaMethod: NavamshaMethod.krishnaMishra,
  dashamshaMethod: DashamshaMethod.kashinatha,
);

final d9Chart = jyotish.getDivisionalChart(
  rashiChart: chart,
  type: DivisionalChartType.d9,
  config: config,
);
```

### 2. Graha Yuddha (Planetary War) Evaluator
Automatically scans a birth or transit chart for planetary wars between the true planets (Mars, Mercury, Jupiter, Venus, Saturn) when they are conjunct within a 1-degree orb.
- Returns detailed coordinates, declination checks, calculated magnitudes based on elongation/phase factors, and astronomical rules to declare the clear winner of the war.

#### Usage Example:
```dart
final war = jyotish.checkGrahaYuddha(chart);
if (war != null) {
  print('Planetary War between ${war.planet1.name} and ${war.planet2.name}');
  print('Winner: ${Planet.values[war.winnerId].name}');
  print('Magnitude Difference: ${(war.planet1Magnitude - war.planet2Magnitude).abs()}');
}
```

### 3. Prastara Ashtakavarga Grids
Exposes the underlying 96-cell binary contribution matrix (8 contributing points including Lagna × 12 signs) of bindus/rekhas for any planet.
- Allows developers to build detailed visual Ashtakavarga grids showing exactly which planet contributed points to which house.

#### Usage Example:
```dart
final prastara = jyotish.calculatePrastaraAshtakavarga(chart, Planet.jupiter);
// Get contribution of Sun (row 0) to Aries (col 0)
final contributed = prastara.grid[0 * 12 + 0] == 1;
print('Sun contributed to Jupiter in Aries: $contributed');
```

### 4. Special Mathematical Lagnas
Computes precise time-proportionate and mathematical Lagna (ascendant) points used in Jaimini and Parashari systems:
- **Hora Lagna (HL)**: Used for evaluating financial prosperity, assets, and Jaimini longevity.
- **Ghati Lagna (GL)**: Used for evaluating power, fame, authority, and public status.
- **Sree Lagna (SL)**: Calculated based on the precise nakshatra fraction of the Moon, representing the point of Lakshmi (prosperity).

#### Usage Example:
```dart
final specialLagnas = jyotish.calculateSpecialLagnas(chart, sunriseDateTime);
print('Hora Lagna Degree: ${specialLagnas.horaLagna}');
print('Ghati Lagna Degree: ${specialLagnas.ghatiLagna}');
print('Sree Lagna Degree: ${specialLagnas.sreeLagna}');
```

### 5. Marriage Compatibility Suite API
A unified, zero-dependency endpoint that performs full Ashtakoota Milan (out of 36), evaluates Nadi/Bhakoot doshas (and their traditional cancellations), checks for boy/girl Manglik (Kuja) doshas along with all five standard BPHS/Phaladeepika cancellations (Pariharas), and outputs an exhaustive textual analysis.

#### Usage Example:
```dart
final report = jyotish.calculateCompatibilityReport(boyChart, girlChart);
print('Compatibility: ${report.totalScore}/36 (${report.compatibilityPercentage}%)');
print('Boy Manglik: ${report.boyManglik} (Cancellations: ${report.boyManglikCancellations})');
print('Girl Manglik: ${report.girlManglik} (Cancellations: ${report.girlManglikCancellations})');
print('Has Nadi Dosha: ${report.hasNadiDosha}');
print('Has Bhakoot Dosha: ${report.hasBhakootDosha}');
```

### 6. Native Moolatrikona Dignity Detection
Provides native detection for whether a planet resides within its specific Moolatrikona sign and degree ranges.
- Property: `bool get isMoolatrikona` on `VedicPlanetInfo`.

#### Usage Example:
```dart
final sunInfo = chart.getPlanet(Planet.sun);
if (sunInfo != null && sunInfo.isMoolatrikona) {
  print('Sun is in Moolatrikona!');
}
```

### 7. Vargottama & Neecha-Vargottama State Calculations
Detects when a planet occupies the same sign index in both the natal Rashi chart (D-1) and the Navamsa chart (D-9).
- Methods on `VedicChart`:
  - `bool isVargottama(Planet planet)`
  - `VargottamaStatus getVargottamaStatus(Planet planet)`

#### Usage Example:
```dart
final isVarg = chart.isVargottama(Planet.jupiter);
final status = chart.getVargottamaStatus(Planet.jupiter);
if (status == VargottamaStatus.ucchaVargottama) {
  print('Jupiter is in Exalted Vargottama state!');
}
```

### 8. Deep Exaltation & Debilitation Degrees (Param Uccha / Param Neecha)
Checks if a planet is placed close to its peak exaltation or debilitation degree coordinates.
- Methods on `VedicPlanetInfo`:
  - `bool isDeepExalted(double orb)`
  - `bool isDeepDebilitated(double orb)`

#### Usage Example:
```dart
final sunInfo = chart.getPlanet(Planet.sun);
// Check if Sun is within a 2-degree orb of peak exaltation (10° Aries)
if (sunInfo != null && sunInfo.isDeepExalted(2.0)) {
  print('Sun is in deep exaltation!');
}
```

### 9. Planet-Specific Combustion (Kopa) Ranges
Exposes the exact combustion threshold in degrees based on the planet's specific combustion rules and retrograde status.
- Property: `double? get combustionDistance` on `VedicPlanetInfo`.

#### Usage Example:
```dart
final mercuryInfo = chart.getPlanet(Planet.mercury);
if (mercuryInfo != null) {
  print('Mercury combustion limit: ${mercuryInfo.combustionDistance}°');
}
```

### 10. Simplified Compound Friendship (Panchadha Maitri) Queries
Allows direct querying of compound friendship relationship states without manually looking up or calculating natural/temporary matrices.
- Method on `VedicChart`: `CompoundRelationship getCompoundRelationship(Planet planetA, Planet planetB)`

#### Usage Example:
```dart
final friendship = chart.getCompoundRelationship(Planet.sun, Planet.saturn);
print('Relationship: ${friendship.displayName}'); // e.g. "Great Enemy"
```

### 11. Astrological House Classifications
Exposes boolean flags on individual house models to easily check house groups and properties (Kendra, Trikona, Dusthana, Upachaya).
- Model: `House` (aliased as `VedicHouse`).
- Properties:
  - `number`: House number (1-12)
  - `cusp`: Cusp degree (0-360)
  - `zodiacSign`: Sign name
  - `isKendra`
  - `isTrikona`
  - `isDusthana`
  - `isUpachaya`
- Access via `HouseSystem`: `List<House> get individualHouses` and `House getHouse(int number)`.

#### Usage Example:
```dart
final house5 = chart.houses.getHouse(5);
if (house5.isTrikona) {
  print('5th house is a Trikona (Trine) house.');
}
```
---

## New in v2.10.0 — Tree Shaking & Module Isolation

This update introduces high-performance modular imports for the `jyotish` library, dividing the API surface into independent barrel files (9 pure-Dart calculation barrels plus `widgets.dart` for Flutter UI). This prevents cross-module export leakage and allows Flutter bundlers to perform aggressive dead-code elimination (tree-shaking), reducing the size of production applications.

### 1. The 10 Independent Barrel Files

Instead of importing `package:jyotish/jyotish.dart`, consumers can micro-target their imports using the following module-specific entry points:

| Module / Entry Point | What it Exports | Primary Use Cases |
|---|---|---|
| `package:jyotish/core.dart` | `Jyotish` facade, `GeographicLocation`, `CalculationFlags`, `Planet`, `Rashi`, `AspectType`, exceptions, and base constants. | Essential models, initialization, and shared flags. |
| `package:jyotish/analysis.dart` | `VedicChartService`, `DivisionalChartService`, `AspectService`, `CompatibilityService`, `CareerAnalysisService`, `EventTimingService`, `SudarshanChakraService`, `ProgenyService`, `ChartStyle`, `VedicChartRenderer` (`toSVG`), and related result models. | Birth chart creation, SVG export, compatibility Guna Milan, aspects, career, and event timing prediction (pure Dart). |
| `package:jyotish/astronomy.dart` | `PlanetPosition`, `EphemerisService`, `EphemerisCache`, `PlanetVisibility`, `EclipseData`, `AstrologyTimeService`, `UdayaLagnaService`, `JyotishCompute`. | Coordinate conversions, high-precision Swiss Ephemeris data, rising sign periods, and background isolate execution. |
| `package:jyotish/muhurta.dart` | `MuhurtaService`, `HoraService`, `ChoghadiyaService`, `GowriPanchangamService`, `TarabalamInfo`/`ChandrabalamInfo`, `RitualService`, `VedicTime`. | Selecting auspicious times, planet-hours (Horas), daytime/nighttime Choghadiya, and ritual boundaries (pure Dart). |
| `package:jyotish/nadi.dart` | `NadiService`, `NadiInfo`, `NadiChart`, `NadiType`. | Nadi leaf predictions and astrological interpretations. |
| `package:jyotish/panchanga.dart` | `PanchangaService`, `MasaService`, `NakshatraInfo`, `MasaInfo`. | Accessing the 5 traditional limbs of time (Tithi, Nakshatra, Yoga, Karana, Vara) and lunar month schemes. |
| `package:jyotish/strength.dart` | `PlanetaryRelationshipService`, `StrengthAnalysisService`, `StrengthReportService`, `BhavaBalaService`, `BhavaChalitService`, `HouseStrengthService`, `GrahaAvasthaService`, `PanchangStrengthService`. | Shadbala (six-fold strength), Vimshopak Bala, Bhava Chalit, planetary friendships (Pancha Maitri), and planetary conditions (Avasthas). |
| `package:jyotish/systems.dart` | `DashaService`, `AshtakavargaService`, `KPService`, `VarshapalService`, `TajakaService`, `JaiminiService`, `PrashnaService`, `ArgalaService`, `ArudhaPadaService`, `ShadbalaService`. | Core astrological system engines: all Dasha systems (Vimshottari, Yogini, Chara, Narayana, Ashtottari, Kalachakra), Ashtakavarga reductions, Krishnamurti Paddhati (KP) 249 sub-lords, annual charts (Varshapal), Jaimini, Prashna, Arudha Padas, and Argalas. |
| `package:jyotish/transit.dart` | `TransitService`, `SpecialTransitService` (Sade Sati, Dhaiya, Panchak), `GocharaVedhaService`, `SarvatobhadraService`. | Live transit positions, transit-event prediction, Sade Sati calculations, and transit obstructions (Vedha & Sarvatobhadra). |
| `package:jyotish/widgets.dart` | `VedicChartView`, `SouthIndianChartPainter`, `NorthIndianChartPainter`, `VedicDigitalClock`, `VedicAnalogClock`, `VedicClockController`. | Flutter UI widgets and `CustomPainter`s (isolated from pure-Dart calculation barrels). |

### 2. Module Isolation and Safety
- All internal helper functions and sub-service implementation details are kept private under the `lib/src/` folder.
- Entry points strictly export public API components. For example, `transit.dart` explicitly hides internal helper types such as `VedhaSeverity` from `sarvatobhadra.dart` to prevent import pollution.
- Enforced at compile time and covered by tests.

### 3. Verification Test Suite
- A new dedicated test file `test/tree_shaking_test.dart` has been added with **119 comprehensive unit tests**.
- Tests verify:
  - Export counts per barrel file to prevent accidental additions.
  - Strict module isolation (e.g., verifying that the `core` module does not leak `MuhurtaService`, and the `astronomy` module does not leak `DashaService`).
  - Selective import usage patterns to ensure consumers can use single modules independently in isolation.
  - Full library completeness (ensuring the main `jyotish.dart` continues to export all public features for backward compatibility).

### Import Example Comparison

**Before (Heavy, All-in-One):**
```dart
import 'package:jyotish/jyotish.dart';

void main() async {
  final jyotish = Jyotish();
  await jyotish.initialize();
  // Imports everything, including unused Nadi, Tajaka, and Varshapal services
}
```

**After (Micro-targeted, Optimized):**
```dart
import 'package:jyotish/core.dart';
import 'package:jyotish/panchanga.dart';

void main() async {
  final jyotish = Jyotish();
  await jyotish.initialize();
  
  final location = GeographicLocation(latitude: 28.6139, longitude: 77.2090);
  final panchanga = await jyotish.panchanga.calculatePanchanga(
    dateTime: DateTime.now(),
    location: location,
  );
  // Only the core and panchanga binaries are compiled, allowing unused systems to be tree-shaken!
}
```

---

## New in v2.9.0 & v2.9.1 — JSON, Sanskrit, Jaimini, and Julian Day

This sequence of releases introduces native cross-isolate support, deeper traditional Sanskrit integration, Jaimini calculations, and essential utility wrappers.

### 1. High-Precision Julian Day Conversion (v2.9.1)
- **Helper Method**: `dateTimeToJulianDay(DateTime, {String? timezoneId})` is exposed as a public method directly on `EphemerisService`.
- **Purpose**: Allows external consumers to convert timezone-aware Dart `DateTime` objects to high-precision Julian Day floats, bypassing the need for low-level internal conversions.

### 2. Full JSON Serialization (v2.9.0)
- Natively added `toJson()` and `fromJson()` support across core data models:
  - `VedicChart`, `HouseSystem`, `VedicPlanetInfo`, `KetuPosition`, and `PlanetPosition`.
- **Purpose**: Enables seamless data sharing across Flutter isolates (essential for multi-threaded batch calculations) and makes local caching/persistence extremely straightforward.

### 3. Sanskrit (IAST) Localization (v2.9.0)
To support traditional representations:
- `Planet` enum now contains a `sanskritName` getter (e.g., returns `Sūrya` for Sun, `Candra` for Moon).
- `HouseSystem` now includes `ascendantSignSanskrit` representing the ascendant's IAST name.
- `PlanetPosition` includes `nakshatraSanskrit` returning the high-precision nakshatra IAST name (e.g., `Āśleṣā` instead of Ashlesha).

### 4. Advanced Jaimini Systems (v2.9.0)
- **Jaimini Chara Karakas**: Fixed calculation of Jaimini Karakas (`getCharaKarakas()`) to fully support the traditional 7 or 8-Karaka ranking system (Atmakaraka, Amatyakaraka, Bhratrukaraka, etc.), defaulting to the classic 8-Karaka scheme.
- **Chara Dasha Antardashas**: Fixed a bug where the `levels` parameter was ignored. Chara Dasha calculations now recursively traverse down to the requested sub-period depth (Mahadashas and Antardashas).

---

## New in v2.7.0 — Performance & Modernization

This update focuses on architectural improvements to support high-concurrency Flutter apps and computationally intensive astrology reports.

### 1. Thread-Safe Swiss Ephemeris
The Swiss Ephemeris C-library uses global state for certain calculations (like Ayanamsa). In previous versions, concurrent async calls could occasionally lead to race conditions.
- **Solution**: `EphemerisService` now implements internal synchronization using `package:synchronized`.
- **Benefit**: Consistent, reliable results even when multiple charts or transit windows are calculated simultaneously.

### 2. Intelligent Memoization
Calculating Divisional Charts (Vargas) is the most expensive operation in the library. Many systems (like Vimsopaka Bala) recalculate these repeatedly.
- **Solution**: `DivisionalChartService` now features an instance-level `HashMap` cache.
- **Smart Keys**: The cache key is automatically derived from the chart's identity (time, location, ayanamsa) and a hash of planetary longitudes, ensuring that manual chart modifications (e.g., in unit tests) are correctly handled.

### 3. Background Isolate Support
Calculation of `Vimsopaka Bala` involves deriving 6+ divisional charts per planet, which can cause UI frame drops if done on the main thread.
- **API**: `getVimsopakaBalaAsync(VedicChart)` and `JyotishCompute.run(() async { ... })` offload heavy workloads to a serialized, persistent background worker isolate (preventing concurrent Swiss Ephemeris C-state corruption and avoiding repeated isolate spawn overhead). Call `JyotishCompute.dispose()` to shut down the worker when no longer needed.

### 4. Structured Logging
The library now uses `package:logging` instead of direct `dart:developer` calls.
- **Benefit**: Developers can now attach listeners to `Logger('jyotish')` to redirect logs to Sentry, Crashlytics, or custom local storage.

---

## New in v2.6.0 — High-Precision Eclipse Reporting

This release introduces professional-grade eclipse reporting using Swiss Ephemeris' native FFI bindings, providing all 7 major contact times and local observer visibility details.

### Expanded `EclipseData`

The `EclipseData` model now provides granular phase transitions for lunar eclipses:

- **P1**: Penumbral Start
- **U1**: Umbral Start (Partial begin)
- **U2**: Total Start
- **U3**: Total End
- **U4**: Umbral End (Partial end)
- **P4**: Penumbral End

### Local Visibility Window

Observers often want to know if an eclipse is visible from their specific location. The library now automatically calculates:
- `moonrise` / `moonset`: Calculated for the eclipse search date.
- `localStartTime`: The later of U1 and moonrise.
- `localEndTime`: The earlier of U4 and moonset.
- `localDuration`: The actual visible duration for the observer.

### Location-Aware Sutak

Traditional religious timings (Sutak) are now anchored to `localStartTime` instead of the global astronomical U1. This ensures that if the Moon rises *after* the eclipse has already begun globally, the Sutak period correctly shifts relative to the visibility at the observer's location.

### `getRiseSet` precision

The `getRiseSet` method now includes `searchFromExactTime`. Setting this to `true` allows finding the sequence of events (e.g., finding the moonset that occurs *after* a specific moonrise), which is crucial for across-midnight events.

---

## Error Handling

The library throws `JyotishException` for errors:

```dart
try {
  final chart = await jyotish.calculateVedicChart(...);
} on InitializationException catch (e) {
  // Library not initialized
} on CalculationException catch (e) {
  // Calculation failed
} on PolarRegionException catch (e) {
  // Latitude too high for Placidus/Koch house systems
} on AyanamsaMismatchException catch (e) {
  // Base chart Ayanamsa incompatible with requested divisional chart
} on ValidationException catch (e) {
  // Invalid inputs
} on JyotishException catch (e) {
  // General error
}
```

---

## Best Practices

1. **Always initialize before use**: Call `jyotish.initialize()` before any calculations
2. **Dispose when done**: Call `jyotish.dispose()` to free resources
3. **Use timezone**: Include timezone in `GeographicLocation` for accurate historical calculations
4. **Prefer Jyotish class**: Use the main `Jyotish` class instead of individual services for simpler code
5. **Cache charts**: Reuse `VedicChart` objects for multiple calculations (aspects, dashas, etc.)

---

*Generated for Jyotish Flutter Library (SV-stark Fork)*


---



### ShodhyaStrength

| Value | Description |
|---|---|
| `veryStrong` | Very Strong |
| `strong` | Strong |
| `moderate` | Moderate |
| `weak` | Weak |
| `veryWeak` | Very Weak |

---

### VedhaSeverity

| Value | Description |
|---|---|
| `none` | None |
| `mild` | Mild |
| `moderate` | Moderate |
| `severe` | Severe |

---

### JyotishSystems Facade (`jyotish.systems`)

Access all specialized domain services directly via the `systems` getter on the initialized `Jyotish` singleton:

```dart
final jyotish = Jyotish();
await jyotish.initialize();

// Access specialized services directly:
final dashaService = jyotish.systems.dasha;
final kpService = jyotish.systems.kp;
final shadbalaService = jyotish.systems.shadbala;
final doshaService = jyotish.systems.dosha;
final yogaService = jyotish.systems.yoga;
final grahaYuddha = jyotish.systems.grahaYuddha;
final gocharaVedha = jyotish.systems.gocharaVedha;
final ashtakavarga = jyotish.systems.ashtakavarga;
final varshapal = jyotish.systems.varshapal;
final jaimini = jyotish.systems.jaimini;
final sarvatobhadra = jyotish.systems.sarvatobhadra;
final nadi = jyotish.systems.nadi;
```

| Getter | Type | Description |
|---|---|---|
| `jyotish.systems.dasha` | `DashaService` | Vimshottari, Yogini, Ashtottari, and Kalachakra dasha calculation |
| `jyotish.systems.kp` | `KPService` | Krishnamurti Padhdhati Sub-Lords, Sub-Sub-Lords, and ABCD significators |
| `jyotish.systems.shadbala` | `ShadbalaService` | Complete 6-fold Shadbala & Bhava Bala strength calculation |
| `jyotish.systems.dosha` | `DoshaService` | Comprehensive natal dosha engine (Kala Sarpa, Manglik, Pitru, Guru Chandala, etc.) |
| `jyotish.systems.yoga` | `YogaService` | 280+ Raja, Dhana, Nabhasa, and Parivartana yoga detection engine |
| `jyotish.systems.grahaYuddha` | `GrahaYuddhaService` | Planetary war conjunction detection, magnitude, and declination winner evaluation |
| `jyotish.systems.gocharaVedha` | `GocharaVedhaService` | Classical Gochara Vedha house pairs & Vipareeta Vedha non-obstruction rules |
| `jyotish.systems.ashtakavarga` | `AshtakavargaService` | BAV/SAV grids, classical BPHS Ekadhipatya & Trikona Shodhana reductions |
| `jyotish.systems.varshapal` | `VarshapalService` | Tajika solar return chart, Muntha, Varsha Lord, Sahams, and Patyayini/Mudda dashas |
| `jyotish.systems.jaimini` | `JaiminiService` | 7 & 8 Chara Karakas, Atmakaraka, Karakamsa, and Arudha Pada evaluations |
| `jyotish.systems.sarvatobhadra` | `SarvatobhadraService` | 81-square Sarvatobhadra transit vedha analysis |
| `jyotish.systems.nadi` | `NadiService` | Nadi amsha lookup and interactions (150 nadis per sign) |
| `jyotish.systems.progeny` | `ProgenyService` | Kshetra/Beeja Sphuta and Saptamsha D7 child analysis |
| `jyotish.systems.careerAnalysis` | `CareerAnalysisService` | Dashamsha D10 career strength and vocational indicators |
| `jyotish.systems.compatibility` | `CompatibilityService` | 36 Guna Milan, Ashtakoota, and Manglik matching |
| `jyotish.systems.muhurta` | `MuhurtaService` | Auspicious time selection, Hora, Choghadiya, and inauspicious periods |
| `jyotish.systems.muhurtaScoring` | `MuhurtaScoringService` | 0-100% composite muhurta scoring engine |
| `jyotish.systems.panchanga` | `PanchangaService` | Tithi, Nakshatra, Yoga, Karana, and Vara astronomical calculations |
| `jyotish.systems.ephemeris` | `EphemerisService` | Direct high-precision Swiss Ephemeris calculation engine |
| `jyotish.systems.eclipse` | `EclipseService` | Global and local solar/lunar eclipse predictions |

---

### MuhurtaService (Extended)

In addition to Hora, Choghadiya, Rahukalam, Yamagandam, Gulikalam, and Varjyam, `MuhurtaService` provides:

| Method | Returns | Description |
|--------|---------|-------------|
| `calculateDurmuhurtam({date, sunrise, sunset})` | `List<TimePeriod>` | Inauspicious 1/15th-daytime Muhurta windows per Vedic weekday (used by `getInauspiciousPeriods`) |
| `calculateAmritKalam({nakshatra, nakshatraStart, nakshatraEnd})` | `TimePeriod?` | Auspicious 4-Ghati window within a Nakshatra |
| `calculatePanchakaRahita({tithiNumber, weekday, nakshatraNumber, lagnaRashiIndex})` | `PanchakaResult` | 5-fold Panchaka evaluation (`shubha`, `mrityu`, `agni`, `raja`, `chora`, `roga`) |

### Panchanga & Regional Calendars (Extended)

| Symbol | Returns | Description |
|--------|---------|-------------|
| `PanchangaService.getTithiOccurrenceType({date, location})` | `Future<TithiOccurrenceType>` | Classifies sunrise Tithi as `normal`, `adhika` (repeated), or `kshaya` (omitted) |
| `MasaInfo.getSolarMonthName(rashiIndex, {calendar})` | `String` | Solar month name in `RegionalSolarCalendar` (`sanskrit`, `tamil`, `bengali`, `malayalam`) |
| `HouseSystemType` | `enum` | Typed Swiss Ephemeris house system codes (`wholeSign`, `placidus`, `equal`, `porphyrius`, `koch`, `regiomontanus`, `campanus`, `vehlow`) |

### UpagrahaService & Special Points (`jyotish.upagrahas`)

Toggle via `includeUpagrahas: true` on `calculateVedicChart` / `calculateNatalChart` (populates `chart.upagrahas`), or call `jyotish.calculateUpagrahas(chart)` / `jyotish.upagrahas.calculateUpagrahas(chart)`:

| Member / Type | Description |
|---------------|-------------|
| `UpagrahaType` | 5 Aprakasha (`dhooma`, `vyatipata`, `parivesha`, `indrachapa`, `upaketu`) + 6 time-based (`gulika`, `mandi`, `kaala`, `mrityu`, `arthaPrahara`, `yamaghantaka`) |
| `UpagrahaResult.upagrahas` | `Map<UpagrahaType, UpagrahaInfo>` with longitude, rashi, house, nakshatra, pada |
| `UpagrahaResult.specialPoints` | `SpecialPoints`: `bhriguBindu`, `yogiSphuta`, `yogiPlanet`, `avayogiSphuta`, `avayogiPlanet`, `sahayogiPlanet`, `beejaSphuta`, `kshetraSphuta` |

### PanchaPakshiService (`jyotish.panchaPakshi`)

| Method | Returns | Description |
|--------|---------|-------------|
| `getBirthBird({required nakshatraNumber, required paksha})` | `PakshiBird` | Natal birth bird (`vulture`, `owl`, `crow`, `cock`, `peacock`) |
| `calculateSchedule({required dateTime, required location, required birthBird})` | `Future<PanchaPakshiSchedule>` | Full 24h (10 Yamas) schedule with `currentYama` |
| `getCurrentActivity({required dateTime, required location, required birthBird})` | `Future<PakshiYama>` | Active Yama and bird activity (`ruling`, `eating`, `walking`, `sleeping`, `dying`) |

### VrathaService (`jyotish.vratha`)

| Method | Returns | Description |
|--------|---------|-------------|
| `getNextSankranti({required startDate, required location, ayanamsa?})` | `Future<SankrantiInfo>` | Next sidereal solar ingress timestamp (~1s precision) |
| `getSankrantisInRange({required startDate, required endDate, required location, ayanamsa?})` | `Future<List<SankrantiInfo>>` | All solar Sankrantis in range |
| `getVrathasInRange({required startDate, required endDate, required location, types?, ayanamsa?})` | `Future<List<VrathaOccurrence>>` | Ekadashi, Pradosham, Sankashti/Vinayaka Chaturthi, Amavasya, Purnima, Masa Shivaratri, Durgashtami, Sankranti |
| `getEkadashis` / `getPradoshams` / `getSankashtiChaturthis` / `getAmavasyas` / `getPurnimas` | `Future<List<VrathaOccurrence>>` | Filtered Vratha queries for a date range |

### Extended Day Panchang, Calendar Epochs & Ritual/Strength (`Jyotish` & Services)

All methods below are exposed directly on `Jyotish` as well as their underlying services (`jyotish.panchanga`, `jyotish.masa`, `jyotish.muhurta`, `jyotish.ritual`, `jyotish.panchangStrength`):

| Method | Returns | Description |
|--------|---------|-------------|
| `getCalendarEpochs({required dateTime, required location})` | `Future<CalendarEpochs>` | Kaliyuga year, Kali Ahargana, JD, MJD, Rata Die, Julian date, National Civil & Nirayana dates, Lahiri Ayanamsha |
| `getDrikRitu({required dateTime, required location})` | `Future<Ritu>` | Tropical solar Ritu (complementing lunar `getRitu`) |
| `getVedicAyana({required dateTime, required location})` | `Future<Ayana>` | Sidereal Ayana (complementing tropical `getAyana`) |
| `getMantriMandala({required gregorianYear, required location})` | `Future<MantriMandala>` | 10-lord Vikram Samvat cabinet (`raja`, `mantri`, `sasyadhipati`, `dhanadhipati`, `rasadhipati`, `senadhipati`, `dhanyadhipati`, `meghadhipati`, `nirasadhipati`, `phaladhipati`) |
| `calculateDayNightMetrics({required date, required location})` | `Future<DayNightMetrics>` | Dinamana, Ratrimana, Madhyahna, sunrise, sunset, nextSunrise |
| `calculateVijayaMuhurta` / `calculateGodhuliMuhurta` / `calculatePratahSandhya` / `calculateSayahnaSandhya` / `calculateNishitaMuhurta` | `Future<PanchangaTimePeriod>` | Daily auspicious & twilight Muhurta windows |
| `getKaranaEndTime` / `getKaranaJunction` | `Future<DateTime>` | Exact Karana end/junction timestamp (1–60) |
| `getDailyTithiTransitions` / `getDailyKaranaTransitions` / `getDailyNakshatraTransitions` / `getDailyNakshatraPadaTransitions` / `getDailyYogaTransitions` / `getDailySuryaNakshatraTransitions` | `Future<List<PanchangaTransition<T>>>` | Full sunrise-to-next-sunrise transition schedules |
| `calculateSpecialYogas(..., sunNakshatraPeriods?, lagnaPeriods?)` | `List<SpecialYoga>` | Detects Sarvartha Siddhi, Amrit Siddhi, Guru/Ravi Pushya, Dwi/Tri Pushkar, `raviYoga`, `jwalamukhi`, `maitreya`, and `gajachchhaya` |
| `calculateAadalVidaalYogas({required sunNakshatra28Periods, required moonNakshatra28Periods})` | `List<AadalVidaalYogaPeriod>` | Aadal & Vidaal Yoga windows (`AadalVidaalYogaType`) |
| `calculateBaana({required tithiNumber, required weekday, required nakshatraNumber, required lagnaRashiIndex})` | `BaanaInfo` | Pancha-baana evaluation (`BaanaType`: `mrityu`, `agni`, `nripa`, `chora`, `roga`, `shubha`) |
| `calculateMonthlyPanchaka({required moonLongitude, required weekday})` | `MonthlyPanchakaInfo` | 5-day Moon-in-Aquarius/Pisces Panchaka check |
| `isVinchhudo({required moonLongitude})` / `isGandaMoolaNakshatra({required nakshatraNumber})` | `bool` | Daily Vinchhudo (Vrishchika Moon) and Ganda Moola Nakshatra checks |
| `getAnandadiYoga({required weekday, required nakshatra28Index})` | `AnandadiYogaInfo` | 28-fold Anandadi Yoga (`RitualService.toNakshatra28Index` helper available) |
| `getTamilYoga({required weekday, required nakshatraNumber})` | `TamilYogaType` | Tamil Yoga (`amrita`, `siddha`, `marana`) |
| `getJeevanama` / `getNetrama` | `JeevanamaLevel` / `NetramaLevel` | Vitality (`full`, `half`, `lifeless`) & vision (`twoEyes`, `oneEye`, `blind`) indices |
| `getBhadravasa({required moonRashiIndex, isVishtiKarana = true})` | `BhadravasaLocation` | Bhadra residence (`prithvi`, `swarga`, `patala`, `none`) |
| `getNakshatraShool({required nakshatraNumber})` | `NakshatraShoolInfo` | Nakshatra travel-restriction direction (`East`/`South`/`West`/`North`) |
| `calculateAshtamaChandra({required currentMoonNakshatra})` | `AshtamaChandraInfo` | Affected Rashi and exact `AshtamaChandraPadaRange` list |
| `getDishashool` / `getRahuVasa` / `getChandraVasa` | `DishashoolInfo` / `RahuVasaInfo` / `ChandraVasaInfo` | Travel & directional Vasa/Shool checks exposed directly on `Jyotish` |
| `calculatePanchakaRahita` / `calculateVarjyam` / `calculateAmritKalam` / `calculateDurmuhurtam` | `PanchakaResult` / `TimePeriod?` / `List<TimePeriod>` | Muhurta helpers exposed directly on `Jyotish` (`calculateMuhurta` & `getInauspiciousPeriods` also populate `varjyam` when `nakshatraPeriods` is supplied) |
| `getTithiOccurrenceType({required date, required location})` | `Future<TithiOccurrenceType>` | Classifies Normal, Adhika, or Kshaya Tithi directly on `Jyotish` |
| `getSamvatsaraTransition({required gregorianYear})` | `SamvatsaraTransition` | Barhaspatya 60-year Samvatsara transition timestamp |
| `getHomahutiDeity({required weekday, required nakshatraNumber})` | `Planet` | Presiding Homahuti deity (Agni Chakra) |
| `calculateSuryaBaana({required sunLongitude})` | `BaanaInfo` | Sun-degree-in-sign Baana (`roga`, `agni`, `mrityu`, `chora`, `nripa`, `shubha`) |
| `getGoodTarabalamNakshatras({required currentMoonNakshatra})` | `List<int>` | All 1-based birth Nakshatras (1–27) with auspicious Tarabalam |
| `getDailySuryaPadaTransitions({required date, required location})` | `Future<List<PanchangaTransition<NakshatraInfo>>>` | Surya Nakshatra Pada transitions (`3°20'` steps) |
| `getDailyPanchakaRahitaSchedule({required date, required location})` | `Future<List<PanchakaRahitaPeriod>>` | Full sunrise-to-sunrise Panchaka Rahita Muhurta timeline |
| `calculateAvakahadaChakra({required chart, required dateTime, required location, required sunrise})` | `AvakahadaChakra` | Paya, Varna, Yoni, Gana, Vashya, Nadi, Ishtakaal, LMT, Obliquity, Sidereal Time |
| `getIshtaDevata({required rashiChart, required navamsaChart})` | `IshtaDevataResult` | Jaimini Ishta Devata from 12th from Karakamsha |
| `getLifetimeSadeSatiReport({required natalChart, required location, years = 100})` | `Future<List<LifetimeSaturnTransitEntry>>` | Chronological 100-year Sade Sati & Chhoti Panoti table |
| `calculateWesternAspects(chart)` / `calculateCuspAspects({required chart, required cusps})` | `List<WesternAspectInfo>` / `List<WesternCuspAspect>` | 10 Western aspects (incl. minor) with weights, orbs, applying/separating, and Bhava/KP cusp aspects |
| `analyzeLalKitab({required chart, required birthDate, targetAge?})` | `LalKitabReport` | Lal Kitab Kundli, Teva types, 9 Rinas, 35-year Dasha, and Varshaphal + 12 monthly charts |
| `calculateLalKitabDasha({required birthDate, cycles = 3})` | `List<LalKitabMahadasha>` | 35-year Lal Kitab Mahadasha & Antardasha schedule |
| `calculateLalKitabVarshaphal({required natalHouses, required age})` | `LalKitabVarshaphalChart` | Lal Kitab annual house progression & 12 monthly charts |
| `calculateGhaatAndAnukool({required chart})` | `GhaatAndAnukoolReport` | Ghaat Chakra & Anukool Bindu (favourable points) |
| `calculateNumerology({required name, required birthDate})` | `NumerologyReport` | Mulank, Bhagyank, Chaldean Namank, lucky numbers/dates/mantras |
| `calculateRemedies({required chart})` | `RemedialReport` | Life/Punya/Bhagya Stones, Jadi, Rudraksha, Yantra, Mantra, Charity |
| `calculateShubhGhadi({required chart, required vimshottariDasha, required category})` | `List<ShubhGhadiWindow>` | Marriage, Career, Business, House Construction Dasha scoring windows |

### Brihat Horoscope Parity APIs

```dart
// Avakahada Chakra & Natal Metadata
final avakahada = jyotish.calculateAvakahadaChakra(
  chart: d1Chart,
  dateTime: birthUtc,
  location: location,
  sunrise: sunrise,
  standardTimezoneOffsetHours: 5.5,
);

// Lal Kitab (Kundli, 35-year Dasha, 9 Rinas, Teva types, Annual + 12 Monthly Charts)
final lalKitab = jyotish.analyzeLalKitab(
  chart: d1Chart,
  birthDate: birthDate,
  targetAge: 26,
);

// Ghaat Chakra & Anukool Bindu, Numerology, Remedies, Shubh Ghadi
final ghaat = jyotish.calculateGhaatAndAnukool(chart: d1Chart);
final numerology = jyotish.calculateNumerology(name: 'Full Name', birthDate: birthDate);
final remedies = jyotish.calculateRemedies(chart: d1Chart);
final marriageWindows = jyotish.calculateShubhGhadi(
  chart: d1Chart,
  vimshottariDasha: dasha,
  category: ShubhGhadiCategory.marriage,
);

// Jaimini Ishta Devata, 100-year Sade Sati, Western & Cusp Aspects
final ishta = jyotish.getIshtaDevata(rashiChart: d1Chart, navamsaChart: d9Chart);
final sadeSati100 = await jyotish.getLifetimeSadeSatiReport(natalChart: d1Chart, location: location);
final westernAspects = jyotish.calculateWesternAspects(d1Chart);
final cuspAspects = jyotish.calculateCuspAspects(chart: d1Chart, cusps: d1Chart.houses.cusps);

// Tajika 27 Sahams & Varshapal Panchadhikari + Mudda Yogini Dasha
final tajaka = jyotish.tajaka.calculateTajakaEnhancements(annualChart: annualChart, natalChart: d1Chart, age: 26);
// varshapal.panchadhikari & varshapal.muddaYoginiDasha populated automatically
```

### ChartRenderer & VedicChartView

Pure-Dart vector SVG generation (`package:jyotish/analysis.dart`) and Flutter CustomPainter widgets (`package:jyotish/widgets.dart` or `package:jyotish/jyotish.dart`) for rendering North Indian (diamond) and South Indian (grid) Vedic charts.

```dart
// 1. Generate standalone SVG string (pure Dart — no Flutter dependency):
import 'package:jyotish/analysis.dart';

final svgString = chart.toSVG(
  style: ChartStyle.northIndian, // northIndian, southIndian, eastIndian, or circular
  width: 500,
  height: 500,
  darkTheme: true,
);

// 2. Or use the Flutter Widget directly in your UI tree:
import 'package:jyotish/widgets.dart';

VedicChartView(
  chart: chart,
  style: ChartStyle.northIndian, // or southIndian, eastIndian, circular
  darkTheme: true,
  size: const Size(350, 350),
)
```

---

### Pure-Dart Server Barrel & Ephemeris Provisioning (`package:jyotish/server.dart`)

Import `package:jyotish/server.dart` in headless Dart servers (Dart Frog, Shelf, Serverpod) or CLI tools with zero `package:flutter/*` dependencies:

```dart
import 'package:jyotish/server.dart';

final epheDir = await EphemerisLoader.ensureFromLoader(
  targetDirectory: './ephe',
  loadBytes: (name) => File('./assets/ephe/$name').readAsBytes(),
);

final jyotish = Jyotish();
await jyotish.initialize(ephemerisPath: epheDir);
```

- `EphemerisLoader.hasStandardFiles(dir)` — verifies `seas_18.se1`, `semo_18.se1`, `sepl_18.se1`
- `EphemerisLoader.ensureFromBytes(targetDirectory: ..., files: ...)` — writes `.se1` byte maps
- `EphemerisLoader.ensureFromLoader(targetDirectory: ..., loadBytes: ...)` — async loader helper

---

### Unified Kundali Snapshot & Batch Panchanga Range

- `Jyotish.calculateFullKundaliReport({required DateTime dateTime, required GeographicLocation location, String houseSystem = 'W', CalculationFlags? flags, List<DivisionalChartType> vargas = const [DivisionalChartType.d9, DivisionalChartType.d10]})` → `Future<FullKundaliReport>` with `.toJson()` bundling natal chart, vargas, Bhava Chalit, Panchanga, Shadbala, Ashtakavarga, Vimshottari Dasha, Yogas, Doshas, Upagrahas, and Special Lagnas.
- `Jyotish.calculatePanchangaRange({required DateTime startDate, required int days, required GeographicLocation location, int hour = 6, int minute = 0})` → `Future<List<Panchanga>>` (also on `PanchangaService.getPanchangaRange`).

---

### Kakshya Transits & Pushkara Detection

- `Jyotish.getKakshyaTransit({required VedicChart natalChart, required Planet transitPlanet, required double transitLongitude})` → `KakshyaTransitInfo` (`signIndex`, `kakshyaIndex` 0–7, `kakshyaLordName`, `hasBindu`, `startDegreeInSign`, `endDegreeInSign`, `signBindus`). Also on `AshtakavargaService.getKakshyaTransit`.
- `Jyotish.getPushkaraInfo(double longitude, {double bhagaOrbDegrees = 1.0})` → `PushkaraInfo` (`isPushkaraNavamsha`, `isPushkaraBhaga`, `isPushkara`, `pushkaraBhagaDegree`). Also on `DivisionalChartService.getPushkaraInfo`.

---

### Dashakoota, Papashamya, Ayurdaya & Conditional Dashas

- `CompatibilityService.calculateDashakoota(VedicChart boyChart, VedicChart girlChart)` → `DashakootaResult` (Dina, Gana, Mahendra, Stree Deergha, Yoni, Rashi, Rashyadhipati, Vashya, Rajju, Vedha, `matchedCount`, `rajjuDosha`, `vedhaDosha`, `isRecommended`).
- `CompatibilityService.calculatePapashamya(VedicChart boyChart, VedicChart girlChart)` → `PapashamyaResult` (`boyPoints`, `girlPoints`, `difference`, `isBalanced`).
- `AyurdayaService().calculate(VedicChart chart)` → `AyurdayaResult` (`pindayuYears`, `nisargayuYears`, `amsayuYears`, `averageYears`, `planetContributions`, `category`).
- `DashaService().calculateConditionalDasha({required VedicChart natalChart, required ConditionalDashaType type, int levels = 2, double yearLength = 365.25})` → `DashaResult` supporting `ConditionalDashaType.shodashottari` (116y), `dwadashottari` (112y), `panchottari` (105y), `shatabdika` (100y), and `chaturashitiSama` (84y).


