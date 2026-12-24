import 'package:jyotish/src/exceptions/jyotish_exception.dart';

import 'package:jyotish/src/models/aspect.dart';
import 'package:jyotish/src/systems/ashtakavarga.dart';
import 'package:jyotish/src/models/calculation_flags.dart';
import 'package:jyotish/src/systems/dasha.dart';
import 'package:jyotish/src/models/divisional_chart_type.dart';
import 'package:jyotish/src/models/full_kundali_report.dart';
import 'package:jyotish/src/models/geographic_location.dart';
import 'package:jyotish/src/systems/kp_calculations.dart';
import 'package:jyotish/src/panchanga/masa.dart';
import 'package:jyotish/src/muhurta/muhurta.dart';
import 'package:jyotish/src/panchanga/panchanga.dart';
import 'package:jyotish/src/panchanga/nakshatra.dart';
import 'package:jyotish/src/systems/arudha_pada.dart';
import 'package:jyotish/src/systems/argala.dart';
import 'package:jyotish/src/strength/bhava_bala.dart';
import 'package:jyotish/src/systems/jaimini.dart';
import 'package:jyotish/src/systems/prashna.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/muhurta/gowri_panchangam.dart';
import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/astronomy/planet_position.dart';
import 'package:jyotish/src/strength/relationship.dart';
import 'package:jyotish/src/transit/special_transits.dart';
import 'package:jyotish/src/transit/transit.dart';
import 'package:jyotish/src/analysis/sudarshan_chakra.dart';
import 'package:jyotish/src/models/vedic_chart.dart';
import 'package:jyotish/src/systems/varshapal.dart';
import 'package:jyotish/src/strength/house_strength.dart';
import 'package:jyotish/src/nadi/nadi.dart';
import 'package:jyotish/src/analysis/progeny.dart';
import 'package:jyotish/src/analysis/compatibility.dart';
import 'package:jyotish/src/analysis/yoga.dart';
import 'package:jyotish/src/analysis/yoga_service.dart';
import 'package:jyotish/src/analysis/dosha.dart';
import 'package:jyotish/src/analysis/dosha_service.dart';
import 'package:jyotish/src/strength/graha_avastha.dart';
import 'package:jyotish/src/strength/strength_report.dart';
import 'package:jyotish/src/analysis/event_timing.dart';
import 'package:jyotish/src/analysis/career_analysis.dart';
import 'package:jyotish/src/models/varga_configuration.dart';
import 'package:jyotish/src/models/graha_yuddha.dart';
import 'package:jyotish/src/analysis/graha_yuddha_service.dart';
import 'package:jyotish/src/models/prastara_result.dart';
import 'package:jyotish/src/models/special_lagnas.dart';
import 'package:jyotish/src/astronomy/special_lagnas_service.dart';
import 'package:jyotish/src/models/compatibility_report.dart';

import 'package:jyotish/src/transit/sarvatobhadra.dart';
import 'package:jyotish/src/systems/tajaka.dart';

import 'package:jyotish/src/analysis/aspect_service.dart';
import 'package:jyotish/src/systems/ashtakavarga_service.dart';
import 'package:jyotish/src/astronomy/astrology_time_service.dart';
import 'package:jyotish/src/systems/dasha_service.dart';
import 'package:jyotish/src/analysis/divisional_chart_service.dart';
import 'package:jyotish/src/astronomy/ephemeris_service.dart';
import 'package:jyotish/src/astronomy/eclipse_service.dart';
import 'package:jyotish/src/astronomy/upagraha_service.dart';
import 'package:jyotish/src/models/upagrahas.dart';
import 'package:jyotish/src/models/avakahada.dart';
import 'package:jyotish/src/astronomy/avakahada_service.dart';
import 'package:jyotish/src/systems/lal_kitab.dart';
import 'package:jyotish/src/systems/lal_kitab_service.dart';
import 'package:jyotish/src/analysis/ghaat_chakra_service.dart';
import 'package:jyotish/src/analysis/numerology_service.dart';
import 'package:jyotish/src/analysis/remedies_service.dart';
import 'package:jyotish/src/analysis/shubh_ghadi_service.dart';
import 'package:jyotish/src/muhurta/pancha_pakshi_service.dart';
import 'package:jyotish/src/panchanga/vratha_service.dart';
import 'package:jyotish/src/systems/kp_service.dart';
import 'package:jyotish/src/panchanga/masa_service.dart';
import 'package:jyotish/src/muhurta/muhurta_service.dart';
import 'package:jyotish/src/panchanga/panchanga_service.dart';
import 'package:jyotish/src/muhurta/hora_service.dart';
import 'package:jyotish/src/muhurta/choghadiya_service.dart';
import 'package:jyotish/src/muhurta/gowri_panchangam_service.dart';
import 'package:jyotish/src/systems/arudha_pada_service.dart';
import 'package:jyotish/src/systems/argala_service.dart';
import 'package:jyotish/src/strength/bhava_bala_service.dart';
import 'package:jyotish/src/systems/jaimini_service.dart';
import 'package:jyotish/src/systems/prashna_service.dart';
import 'package:jyotish/src/systems/shadbala_service.dart';
import 'package:jyotish/src/transit/special_transit_service.dart';
import 'package:jyotish/src/transit/transit_service.dart';
import 'package:jyotish/src/strength/house_strength_service.dart';
import 'package:jyotish/src/nadi/nadi_service.dart';
import 'package:jyotish/src/analysis/progeny_service.dart';
import 'package:jyotish/src/strength/bhava_chalit_service.dart';
import 'package:jyotish/src/analysis/compatibility_service.dart';
import 'package:jyotish/src/strength/planetary_relationship_service.dart';
import 'package:jyotish/src/analysis/sudarshan_chakra_service.dart';
import 'package:jyotish/src/analysis/vedic_chart_service.dart';
import 'package:jyotish/src/transit/gochara_vedha_service.dart';
import 'package:jyotish/src/strength/strength_analysis_service.dart';
import 'package:jyotish/src/systems/varshapal_service.dart';
import 'package:jyotish/src/strength/bhava_chalit.dart';
import 'package:jyotish/src/strength/graha_avastha_service.dart';
import 'package:jyotish/src/strength/strength_report_service.dart';
import 'package:jyotish/src/analysis/event_timing_service.dart';
import 'package:jyotish/src/analysis/career_analysis_service.dart';
import 'package:jyotish/src/transit/sarvatobhadra_service.dart';
import 'package:jyotish/src/systems/tajaka_service.dart';
import 'package:jyotish/src/strength/panchang_strength_service.dart';
import 'package:jyotish/src/astronomy/udaya_lagna_service.dart';
import 'package:jyotish/src/muhurta/ritual_service.dart';
import 'package:jyotish/src/muhurta/chandrabalam.dart';
import 'package:jyotish/src/muhurta/tarabalam.dart';
import 'package:jyotish/src/muhurta/ritual_elements.dart';
import 'package:jyotish/src/muhurta/muhurta_scoring_service.dart';

/// The main entry point for the Jyotish library.
///
/// This class provides a high-level API for calculating planetary positions,
/// aspects, transits, and dashas using Swiss Ephemeris.
///
/// Example:
/// ```dart
/// final jyotish = Jyotish();
/// await jyotish.initialize();
///
/// final position = await jyotish.getPlanetPosition(
///   planet: Planet.sun,
///   dateTime: DateTime.now(),
///   location: GeographicLocation(
///     latitude: 27.7172,
///     longitude: 85.3240,
///   ),
/// );
///
/// print('Sun longitude: ${position.longitude}');
/// ```
class Jyotish {
  /// Creates a new instance of Jyotish.
  ///
  /// Use [initialize] to set up the Swiss Ephemeris data path before
  /// performing calculations.
  Jyotish._();

  /// Gets the singleton instance of Jyotish.
  factory Jyotish() {
    _instance ??= Jyotish._();
    return _instance!;
  }
  static Jyotish? _instance;
  EphemerisService? _ephemerisService;
  VedicChartService? _vedicChartService;
  AspectService? _aspectService;
  TransitService? _transitService;
  DashaService? _dashaService;
  DivisionalChartService? _divisionalChartService;
  PanchangaService? _panchangaService;
  AshtakavargaService? _ashtakavargaService;
  KPService? _kpService;
  SpecialTransitService? _specialTransitService;
  MuhurtaService? _muhurtaService;
  MuhurtaScoringService? _muhurtaScoringService;
  ShadbalaService? _shadbalaService;
  MasaService? _masaService;
  SudarshanChakraService? _sudarshanChakraService;
  HoraService? _horaService;
  ChoghadiyaService? _choghadiyaService;
  GowriPanchangamService? _gowriPanchangamService;
  ArudhaPadaService? _arudhaPadaService;
  ArgalaService? _argalaService;
  BhavaBalaService? _bhavaBalaService;
  JaiminiService? _jaiminiService;
  PrashnaService? _prashnaService;
  GocharaVedhaService? _gocharaVedhaService;
  StrengthAnalysisService? _strengthAnalysisService;
  VarshapalService? _varshapalService;
  HouseStrengthService? _houseStrengthService;
  NadiService? _nadiService;
  ProgenyService? _progenyService;
  CompatibilityService? _compatibilityService;
  BhavaChalitService? _bhavaChalitService;
  PlanetaryRelationshipService? _planetaryRelationshipService;
  GrahaAvasthaService? _grahaAvasthaService;
  StrengthReportService? _strengthReportService;
  EventTimingService? _eventTimingService;
  CareerAnalysisService? _careerAnalysisService;
  SarvatobhadraService? _sarvatobhadraService;
  TajakaService? _tajakaService;
  PanchangStrengthService? _panchangStrengthService;
  UdayaLagnaService? _udayaLagnaService;
  RitualService? _ritualService;
  GrahaYuddhaService? _grahaYuddhaService;
  SpecialLagnasService? _specialLagnasService;
  EclipseService? _eclipseService;
  YogaService? _yogaService;
  DoshaService? _doshaService;
  UpagrahaService? _upagrahaService;
  PanchaPakshiService? _panchaPakshiService;
  VrathaService? _vrathaService;
  bool _isInitialized = false;

  /// Access point for specialized systems like Argala, Arudha Pada, etc.
  JyotishSystems get systems => JyotishSystems(this);

  /// Direct service getters
  EphemerisService get ephemeris => _ephemerisService!;
  EclipseService get eclipse => _eclipseService!;
  UpagrahaService get upagrahas => _upagrahaService!;
  PanchaPakshiService get panchaPakshi => _panchaPakshiService!;
  VrathaService get vratha => _vrathaService!;
  AspectService get aspect => _aspectService!;
  CareerAnalysisService get careerAnalysis => _careerAnalysisService!;
  CompatibilityService get compatibility => _compatibilityService!;
  DivisionalChartService get divisionalChart => _divisionalChartService!;
  DoshaService get dosha => _doshaService!;
  EventTimingService get eventTiming => _eventTimingService!;
  GrahaYuddhaService get grahaYuddha => _grahaYuddhaService!;
  ProgenyService get progeny => _progenyService!;
  SudarshanChakraService get sudarshanChakra => _sudarshanChakraService!;
  VedicChartService get vedicChart => _vedicChartService!;
  YogaService get yoga => _yogaService!;
  SpecialLagnasService get specialLagnas => _specialLagnasService!;
  UdayaLagnaService get udayaLagna => _udayaLagnaService!;
  ChoghadiyaService get choghadiya => _choghadiyaService!;
  GowriPanchangamService get gowriPanchangam => _gowriPanchangamService!;
  HoraService get hora => _horaService!;
  MuhurtaScoringService get muhurtaScoring => _muhurtaScoringService!;
  MuhurtaService get muhurta => _muhurtaService!;
  RitualService get ritual => _ritualService!;
  NadiService get nadi => _nadiService!;
  MasaService get masa => _masaService!;
  PanchangaService get panchanga => _panchangaService!;
  BhavaBalaService get bhavaBala => _bhavaBalaService!;
  BhavaChalitService get bhavaChalit => _bhavaChalitService!;
  GrahaAvasthaService get grahaAvastha => _grahaAvasthaService!;
  HouseStrengthService get houseStrength => _houseStrengthService!;
  PanchangStrengthService get panchangStrength => _panchangStrengthService!;
  PlanetaryRelationshipService get planetaryRelationship =>
      _planetaryRelationshipService!;
  StrengthAnalysisService get strengthAnalysis => _strengthAnalysisService!;
  StrengthReportService get strengthReport => _strengthReportService!;
  ArgalaService get argala => _argalaService!;
  ArudhaPadaService get arudhaPada => _arudhaPadaService!;
  AshtakavargaService get ashtakavarga => _ashtakavargaService!;
  DashaService get dasha => _dashaService!;
  JaiminiService get jaimini => _jaiminiService!;
  KPService get kp => _kpService!;
  PrashnaService get prashna => _prashnaService!;
  ShadbalaService get shadbala => _shadbalaService!;
  TajakaService get tajaka => _tajakaService!;
  VarshapalService get varshapal => _varshapalService!;
  GocharaVedhaService get gocharaVedha => _gocharaVedhaService!;
  SarvatobhadraService get sarvatobhadra => _sarvatobhadraService!;
  SpecialTransitService get specialTransit => _specialTransitService!;
  TransitService get transit => _transitService!;

  // ============================================================
  // ASTROLOGY TIME SERVICE — STATIC CONVENIENCE PROXIES
  // ============================================================

  /// Converts a local date/time to UTC using an IANA timezone ID.
  ///
  /// A convenience proxy for [AstrologyTimeService.localToUtc].
  /// No initialization required — this is a static utility.
  ///
  /// [localDt] - The local date and time to convert.
  /// [zoneId] - IANA timezone ID (e.g. `'Asia/Kolkata'`, `'America/New_York'`).
  ///
  /// Returns a [DateTime] in UTC.
  static DateTime localToUtc(DateTime localDt, String zoneId) =>
      AstrologyTimeService.localToUtc(localDt, zoneId);

  /// Returns the UTC offset for a specific timezone at a given date.
  ///
  /// A convenience proxy for [AstrologyTimeService.getOffset].
  /// No initialization required — this is a static utility.
  ///
  /// [date] - The date for which to determine the offset (accounts for DST).
  /// [zoneId] - IANA timezone ID (e.g. `'Asia/Kolkata'`).
  ///
  /// Returns a [Duration] representing the offset from UTC.
  static Duration getTimezoneOffset(DateTime date, String zoneId) =>
      AstrologyTimeService.getOffset(date, zoneId);

  /// All available IANA timezone IDs.
  ///
  /// A convenience proxy for [AstrologyTimeService.availableTimezones].
  /// No initialization required — this is a static utility.
  static List<String> get availableTimezones =>
      AstrologyTimeService.availableTimezones;

  /// Loads custom/updated timezone database bytes at runtime.
  ///
  /// A convenience proxy for [AstrologyTimeService.loadDatabase].
  /// No initialization required — this is a static utility.
  static void loadTimezoneDatabase(List<int> databaseBytes) =>
      AstrologyTimeService.loadDatabase(databaseBytes);

  /// Clears all calculation caches in the ephemeris service.
  void clearCache() {
    _ephemerisService?.clearCache();
  }

  /// Returns the Samvatsara year number (1-60, 1=Prabhava) for a given date.
  ///
  /// A convenience proxy for [VarshapalService.getCurrentVarshaNumber].
  /// No initialization required — this is a static utility.
  static int getCurrentVarshaNumber(DateTime date, {int? referenceYear}) =>
      VarshapalService.getCurrentVarshaNumber(
        date,
        referenceYear: referenceYear,
      );

  /// Initializes the Swiss Ephemeris library.
  ///
  /// [ephemerisPath] - Optional custom path to Swiss Ephemeris data files.
  /// If not provided, the library will look for data in the default locations.
  ///
  /// This method must be called before performing any calculations.
  ///
  /// Throws [JyotishException] if initialization fails.
  Future<void> initialize({String? ephemerisPath}) async {
    if (_isInitialized) {
      return;
    }

    try {
      AstrologyTimeService.initialize();
      _ephemerisService = EphemerisService();
      await _ephemerisService!.initialize(ephemerisPath: ephemerisPath);
      _vedicChartService = VedicChartService(_ephemerisService!);
      _divisionalChartService = DivisionalChartService();
      _aspectService = AspectService();
      _transitService = TransitService(_ephemerisService!);
      _dashaService = DashaService();
      _panchangaService = PanchangaService(_ephemerisService!);
      _ashtakavargaService = AshtakavargaService();
      _kpService = KPService(_ephemerisService!);
      _specialTransitService = SpecialTransitService(_ephemerisService!);
      _muhurtaService = MuhurtaService();
      _shadbalaService = ShadbalaService(_ephemerisService!);
      _masaService = MasaService(_ephemerisService!);
      _sudarshanChakraService = SudarshanChakraService();
      _horaService = HoraService(_ephemerisService!);
      _choghadiyaService = ChoghadiyaService(_ephemerisService!);
      _gowriPanchangamService = GowriPanchangamService(_ephemerisService!);
      _arudhaPadaService = ArudhaPadaService();
      _argalaService = ArgalaService();
      _bhavaBalaService = BhavaBalaService(_shadbalaService!);
      _jaiminiService = const JaiminiService();
      _prashnaService = PrashnaService(_ephemerisService!);
      _gocharaVedhaService = GocharaVedhaService();
      _strengthAnalysisService = StrengthAnalysisService();
      _varshapalService = VarshapalService(_ephemerisService!);
      _houseStrengthService = HouseStrengthService(_shadbalaService!);
      _nadiService = const NadiService();
      _progenyService = ProgenyService();
      _compatibilityService = CompatibilityService();
      _bhavaChalitService = BhavaChalitService();
      _planetaryRelationshipService = PlanetaryRelationshipService();
      _grahaAvasthaService = GrahaAvasthaService();
      _strengthReportService = StrengthReportService(
        shadbalaService: _shadbalaService!,
        houseStrengthService: _houseStrengthService!,
        grahaAvasthaService: _grahaAvasthaService!,
        strengthAnalysisService: _strengthAnalysisService!,
      );
      _eventTimingService = EventTimingService(
        dashaService: _dashaService!,
        gocharaVedhaService: _gocharaVedhaService!,
        ephemerisService: _ephemerisService!,
      );
      _careerAnalysisService = CareerAnalysisService();
      _sarvatobhadraService = const SarvatobhadraService();
      _tajakaService = const TajakaService();
      _panchangStrengthService = PanchangStrengthService();
      _muhurtaScoringService = MuhurtaScoringService(
        _panchangaService!,
        _panchangStrengthService!,
      );
      _udayaLagnaService = UdayaLagnaService(_ephemerisService!);
      _ritualService = RitualService();
      _grahaYuddhaService = const GrahaYuddhaService();
      _specialLagnasService = const SpecialLagnasService();
      _eclipseService = EclipseService(_ephemerisService!.bindings);
      _yogaService = const YogaService();
      _doshaService = const DoshaService();
      _upagrahaService = UpagrahaService(_ephemerisService!);
      _panchaPakshiService = PanchaPakshiService(
        _ephemerisService!,
        _panchangaService!,
      );
      _vrathaService = VrathaService(_ephemerisService!, _panchangaService!);
      _isInitialized = true;
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to initialize Jyotish: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Calculates the position of a planet at a given date, time, and location.
  ///
  /// [planet] - The planet to calculate the position for.
  /// [dateTime] - The date and time for the calculation.
  /// [location] - The geographic location for the calculation.
  /// [flags] - Optional calculation flags for customizing the calculation.
  ///
  /// Returns a [PlanetPosition] containing the calculated position data.
  ///
  /// Throws [JyotishException] if the library is not initialized or
  /// if the calculation fails.
  Future<PlanetPosition> getPlanetPosition({
    required Planet planet,
    required DateTime dateTime,
    required GeographicLocation location,
    CalculationFlags? flags,
  }) async {
    _ensureInitialized();

    try {
      return await _ephemerisService!.calculatePlanetPosition(
        planet: planet,
        dateTime: dateTime,
        location: location,
        flags: flags ?? CalculationFlags.defaultFlags(),
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate planet position: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Calculates positions for multiple planets at once.
  ///
  /// This is more efficient than calling [getPlanetPosition] multiple times.
  ///
  /// [planets] - List of planets to calculate positions for.
  /// [dateTime] - The date and time for the calculation.
  /// [location] - The geographic location for the calculation.
  /// [flags] - Optional calculation flags for customizing the calculation.
  ///
  /// Returns a Map of [Planet] to [PlanetPosition].
  ///
  /// Throws [JyotishException] if the library is not initialized or
  /// if any calculation fails.
  Future<Map<Planet, PlanetPosition>> getMultiplePlanetPositions({
    required List<Planet> planets,
    required DateTime dateTime,
    required GeographicLocation location,
    CalculationFlags? flags,
  }) async {
    _ensureInitialized();

    final Map<Planet, PlanetPosition> positions = {};

    for (final planet in planets) {
      positions[planet] = await getPlanetPosition(
        planet: planet,
        dateTime: dateTime,
        location: location,
        flags: flags,
      );
    }

    return positions;
  }

  /// Calculates positions for all major planets.
  ///
  /// This is a convenience method that calculates positions for:
  /// Sun, Moon, Mercury, Venus, Mars, Jupiter, Saturn, Uranus, Neptune, Pluto.
  ///
  /// [dateTime] - The date and time for the calculation.
  /// [location] - The geographic location for the calculation.
  /// [flags] - Optional calculation flags for customizing the calculation.
  ///
  /// Returns a Map of [Planet] to [PlanetPosition].
  Future<Map<Planet, PlanetPosition>> getAllPlanetPositions({
    required DateTime dateTime,
    required GeographicLocation location,
    CalculationFlags? flags,
  }) async {
    return getMultiplePlanetPositions(
      planets: Planet.majorPlanets,
      dateTime: dateTime,
      location: location,
      flags: flags,
    );
  }

  /// Calculates a complete Vedic astrology chart.
  ///
  /// This method provides comprehensive Vedic astrology data including:
  /// - All planetary positions in sidereal zodiac (Lahiri ayanamsa)
  /// - Rahu (North Node) and Ketu (South Node) positions
  /// - House placements for all planets
  /// - Planetary dignities (exaltation, debilitation, own sign, etc.)
  /// - Combustion status
  /// - Nakshatra and pada for all planets
  /// - Ascendant (Lagna) and house cusps
  ///
  /// [dateTime] - The date and time for the chart (usually birth time)
  /// [location] - The geographic location for the chart (usually birth place)
  /// [houseSystem] - House system to use (default: 'W' for Whole Sign)
  /// [includeOuterPlanets] - Include Uranus, Neptune, Pluto (default: false, not used in traditional Vedic astrology)
  ///
  /// Returns a [VedicChart] with complete chart information.
  ///
  /// Throws [JyotishException] if the library is not initialized or
  /// if the calculation fails.
  ///
  /// Example:
  /// ```dart
  /// final chart = await jyotish.calculateVedicChart(
  ///   dateTime: DateTime(1990, 5, 15, 14, 30),
  ///   location: GeographicLocation(latitude: 28.6139, longitude: 77.2090),
  /// );
  ///
  /// print('Ascendant: ${chart.ascendantSign}');
  /// print('Sun in house: ${chart.getPlanet(Planet.sun)?.house}');
  /// ```
  Future<VedicChart> calculateVedicChart({
    required DateTime dateTime,
    required GeographicLocation location,
    String houseSystem = 'W',
    bool includeOuterPlanets = false,
    bool includeUpagrahas = false,
    CalculationFlags? flags,
  }) async {
    _ensureInitialized();

    try {
      return await _vedicChartService!.calculateChart(
        dateTime: dateTime,
        location: location,
        houseSystem: houseSystem,
        includeOuterPlanets: includeOuterPlanets,
        includeUpagrahas: includeUpagrahas,
        flags: flags,
      );
    } catch (e) {
      // Re-throw JyotishException subclasses (e.g. PolarRegionException) without wrapping
      // so callers can catch the specific type.
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate Vedic chart: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Alias for [calculateVedicChart] to support legacy code.
  Future<VedicChart> calculateNatalChart({
    required DateTime dateTime,
    required GeographicLocation location,
    String houseSystem = 'W',
    bool includeOuterPlanets = false,
    bool includeUpagrahas = false,
    CalculationFlags? flags,
  }) async => calculateVedicChart(
    dateTime: dateTime,
    location: location,
    houseSystem: houseSystem,
    includeOuterPlanets: includeOuterPlanets,
    includeUpagrahas: includeUpagrahas,
    flags: flags,
  );

  /// Calculates all 11 Upagrahas and Special Points for an existing [chart].
  Future<UpagrahaResult> calculateUpagrahas(VedicChart chart) async {
    _ensureInitialized();
    return _upagrahaService!.calculateUpagrahas(chart);
  }

  // ============================================================
  // DIVISIONAL CHART CALCULATIONS
  // ============================================================

  /// Calculates a specific Divisional Chart (Varga) from a Rashi chart.
  ///
  /// [rashiChart] - The base Rashi chart (D1) calculated using [calculateVedicChart]
  /// [type] - The type of divisional chart to calculate (e.g. [DivisionalChartType.d9])
  ///
  /// Returns a new [VedicChart] representing the divisional chart.
  /// NOTE: The 'longitude' values in the returned chart are the PROJECTED longitudes
  /// into the 0-360 zodiac. For example, if a planet is in the middle of Aries in D9,
  /// its longitude will be around 15°.
  /// The [HouseSystem] in the returned chart is typically a Whole Sign system
  /// based on the D-Chart Ascendant.
  VedicChart getDivisionalChart({
    required VedicChart rashiChart,
    required DivisionalChartType type,
    VargaConfiguration? config,
  }) {
    // _ensureInitialized(); // Not needed for pure math
    _divisionalChartService ??= DivisionalChartService();
    return _divisionalChartService!.calculateDivisionalChart(
      rashiChart,
      type,
      config: config,
    );
  }

  // ============================================================
  // ADVANCED FEATURE WRAPPERS
  // ============================================================

  /// Checks for planetary war (Graha Yuddha) between true planets (Mars, Mercury, Jupiter, Venus, Saturn)
  /// conjunct within 1 degree in a chart.
  ///
  /// Returns [WarDetails] if a war is active, or null otherwise.
  WarDetails? checkGrahaYuddha(VedicChart chart) {
    _ensureInitialized();
    return _grahaYuddhaService!.checkGrahaYuddha(chart);
  }

  /// Calculates the flat 96-cell binary contribution matrix (8 rows of contributors x 12 signs)
  /// of bindus/rekhas for a target planet.
  ///
  /// Returns [PrastaraResult] containing the binary grid.
  PrastaraResult calculatePrastaraAshtakavarga(
    VedicChart chart,
    Planet planet,
  ) {
    _ensureInitialized();
    return _ashtakavargaService!.calculatePrastaraAshtakavarga(chart, planet);
  }

  /// Evaluates the 3°45' Kakshya transit of [transitPlanet] at
  /// [transitLongitude] against [natalChart]'s Prastara Ashtakavarga.
  KakshyaTransitInfo getKakshyaTransit({
    required VedicChart natalChart,
    required Planet transitPlanet,
    required double transitLongitude,
  }) {
    _ensureInitialized();
    return _ashtakavargaService!.getKakshyaTransit(
      natalChart: natalChart,
      transitPlanet: transitPlanet,
      transitLongitude: transitLongitude,
    );
  }

  /// Evaluates Pushkara Navamsha and Pushkara Bhaga for an ecliptic [longitude].
  PushkaraInfo getPushkaraInfo(
    double longitude, {
    double bhagaOrbDegrees = 1.0,
  }) {
    _ensureInitialized();
    return _divisionalChartService!.getPushkaraInfo(
      longitude,
      bhagaOrbDegrees: bhagaOrbDegrees,
    );
  }

  /// Calculates special time-proportionate and mathematical wealth and power lagnas
  /// (Hora Lagna, Ghati Lagna, and Sree Lagna).
  ///
  /// [sunLongitudeAtSunrise] optionally pins the anchor exactly; when omitted it
  /// is derived by rewinding the chart's Sun using its own `longitudeSpeed`.
  ///
  /// Returns [SpecialLagnas] containing the calculated degrees.
  SpecialLagnas calculateSpecialLagnas(
    VedicChart chart,
    DateTime sunrise, {
    double? sunLongitudeAtSunrise,
  }) {
    _ensureInitialized();
    return _specialLagnasService!.calculateSpecialLagnas(
      chart,
      sunrise,
      sunLongitudeAtSunrise: sunLongitudeAtSunrise,
    );
  }

  /// Generates a comprehensive Marriage Compatibility Report for two charts.
  /// Evaluates Ashtakoota Gunas, Nadi/Bhakoot doshas, Manglik status, and cancels/remedies.
  ///
  /// Returns a [CompatibilityReport] with unified details.
  CompatibilityReport calculateCompatibilityReport(
    VedicChart boyChart,
    VedicChart girlChart,
  ) {
    _ensureInitialized();
    return _compatibilityService!.calculateCompatibilityReport(
      boyChart,
      girlChart,
    );
  }

  // ============================================================
  // ASPECT CALCULATIONS
  // ============================================================

  /// Calculates all Vedic aspects between planets at a given time.
  ///
  /// Vedic aspects (Graha Drishti) include:
  /// - All planets aspect the 7th house (opposition)
  /// - Mars has special aspects on 4th and 8th houses
  /// - Jupiter has special aspects on 5th and 9th houses
  /// - Saturn has special aspects on 3rd and 10th houses
  ///
  /// [dateTime] - Date and time for the calculation
  /// [location] - Geographic location
  /// [config] - Optional aspect calculation configuration
  ///
  /// Returns a list of all aspects found.
  ///
  /// Example:
  /// ```dart
  /// final aspects = await jyotish.getAspects(
  ///   dateTime: DateTime.now(),
  ///   location: location,
  /// );
  /// for (final aspect in aspects) {
  ///   print(aspect.description);
  /// }
  /// ```
  Future<List<AspectInfo>> getAspects({
    required DateTime dateTime,
    required GeographicLocation location,
    AspectConfig config = AspectConfig.vedic,
  }) async {
    _ensureInitialized();

    try {
      final positions = await getMultiplePlanetPositions(
        planets: [...Planet.traditionalPlanets, Planet.meanNode, Planet.ketu],
        dateTime: dateTime,
        location: location,
      );

      return _aspectService!.calculateAspects(positions, config: config);
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate aspects: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets all aspects involving a specific planet.
  ///
  /// [planet] - The planet to get aspects for
  /// [dateTime] - Date and time for the calculation
  /// [location] - Geographic location
  ///
  /// Returns aspects where the planet is either aspecting or being aspected.
  Future<List<AspectInfo>> getAspectsForPlanet({
    required Planet planet,
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      final positions = await getMultiplePlanetPositions(
        planets: [...Planet.traditionalPlanets, Planet.meanNode, Planet.ketu],
        dateTime: dateTime,
        location: location,
      );

      return _aspectService!.getAspectsForPlanet(planet, positions);
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate aspects for planet: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Calculates aspects within a Vedic chart.
  ///
  /// [chart] - A previously calculated Vedic chart
  /// [config] - Optional aspect configuration
  ///
  /// Returns list of all aspects in the chart.
  List<AspectInfo> getChartAspects(
    VedicChart chart, {
    AspectConfig config = AspectConfig.vedic,
  }) {
    _ensureInitialized();

    final positions = Map<Planet, PlanetPosition>.from(
      chart.planets.map((k, v) => MapEntry(k, v.position)),
    );

    // Explicitly add nodes if they aren't in the main map
    if (config.includeNodes) {
      positions[Planet.meanNode] = chart.rahu.position;
      // Ketu is always opposite to Rahu
      positions[Planet.ketu] = PlanetPosition(
        planet: Planet.ketu,
        longitude: chart.ketu.longitude,
        latitude: chart.ketu.latitude,
        distance: chart.ketu.distance,
        longitudeSpeed: chart.ketu.longitudeSpeed,
        latitudeSpeed: -chart.rahu.position.latitudeSpeed,
        distanceSpeed: chart.rahu.position.distanceSpeed,
        dateTime: chart.dateTime,
      );
    }

    return _aspectService!.calculateAspects(positions, config: config);
  }

  // ============================================================
  // TRANSIT CALCULATIONS
  // ============================================================

  /// Calculates transit positions relative to a natal chart.
  ///
  /// [natalChart] - The birth chart to compare transits against
  /// [transitDateTime] - Date/time for transit positions (default: now)
  /// [location] - Geographic location for calculations
  ///
  /// Returns a map of planets to their transit information including
  /// which natal house they're transiting and aspects to natal planets.
  ///
  /// Example:
  /// ```dart
  /// final chart = await jyotish.calculateVedicChart(...);
  /// final transits = await jyotish.getTransitPositions(
  ///   natalChart: chart,
  ///   location: location,
  /// );
  /// print('Saturn transiting house ${transits[Planet.saturn]?.transitHouse}');
  /// ```
  Future<Map<Planet, TransitInfo>> getTransitPositions({
    required VedicChart natalChart,
    DateTime? transitDateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      return await _transitService!.calculateTransits(
        natalChart: natalChart,
        transitDateTime: transitDateTime ?? DateTime.now(),
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate transits: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Finds significant transit events within a date range.
  ///
  /// [natalChart] - The birth chart
  /// [startDate] - Start of the date range
  /// [endDate] - End of the date range
  /// [location] - Geographic location
  /// [planets] - Optional list of planets to track (default: all traditional + Rahu)
  ///
  /// Returns list of transit events sorted by date.
  ///
  /// Example:
  /// ```dart
  /// final events = await jyotish.getTransitEvents(
  ///   natalChart: chart,
  ///   startDate: DateTime.now(),
  ///   endDate: DateTime.now().add(Duration(days: 365)),
  ///   location: location,
  /// );
  /// for (final event in events) {
  ///   print('${event.exactDate}: ${event.description}');
  /// }
  /// ```
  Future<List<TransitEvent>> getTransitEvents({
    required VedicChart natalChart,
    required DateTime startDate,
    required DateTime endDate,
    required GeographicLocation location,
    List<Planet>? planets,
  }) async {
    _ensureInitialized();

    try {
      final config = TransitConfig(
        startDate: startDate,
        endDate: endDate,
        planets: planets,
      );

      return await _transitService!.findTransitEvents(
        natalChart: natalChart,
        config: config,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to find transit events: ${e.toString()}',
        originalError: e,
      );
    }
  }

  // ============================================================
  // DASHA CALCULATIONS
  // ============================================================

  /// Calculates Vimshottari Dasha from a birth chart.
  ///
  /// Vimshottari is the most commonly used dasha system in Vedic astrology,
  /// with a 120-year cycle based on the Moon's nakshatra at birth.
  ///
  /// [natalChart] - The birth chart (Moon's position is used)
  /// [levels] - Number of dasha levels to calculate:
  ///   - 1 = Mahadasha only
  ///   - 2 = Mahadasha + Antardasha
  ///   - 3 = Mahadasha + Antardasha + Pratyantardasha (default)
  /// [birthTimeUncertainty] - Uncertainty in birth time (minutes) for warning
  ///
  /// Returns complete Vimshottari dasha calculation.
  ///
  /// Example:
  /// ```dart
  /// final dasha = await jyotish.getVimshottariDasha(natalChart: chart);
  /// print('Current dasha: ${dasha.getCurrentPeriodString(DateTime.now())}');
  /// print('Birth nakshatra: ${dasha.birthNakshatra}');
  /// ```
  ///
  /// [yearLength] - Optional year length in days. Default is 365.25 (sidereal).
  /// Use 360.0 for traditional Savana year calculations.
  Future<DashaResult> getVimshottariDasha({
    required VedicChart natalChart,
    int levels = 3,
    int? birthTimeUncertainty,
    double yearLength = 365.25,
  }) async {
    _ensureInitialized();

    try {
      // Get Moon's position from the chart
      final moonInfo = natalChart.planets[Planet.moon];
      if (moonInfo == null) {
        throw JyotishException('Moon position not found in natal chart');
      }

      return _dashaService!.calculateVimshottariDasha(
        moonLongitude: moonInfo.position.longitude,
        birthDateTime: natalChart.dateTime,
        levels: levels,
        birthTimeUncertainty: birthTimeUncertainty,
        yearLength: yearLength,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate Vimshottari dasha: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Calculates Yogini Dasha from a birth chart.
  ///
  /// Yogini is an alternate dasha system with a 36-year cycle,
  /// using 8 yoginis instead of 9 planets.
  ///
  /// [natalChart] - The birth chart (Moon's position is used)
  /// [levels] - Number of dasha levels to calculate (1-3)
  /// [birthTimeUncertainty] - Uncertainty in birth time (minutes) for warning
  ///
  /// Returns complete Yogini dasha calculation.
  Future<DashaResult> getYoginiDasha({
    required VedicChart natalChart,
    int levels = 3,
    int? birthTimeUncertainty,
  }) async {
    _ensureInitialized();

    try {
      final moonInfo = natalChart.planets[Planet.moon];
      if (moonInfo == null) {
        throw JyotishException('Moon position not found in natal chart');
      }

      return _dashaService!.calculateYoginiDasha(
        moonLongitude: moonInfo.position.longitude,
        birthDateTime: natalChart.dateTime,
        levels: levels,
        birthTimeUncertainty: birthTimeUncertainty,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate Yogini dasha: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets the current dasha period at a specific date.
  ///
  /// [natalChart] - The birth chart
  /// [targetDate] - Date to find the current period for (default: now)
  /// [type] - Dasha system to use (default: Vimshottari)
  ///
  /// Returns list of active periods (mahadasha, antardasha, pratyantardasha).
  ///
  /// Example:
  /// ```dart
  /// final periods = await jyotish.getCurrentDasha(natalChart: chart);
  /// for (final period in periods) {
  ///   print('${period.levelName}: ${period.lord.displayName}');
  /// }
  /// ```
  Future<List<DashaPeriod>> getCurrentDasha({
    required VedicChart natalChart,
    DateTime? targetDate,
    DashaType type = DashaType.vimshottari,
  }) async {
    _ensureInitialized();

    try {
      final DashaResult result;
      if (type == DashaType.vimshottari) {
        result = await getVimshottariDasha(natalChart: natalChart);
      } else {
        result = await getYoginiDasha(natalChart: natalChart);
      }

      return result.getActivePeriodsAt(targetDate ?? DateTime.now());
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get current dasha: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Calculates Ashtottari Dasha.
  ///
  /// Ashtottari Dasha is a 108-year cycle system used in specific conditions.
  ///
  /// [natalChart] - The Vedic birth chart
  /// [scheme] - Calculation scheme (Ardra-adi or Krittika-adi)
  ///
  /// Returns [DashaResult] with Ashtottari periods.
  Future<DashaResult> getAshtottariDasha({
    required VedicChart natalChart,
    AshtottariScheme scheme = AshtottariScheme.ardraAdi,
    bool forceCalculation = false,
  }) async {
    _ensureInitialized();
    return _dashaService!.getAshtottariDasha(
      natalChart,
      scheme: scheme,
      forceCalculation: forceCalculation,
    );
  }

  /// Calculates Kalachakra Dasha.
  ///
  /// Kalachakra Dasha is known as the "Wheel of Time" dasha.
  ///
  /// [natalChart] - The Vedic birth chart
  ///
  /// Returns [DashaResult] with Kalachakra periods.
  Future<DashaResult> getKalachakraDasha({
    required VedicChart natalChart,
    int levels = 1,
  }) async {
    _ensureInitialized();
    return _dashaService!.getKalachakraDasha(natalChart, levels: levels);
  }

  // ============================================================
  // ASHTAKAVARGA CALCULATIONS
  // ============================================================

  /// Calculates Ashtakavarga and automatically applies all Shodhana reductions.
  ///
  /// This is a convenience method that performs the standard sequence:
  /// 1. Trikona Shodhana (Trine reduction)
  /// 2. Ekadhipati Shodhana (Reduction for same lordship)
  /// 3. Shodhya Pinda calculation
  AshtakavargaWithShodhana calculateAshtakavargaWithShodhana(
    VedicChart natalChart,
  ) {
    _ensureInitialized();
    final raw = _ashtakavargaService!.calculateAshtakavarga(natalChart);
    final trikona = _ashtakavargaService!.applyTrikonaShodhana(raw);
    final ekadhipati = _ashtakavargaService!.applyEkadhipatiShodhana(trikona);
    final shodhya = _ashtakavargaService!.calculateShodhyaPinda(raw);

    return AshtakavargaWithShodhana(
      raw: raw,
      trikonaReduced: shodhya.trikonaReducedAshtakavarga,
      ekadhipatiReduced: ekadhipati,
      shodhyaPinda: shodhya,
    );
  }

  /// Calculates the complete Ashtakavarga for a birth chart.
  ///
  /// Contains Bhinnashtakavarga for each planet and Sarvashtakavarga totals.
  Ashtakavarga calculateAshtakavarga(VedicChart natalChart) {
    _ensureInitialized();
    return _ashtakavargaService!.calculateAshtakavarga(natalChart);
  }

  /// Applies Trikona Shodhana (Trine Reduction) to Ashtakavarga.
  ///
  /// Trikona Shodhana reduces the bindus in trinal houses according to Parashari rules.
  Ashtakavarga applyTrikonaShodhana(Ashtakavarga ashtakavarga) {
    _ensureInitialized();
    return _ashtakavargaService!.applyTrikonaShodhana(ashtakavarga);
  }

  /// Applies Ekadhipati Shodhana (Reduction for Same Lordship).
  Ashtakavarga applyEkadhipatiShodhana(Ashtakavarga ashtakavarga) {
    _ensureInitialized();
    return _ashtakavargaService!.applyEkadhipatiShodhana(ashtakavarga);
  }

  /// Scores all transiting planets against the natal Ashtakavarga.
  ///
  /// Evaluates the current state of transits and returns a map of all planets
  /// mapped to their transit score, allowing easy identification of the most
  /// favorable and unfavorable transiting planets.
  Map<Planet, AshtakavargaTransit> scoreTransits({
    required Ashtakavarga natalAshtakavarga,
    required VedicChart transitChart,
    DateTime? transitDate,
  }) {
    _ensureInitialized();
    final results = <Planet, AshtakavargaTransit>{};

    for (final entry in transitChart.planets.entries) {
      if (Planet.lunarNodes.contains(entry.key)) continue;

      final planet = entry.key;
      final sign = entry.value.house - 1; // 0-indexed sign

      results[planet] = _ashtakavargaService!.analyzeTransit(
        ashtakavarga: natalAshtakavarga,
        transitPlanet: planet,
        transitSign: sign,
        transitDate: transitDate ?? transitChart.dateTime,
      );
    }

    return results;
  }

  // ============================================================
  // VARSHAPAL (ANNUAL CHART) CALCULATIONS
  // ============================================================

  /// Calculates the Varshapal (Annual Chart) for a given year.
  ///
  /// Varshapal is an annual chart calculated from the birthday each year.
  /// It shows the planetary influences for the entire year based on the
  /// solar return chart (when the Sun returns to the birth Sun position).
  ///
  /// The Varshapal has its own period system (Dasa):
  /// - Varsha Dasa: Year-long periods ruled by planets
  /// - Maas Dasa: Monthly periods
  /// - Dina Dasa: Daily periods
  /// - Hora Dasa: Hourly periods
  ///
  /// [birthDateTime] - Original birth date and time
  /// [varshaDateTime] - The birthday date/time for the year to calculate
  /// [location] - Birth location for chart calculation
  /// [houseSystem] - House system to use (default: Whole Sign 'W')
  /// [checkDate] - Optional date to check current periods (defaults to now)
  ///
  /// Returns [Varshapal] with chart and all period calculations.
  ///
  /// Example:
  /// ```dart
  /// final varshapal = await jyotish.getVarshapal(
  ///   birthDateTime: DateTime(1990, 5, 15, 10, 30),
  ///   varshaDateTime: DateTime(2025, 5, 15, 10, 30),
  ///   location: location,
  /// );
  /// print('Varsha Lord: ${varshapal.varshaLord.displayName}');
  /// print('Current Period: ${varshapal.getCurrentPeriodString(DateTime.now())}');
  /// ```
  Future<Varshapal> getVarshapal({
    required DateTime birthDateTime,
    required DateTime varshaDateTime,
    required GeographicLocation location,
    String houseSystem = 'W',
    CalculationFlags? flags,
    DateTime? checkDate,
  }) async {
    _ensureInitialized();

    try {
      return await _varshapalService!.calculateVarshapal(
        birthDateTime: birthDateTime,
        varshaDateTime: varshaDateTime,
        location: location,
        houseSystem: houseSystem,
        flags: flags,
        checkDate: checkDate,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate Varshapal: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Calculates the current Varshapal for this year.
  ///
  /// This calculates the annual chart from this year's birthday and
  /// determines the current periods.
  ///
  /// [birthDateTime] - Original birth date and time
  /// [location] - Birth location for chart calculation
  /// [houseSystem] - House system to use (default: Whole Sign 'W')
  /// [checkDate] - Optional date to check current periods (defaults to now)
  ///
  /// Returns [Varshapal] with chart and current period calculations.
  ///
  /// Example:
  /// ```dart
  /// final varshapal = await jyotish.getCurrentVarshapal(
  ///   birthDateTime: DateTime(1990, 5, 15, 10, 30),
  ///   location: location,
  /// );
  /// print('Samvatsara: ${varshapal.samvatsaraName}');
  /// print('Current Period: ${varshapal.getCurrentPeriodString(DateTime.now())}');
  /// ```
  Future<Varshapal> getCurrentVarshapal({
    required DateTime birthDateTime,
    required GeographicLocation location,
    String houseSystem = 'W',
    CalculationFlags? flags,
    DateTime? checkDate,
  }) async {
    _ensureInitialized();

    try {
      return await _varshapalService!.calculateCurrentVarshapal(
        birthDateTime: birthDateTime,
        location: location,
        houseSystem: houseSystem,
        flags: flags,
        checkDate: checkDate,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate current Varshapal: ${e.toString()}',
        originalError: e,
      );
    }
  }

  // ============================================================
  // PANCHANGA CALCULATIONS
  // ============================================================

  /// Calculates the complete Panchanga (five limbs) for a given date.
  ///
  /// The Panchanga includes:
  /// - Tithi: Lunar phase (30 divisions)
  /// - Yoga: 27 lunar-solar combinations
  /// - Karana: 60 half-tithis
  /// - Vara: Weekday with planetary lord
  ///
  /// [dateTime] - The date and time for calculation
  /// [location] - The geographic location
  ///
  /// Returns a [Panchanga] with all five elements.
  ///
  /// Example:
  /// ```dart
  /// final panchanga = await jyotish.calculatePanchanga(
  ///   dateTime: DateTime.now(),
  ///   location: location,
  /// );
  /// print('Tithi: ${panchanga.tithi.name}');
  /// ```
  Future<Panchanga> calculatePanchanga({
    required DateTime dateTime,
    required GeographicLocation location,
    double atmosphericPressure = 0.0,
    double atmosphericTemperature = 0.0,
  }) async {
    _ensureInitialized();

    try {
      return await _panchangaService!.calculatePanchanga(
        dateTime: dateTime,
        location: location,
        atmosphericPressure: atmosphericPressure,
        atmosphericTemperature: atmosphericTemperature,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate Panchanga: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets only the Tithi for a specific date.
  Future<TithiInfo> getTithi({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      return await _panchangaService!.getTithi(
        dateTime: dateTime,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get Tithi: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets only the Nakshatra for a specific date.
  ///
  /// The Nakshatra is determined by the Moon's position and is one of the
  /// five limbs of the Panchanga. There are 27 nakshatras, each spanning
  /// 13°20' of the zodiac.
  ///
  /// [dateTime] - The date and time for calculation
  /// [location] - The geographic location
  ///
  /// Returns [NakshatraInfo] with name, number (1-27), ruling planet, and pada.
  ///
  /// Example:
  /// ```dart
  /// final nakshatra = await jyotish.getNakshatra(
  ///   dateTime: DateTime.now(),
  ///   location: location,
  /// );
  /// print('Nakshatra: ${nakshatra.name}');
  /// print('Ruler: ${nakshatra.rulingPlanet}');
  /// print('Pada: ${nakshatra.pada}');
  /// ```
  Future<NakshatraInfo> getNakshatra({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      return await _panchangaService!.getNakshatra(
        dateTime: dateTime,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get Nakshatra: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets only the Yoga for a specific date.
  Future<YogaInfo> getYoga({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      return await _panchangaService!.getYoga(
        dateTime: dateTime,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get Yoga: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets only the Karana for a specific date.
  Future<KaranaInfo> getKarana({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      return await _panchangaService!.getKarana(
        dateTime: dateTime,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get Karana: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets the Vara (weekday lord) for a specific date and location.
  Future<VaraInfo> getVara({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return await _panchangaService!.getVara(dateTime, location);
  }

  /// Finds the exact end time of the current Tithi.
  Future<DateTime> getTithiEndTime({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return await _panchangaService!.getTithiEndTime(
      dateTime: dateTime,
      location: location,
    );
  }

  /// Finds the exact end time of the current Nakshatra.
  Future<DateTime> getNakshatraEndTime({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return await _panchangaService!.getNakshatraEndTime(
      dateTime: dateTime,
      location: location,
    );
  }

  /// Finds the exact end time of the current Yoga.
  Future<DateTime> getYogaEndTime({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return await _panchangaService!.getYogaEndTime(
      dateTime: dateTime,
      location: location,
    );
  }

  // ============================================================
  // MUHURTA EXTENSIONS (Hora, Choghadiya, Gowri)
  // ============================================================

  /// Gets the current planetary Hora (hour).
  Future<HoraPeriod> getCurrentHora({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return await _horaService!.getCurrentHora(
      dateTime: dateTime,
      location: location,
    );
  }

  /// Gets Horas for a complete day.
  Future<List<HoraPeriod>> getHorasForDay({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return await _horaService!.getHorasForDay(date: date, location: location);
  }

  /// Gets the Hora lord for a specific hour of the day.
  ///
  /// [dateTime] - The specific time to check
  /// [sunrise] - Sunrise for the day
  Planet getHoraLordForHour(DateTime dateTime, DateTime sunrise) {
    _ensureInitialized();
    return _muhurtaService!.getHoraLordForHour(dateTime, sunrise);
  }

  /// Gets the current Choghadiya.
  Future<Choghadiya> getCurrentChoghadiya({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return await _choghadiyaService!.getCurrentChoghadiya(
      dateTime: dateTime,
      location: location,
    );
  }

  /// Gets the current Gowri Panchangam.
  Future<GowriPanchangamInfo> getCurrentGowriPanchangam({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return await _gowriPanchangamService!.getCurrentGowriPanchangam(
      dateTime: dateTime,
      location: location,
    );
  }

  // ============================================================
  // JAIMINI ASTROLOGY (Arudha, Argala, Karakamsa, Drishti)
  // ============================================================

  /// Returns all 7 (or 8) Chara Karakas ranked by degree.
  ///
  /// [useEightKarakaScheme] - if true (default), uses the 8-karaka scheme
  /// (includes Rahu). If false, uses the classical 7-karaka scheme.
  CharaKarakaResult getCharaKarakas(
    VedicChart chart, {
    bool useEightKarakaScheme = true,
  }) {
    _ensureInitialized();
    return _jaiminiService!.getCharaKarakas(
      chart,
      useEightKarakaScheme: useEightKarakaScheme,
    );
  }

  /// Gets the Atmakaraka (planet with highest degree).
  Planet getAtmakaraka(VedicChart chart, {bool useEightKarakaScheme = true}) {
    _ensureInitialized();
    return _jaiminiService!.getAtmakaraka(
      chart,
      useEightKarakaScheme: useEightKarakaScheme,
    );
  }

  /// Gets Karakamsa (Atmakaraka in Navamsa).
  KarakamsaInfo getKarakamsa({
    required VedicChart rashiChart,
    required VedicChart navamsaChart,
  }) {
    _ensureInitialized();
    return _jaiminiService!.getKarakamsa(
      rashiChart: rashiChart,
      navamsaChart: navamsaChart,
    );
  }

  /// Calculates Jaimini Rashi Drishti (Sign Aspects).
  List<RashiDrishtiInfo> getRashiDrishti(VedicChart chart) {
    _ensureInitialized();
    return _jaiminiService!.calculateRashiDrishti(chart);
  }

  /// Calculates Arudha Padas for a given chart.
  ArudhaPadaResult getArudhaPadas(VedicChart chart) {
    _ensureInitialized();
    return _arudhaPadaService!.calculateArudhaPadas(chart);
  }

  /// Calculates Arudha Lagna (AL).
  ArudhaPadaInfo getArudhaLagna(VedicChart chart) {
    _ensureInitialized();
    return _arudhaPadaService!.calculateArudhaLagna(chart);
  }

  /// Calculates Upapada (UL).
  ArudhaPadaInfo getUpapada(VedicChart chart) {
    _ensureInitialized();
    return _arudhaPadaService!.calculateUpapada(chart);
  }

  /// Calculates all Argalas for all houses.
  Map<int, List<ArgalaInfo>> getAllArgalas(VedicChart chart) {
    _ensureInitialized();
    return _argalaService!.calculateAllArgalas(chart);
  }

  /// Calculates Argalas for a specific house.
  List<ArgalaInfo> getArgalaForHouse(VedicChart chart, int house) {
    _ensureInitialized();
    return _argalaService!.calculateArgalaForHouse(chart, house);
  }

  /// Returns Rashi Drishti (sign aspects) for the chart.
  ///
  /// Delegates to JaiminiService which implements the Jaimini sign-aspect rules:
  /// - Movable signs aspect all Fixed signs (except adjacent)
  /// - Fixed signs aspect all Movable signs (except adjacent)
  /// - Dual signs aspect all other Dual signs
  ///
  /// [chart] - The Vedic chart
  /// [activeOnly] - If true, only returns aspects originated from occupied signs
  List<RashiDrishtiInfo> getRashiAspects(
    VedicChart chart, {
    bool activeOnly = true,
  }) {
    _ensureInitialized();
    return _aspectService!.getRashiAspects(chart, activeOnly: activeOnly);
  }

  /// Calculates only active Rashi Drishti (from occupied signs).
  List<RashiDrishtiInfo> getActiveRashiDrishti(VedicChart chart) {
    _ensureInitialized();
    return _jaiminiService!.calculateActiveRashiDrishti(chart);
  }

  /// Calculates high-precision sunrise and sunset times.
  ///
  /// Uses Swiss Ephemeris' swe_rise_trans function for professional-grade
  /// accuracy, accounting for geographic location, atmospheric refraction,
  /// altitude, and the Sun's disc size.
  ///
  /// [date] - The date to calculate for
  /// [location] - Geographic location
  /// [atpress] - Atmospheric pressure in mbar (default: 0 = standard)
  /// [attemp] - Atmospheric temperature in Celsius (default: 0 = standard)
  ///
  /// Returns a tuple (sunrise, sunset) in local timezone.
  /// Note: May return null for sunrise/sunset in polar regions during
  /// periods of midnight sun or polar night.
  ///
  /// Example:
  /// ```dart
  /// final (sunrise, sunset) = await jyotish.getSunriseSunset(
  ///   date: DateTime.now(),
  ///   location: location,
  /// );
  /// print('Sunrise: ${sunrise?.toLocal()}');
  /// print('Sunset: ${sunset?.toLocal()}');
  /// ```
  Future<(DateTime? sunrise, DateTime? sunset)> getSunriseSunset({
    required DateTime date,
    required GeographicLocation location,
    double atpress = 0.0,
    double attemp = 0.0,
    bool hinduRising = false,
  }) async {
    _ensureInitialized();

    try {
      return await _ephemerisService!.getSunriseSunset(
        date: date,
        location: location,
        atpress: atpress,
        attemp: attemp,
        hinduRising: hinduRising,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate sunrise/sunset: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Determines planet visibility (heliacal rise/set) at a location.
  ///
  /// Heliacal rise: First visible appearance of a planet before sunrise
  /// Heliacal set: Last visible appearance of a planet after sunset
  ///
  /// [planet] - The planet to check
  /// [date] - The date to check
  /// [location] - Geographic location
  ///
  /// Returns visibility information including whether visible, magnitude, etc.
  Future<PlanetVisibility> getPlanetVisibility({
    required Planet planet,
    required DateTime date,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    try {
      return await _ephemerisService!.getPlanetVisibility(
        planet: planet,
        date: date,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get planet visibility: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets high-precision eclipse data for solar and lunar eclipses.
  ///
  /// [date] - The date to search for eclipses
  /// [location] - Geographic location (for solar eclipse visibility)
  /// [eclipseType] - Type of eclipse to search for (defaults to EclipseType.any)
  ///
  /// Returns detailed eclipse information or null if no eclipse.
  Future<EclipseData?> getEclipseData({
    required DateTime date,
    required GeographicLocation location,
    EclipseType? eclipseType,
  }) async {
    _ensureInitialized();
    try {
      return await _ephemerisService!.getEclipseData(
        date: date,
        location: location,
        eclipseType: eclipseType ?? EclipseType.any,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get eclipse data: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Calculates meridian transit (culmination) times for a planet.
  ///
  /// Meridian transit occurs when a planet reaches its highest (upper culmination)
  /// or lowest (lower culmination) point in the sky.
  ///
  /// [planet] - The planet to calculate for
  /// [date] - The date to calculate for
  /// [location] - Geographic location
  /// [upperCulmination] - If true, calculates upper culmination; if false, lower culmination
  ///
  /// Returns the DateTime of the transit, or null if it doesn't occur.
  Future<DateTime?> getMeridianTransit({
    required Planet planet,
    required DateTime date,
    required GeographicLocation location,
    bool upperCulmination = true,
  }) async {
    _ensureInitialized();
    try {
      return await _ephemerisService!.getMeridianTransit(
        planet: planet,
        date: date,
        location: location,
        upperCulmination: upperCulmination,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate meridian transit: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Calculates high-precision rise or set time for any planet.
  ///
  /// Uses Swiss Ephemeris' swe_rise_trans function for professional-grade
  /// accuracy.
  ///
  /// [planet] - The planet to calculate (use Planet.sun for sunrise/sunset)
  /// [date] - The date to search
  /// [location] - Geographic location
  /// [rsmi] - Calculation flag:
  ///   - SwissEphConstants.calcRise (1) for rise time
  ///   - SwissEphConstants.calcSet (2) for set time
  ///   - SwissEphConstants.bitHinduRising for Hindu rising method
  ///
  /// Returns the DateTime of the event in UTC, or null if event doesn't occur.
  Future<DateTime?> getRiseSet({
    required Planet planet,
    required DateTime date,
    required GeographicLocation location,
    required int rsmi,
    double atpress = 0.0,
    double attemp = 0.0,
  }) async {
    _ensureInitialized();

    try {
      final result = await _ephemerisService!.getRiseSet(
        planet: planet,
        date: date,
        location: location,
        rsmi: rsmi,
        atpress: atpress,
        attemp: attemp,
      );
      return result;
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate rise/set: ${e.toString()}',
        originalError: e,
      );
    }
  }

  // ============================================================
  // ASHTAKAVARGA CALCULATIONS
  // ============================================================

  /// Analyzes transit favorability using Ashtakavarga scores.
  ///
  /// [ashtakavarga] - Pre-calculated Ashtakavarga
  /// [transitPlanet] - The planet in transit
  /// [transitSign] - The sign being transited (0-11)
  /// [transitDate] - Optional transit date
  AshtakavargaTransit analyzeAshtakavargaTransit({
    required Ashtakavarga ashtakavarga,
    required Planet transitPlanet,
    required int transitSign,
    DateTime? transitDate,
  }) {
    _ensureInitialized();

    try {
      return _ashtakavargaService!.analyzeTransit(
        ashtakavarga: ashtakavarga,
        transitPlanet: transitPlanet,
        transitSign: transitSign,
        transitDate: transitDate,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to analyze Ashtakavarga transit: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets favorable transit signs based on Ashtakavarga.
  ///
  /// Returns signs with more than 28 bindus in Sarvashtakavarga.
  List<int> getFavorableTransitSigns(Ashtakavarga ashtakavarga, Planet planet) {
    _ensureInitialized();
    return _ashtakavargaService!.getFavorableTransitSigns(ashtakavarga, planet);
  }

  /// Calculates Pinda (Rashi + Graha planetary strength) from Ashtakavarga.
  ///
  /// [ashtakavarga] - The Ashtakavarga to calculate from
  ///
  /// Returns Pinda values for each planet.
  Map<Planet, PindaResult> calculatePinda(Ashtakavarga ashtakavarga) {
    _ensureInitialized();
    _ashtakavargaService ??= AshtakavargaService();
    return _ashtakavargaService!.calculatePinda(ashtakavarga);
  }

  /// Calculates Yoga Pinda (auspicious strength) from Ashtakavarga.
  ///
  /// [ashtakavarga] - The Ashtakavarga (after reductions)
  ///
  /// Returns Yoga Pinda values for each planet.
  Map<Planet, YogaPindaResult> calculateYogaPinda(Ashtakavarga ashtakavarga) {
    _ensureInitialized();
    _ashtakavargaService ??= AshtakavargaService();
    return _ashtakavargaService!.calculateYogaPinda(ashtakavarga);
  }

  /// Calculates Shodhya Pinda (reduced strength) from Ashtakavarga.
  ///
  /// Applies Trikona and Ekadhipati Shodhana, then calculates Pinda.
  ///
  /// [ashtakavarga] - The Ashtakavarga to calculate from
  ///
  /// Returns complete Shodhya Pinda analysis.
  ShodhyaPindaResult calculateShodhyaPinda(Ashtakavarga ashtakavarga) {
    _ensureInitialized();
    _ashtakavargaService ??= AshtakavargaService();
    return _ashtakavargaService!.calculateShodhyaPinda(ashtakavarga);
  }

  /// Calculates Ashtakavarga Pinda for a specific house.
  ///
  /// [ashtakavarga] - The Ashtakavarga
  /// [houseNumber] - House number (1-12)
  ///
  /// Returns the house Pinda value.
  double calculateHousePinda(Ashtakavarga ashtakavarga, int houseNumber) {
    _ensureInitialized();
    _ashtakavargaService ??= AshtakavargaService();
    return _ashtakavargaService!.calculateHousePinda(ashtakavarga, houseNumber);
  }

  /// Calculates Ashtakavarga Pinda for all 12 houses.
  ///
  /// [ashtakavarga] - The Ashtakavarga
  ///
  /// Returns map of house number (1-12) to Pinda value.
  Map<int, double> calculateAllHousesPinda(Ashtakavarga ashtakavarga) {
    _ensureInitialized();
    _ashtakavargaService ??= AshtakavargaService();
    final result = <int, double>{};
    for (var i = 1; i <= 12; i++) {
      result[i] = _ashtakavargaService!.calculateHousePinda(ashtakavarga, i);
    }
    return result;
  }

  // ============================================================
  // KP (KRISHNAMURTI PADDHATI) CALCULATIONS
  // ============================================================

  /// Calculates complete KP (Krishnamurti Paddhati) data for a chart.
  ///
  /// Includes Sub-Lord and Sub-Sub-Lord calculations for planets
  /// and house cusps, along with ABCD significators.
  ///
  /// [natalChart] - The birth chart
  /// [useNewAyanamsa] - Use KP New VP291 (true) or old KP (false)
  ///
  /// Returns [KPCalculations] with all KP-specific data.
  ///
  /// Example:
  /// ```dart
  /// final kpData = jyotish.calculateKPData(natalChart);
  /// final subLord = kpData.getPlanetSubLord(Planet.sun);
  /// print('Sun Sub-Lord: ${subLord?.subLord.displayName}');
  /// ```
  Future<KPCalculations> calculateKPData(
    VedicChart natalChart, {
    bool useNewAyanamsa = true,
  }) async {
    _ensureInitialized();

    try {
      return await _kpService!.calculateKPData(
        natalChart,
        useNewAyanamsa: useNewAyanamsa,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate KP data: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets the Sub-Lord for a specific longitude.
  Planet? getSubLord(double longitude) {
    _ensureInitialized();
    return _kpService!.getSubLord(longitude);
  }

  /// Gets the Sub-Sub-Lord for a specific longitude.
  Planet? getSubSubLord(double longitude) {
    _ensureInitialized();
    return _kpService!.getSubSubLord(longitude);
  }

  /// Gets the Sub-Sub-Sub-Lord for a specific longitude.
  Planet? getSubSubSubLord(double longitude) {
    _ensureInitialized();
    return _kpService!.getSubSubSubLord(longitude);
  }

  /// Gets house group significators for a chart.
  ///
  /// Groups planets by their house significators for life areas:
  /// Self, Wealth, Career, Marriage, Children, Health.
  ///
  /// [significators] - KP significators from calculateKPData
  ///
  /// Returns grouped significators.
  KPHouseGroupSignificators getHouseGroupSignificators(
    Map<Planet, KPSignificators> significators,
  ) {
    _ensureInitialized();
    return _kpService!.getHouseGroupSignificators(significators);
  }

  /// Calculates transit KP divisions for planet positions.
  ///
  /// [transitPositions] - Map of planet to their transit positions
  ///
  /// Returns KP division data for each transit planet.
  Map<Planet, KPDivision> calculateTransitKPDivisions(
    Map<Planet, PlanetPosition> transitPositions,
  ) {
    _ensureInitialized();
    return _kpService!.calculateTransitKPDivisions(transitPositions);
  }

  // ============================================================
  // KP TRANSIT VS NATAL COMPARISON
  // ============================================================

  /// Compares transit KP Sub-Lords against natal Sub-Lords for every planet.
  ///
  /// Calculates transit positions at [transitDateTime] (default: now), converts
  /// them to KP divisions with the same ayanamsa as the natal chart, then
  /// checks each planet's Star-Lord and Sub-Lord against the natal chart.
  ///
  /// **The primary KP rule**: an event is activated when the transiting planet's
  /// Sub-Lord matches, or signifies the same houses as, the natal Sub-Lord.
  ///
  /// [natalChart] - The birth chart used to build [natalKP].
  /// [natalKP]    - Pre-computed natal KP data (from [calculateKPData]).
  ///                If omitted, it is computed internally.
  /// [transitDateTime] - Moment to check (default: current time).
  /// [location]   - Geographic location for transit house calculation.
  /// [useNewAyanamsa] - Use KP New VP291 (default) or old KP ayanamsa.
  ///
  /// Returns a list of [KPTransitComparison], sorted strongest-match first.
  ///
  /// Example:
  /// ```dart
  /// final comparisons = await jyotish.compareKPTransitToNatal(
  ///   natalChart: birthChart,
  ///   location: location,
  /// );
  /// for (final c in comparisons.where((c) => c.subLordMatches)) {
  ///   print('${c.planet}: transit sub-lord matches natal!');
  /// }
  /// ```
  Future<List<KPTransitComparison>> compareKPTransitToNatal({
    required VedicChart natalChart,
    KPCalculations? natalKP,
    DateTime? transitDateTime,
    required GeographicLocation location,
    bool useNewAyanamsa = true,
  }) async {
    _ensureInitialized();

    try {
      final queryTime = transitDateTime ?? DateTime.now();

      // Build natal KP if not provided
      final resolvedNatalKP =
          natalKP ?? await _kpService!.calculateKPData(natalChart);

      // Get transit planet positions using the Jyotish public method
      final transitRawPositions = await getAllPlanetPositions(
        dateTime: queryTime,
        location: location,
      );

      // Convert to KP divisions (ayanamsa-adjusted)
      final transitDivisions = _kpService!.calculateTransitKPDivisions(
        transitRawPositions,
      );

      return _kpService!.compareTransitToNatal(
        natalKP: resolvedNatalKP,
        transitDivisions: transitDivisions,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to compare KP transit to natal: ${e.toString()}',
        originalError: e,
      );
    }
  }

  // ============================================================
  // KP RULING PLANETS (PRASHNA)
  // ============================================================

  /// Calculates the seven KP Ruling Planets at a Prashna (horary) query moment.
  ///
  /// The Ruling Planets are the Sign, Star, and Sub lords of:
  /// - **Day Lord** (weekday planetary ruler)
  /// - **Ascendant** (lagna at the query time)
  /// - **Moon** (position at the query time)
  ///
  /// This is the mandatory first step in any KP Prashna reading.
  /// The resulting [KPRulingPlanets.rulingPlanets] list (deduplicated, priority-ordered)
  /// is used to narrow down which significators are currently "empowered."
  ///
  /// [chart] - The Prashna chart at the exact query moment.
  ///           Compute with `calculateVedicChart(houseSystem: 'P')` for Placidus.
  /// [useNewAyanamsa] - Use KP New VP291 (default) or old KP ayanamsa.
  ///
  /// Returns [KPRulingPlanets] with all seven lords and their full KP divisions.
  ///
  /// Example:
  /// ```dart
  /// final prashnaChart = await jyotish.calculateVedicChart(
  ///   dateTime: DateTime.now(),
  ///   location: location,
  ///   houseSystem: 'P', // Placidus — required for KP
  /// );
  /// final rp = await jyotish.getKPRulingPlanets(chart: prashnaChart);
  /// print('Ruling Planets: ${rp.rulingPlanets}');
  /// print('Day Lord: ${rp.dayLord}');
  /// ```
  Future<KPRulingPlanets> getKPRulingPlanets({
    required VedicChart chart,
    bool useNewAyanamsa = true,
  }) async {
    _ensureInitialized();

    try {
      return await _kpService!.calculateRulingPlanets(
        chart,
        useNewAyanamsa: useNewAyanamsa,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate KP Ruling Planets: ${e.toString()}',
        originalError: e,
      );
    }
  }

  // ============================================================
  // SPECIAL TRANSIT FEATURES
  // ============================================================

  /// Calculates special transit features for a birth chart.
  ///
  /// Includes:
  /// - Sade Sati (7.5-year Saturn transit relative to Moon)
  /// - Dhaiya (2.5-year Panoti periods)
  /// - Panchak (inauspicious 5-day periods)
  ///
  /// [natalChart] - The birth chart
  /// [checkDate] - Date to check transits for (default: now)
  /// [location] - Geographic location
  Future<SpecialTransits> calculateSpecialTransits({
    required VedicChart natalChart,
    DateTime? checkDate,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      return await _specialTransitService!.calculateSpecialTransits(
        natalChart: natalChart,
        checkDate: checkDate,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate special transits: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Predicts Sade Sati periods for a birth chart.
  ///
  /// Returns past and future Sade Sati periods with dates.
  List<Map<String, dynamic>> predictSadeSatiPeriods(
    VedicChart natalChart, {
    int yearsBefore = 30,
    int yearsAfter = 30,
  }) {
    _ensureInitialized();
    return _specialTransitService!.predictSadeSatiPeriods(
      natalChart,
      yearsBefore: yearsBefore,
      yearsAfter: yearsAfter,
    );
  }

  // ============================================================
  // MUHURTA (AUSPICIOUS PERIODS)
  // ============================================================

  /// Calculates complete Muhurta for a day.
  ///
  /// Includes:
  /// - Hora (planetary hours)
  /// - Choghadiya (auspicious/inauspicious periods)
  /// - Rahukalam, Gulikalam, Yamagandam (inauspicious times)
  ///
  /// [date] - The date for calculation
  /// [sunrise] - Sunrise time
  /// [sunset] - Sunset time
  /// [location] - Geographic location
  Muhurta calculateMuhurta({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
    required GeographicLocation location,
    List<(int tithiNumber, DateTime start, DateTime end)>? tithiPeriods,
    List<(int nakshatraNumber, DateTime start, DateTime end)>? nakshatraPeriods,
    List<(int nakshatraNumber, DateTime start, DateTime end)>?
    sunNakshatraPeriods,
    List<(int lagnaRashiIndex, DateTime start, DateTime end)>? lagnaPeriods,
  }) {
    _ensureInitialized();

    try {
      return _muhurtaService!.calculateMuhurta(
        date: date,
        sunrise: sunrise,
        sunset: sunset,
        location: location,
        tithiPeriods: tithiPeriods,
        nakshatraPeriods: nakshatraPeriods,
        sunNakshatraPeriods: sunNakshatraPeriods,
        lagnaPeriods: lagnaPeriods,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate Muhurta: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Calculates a comprehensive suitability score (0-100) for a given date/time and location.
  ///
  /// If birth details are provided, includes personal factors like Tarabalam and Chandrabalam.
  Future<MuhurtaScoreResult> calculateMuhurtaScore({
    required DateTime dateTime,
    required GeographicLocation location,
    int? birthNakshatraIndex,
    int? birthRashiIndex,
  }) async {
    _ensureInitialized();
    try {
      return await _muhurtaScoringService!.calculateMuhurtaScore(
        dateTime: dateTime,
        location: location,
        birthNakshatraIndex: birthNakshatraIndex,
        birthRashiIndex: birthRashiIndex,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate Muhurta suitability score: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Scans a given time window using the specified steps to find and rank the most auspicious Muhurtas.
  Future<List<MuhurtaScoreResult>> scanMuhurtaSuitability({
    required DateTime startDateTime,
    required DateTime endDateTime,
    required GeographicLocation location,
    required Duration step,
    int? birthNakshatraIndex,
    int? birthRashiIndex,
  }) async {
    _ensureInitialized();
    try {
      return await _muhurtaScoringService!.scanMuhurtaSuitability(
        startDateTime: startDateTime,
        endDateTime: endDateTime,
        location: location,
        step: step,
        birthNakshatraIndex: birthNakshatraIndex,
        birthRashiIndex: birthRashiIndex,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to scan Muhurta suitability: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets Hora (planetary hour) periods for a day.
  List<HoraPeriod> getHoraPeriods({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
  }) {
    _ensureInitialized();
    return _muhurtaService!.getHoraPeriods(
      date: date,
      sunrise: sunrise,
      sunset: sunset,
    );
  }

  /// Gets Choghadiya periods for a day.
  ChoghadiyaPeriods getChoghadiya({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
  }) {
    _ensureInitialized();
    return _muhurtaService!.getChoghadiya(
      date: date,
      sunrise: sunrise,
      sunset: sunset,
    );
  }

  /// Gets inauspicious periods (Rahukalam, Gulikalam, Yamagandam, Durmuhurtam, and optional Varjyam) for a day.
  InauspiciousPeriods getInauspiciousPeriods({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
    List<(int nakshatraNumber, DateTime start, DateTime end)>? nakshatraPeriods,
  }) {
    _ensureInitialized();
    return _muhurtaService!.getInauspiciousPeriods(
      date: date,
      sunrise: sunrise,
      sunset: sunset,
      nakshatraPeriods: nakshatraPeriods,
    );
  }

  /// Finds the best Muhurta for a specific activity.
  ///
  /// [muhurta] - Pre-calculated Muhurta
  /// [activity] - The activity to find favorable time for
  List<MuhurtaPeriod> findBestMuhurta({
    required Muhurta muhurta,
    required String activity,
  }) {
    _ensureInitialized();
    return _muhurtaService!.findBestMuhurta(
      muhurta: muhurta,
      activity: activity,
    );
  }

  /// Disposes of resources used by the library.
  ///
  /// Call this method when you're done using the library to free up resources.
  void dispose() {
    _ephemerisService?.dispose();
    _isInitialized = false;
  }

  /// Calculates Chara Dasha from a birth chart.
  ///
  /// Chara Dasha is a Jaimini-style sign-based dasha system where signs (rashis)
  /// become the dasha lords instead of planets. The sequence and duration depend
  /// on the Lagna (Ascendant) and the positions of the sign lords.
  ///
  /// This implementation includes:
  /// - Multi-level sub-periods (antardasha, pratyantardasha)
  /// - Advanced sign-lord logic for dual-owned signs (Scorpio/Aquarius)
  /// - Proper odd/even sign sequence handling
  ///
  /// [natalChart] - The birth chart to use
  /// [levels] - Number of dasha levels (1 = mahadasha only, 2 = + antardasha,
  ///            3 = + pratyantardasha, etc.). Default is 3.
  ///
  /// Example:
  /// ```dart
  /// final charaDasha = await jyotish.getCharaDasha(
  ///   natalChart: chart,
  ///   levels: 3, // Get mahadasha, antardasha, and pratyantardasha
  /// );
  ///
  /// for (final mahadasha in charaDasha.allMahadashas) {
  ///   print('${mahadasha.rashi?.label}: ${mahadasha.startDate} - ${mahadasha.endDate}');
  ///   for (final antardasha in mahadasha.subPeriods) {
  ///     print('  ${antardasha.rashi?.label}: ${antardasha.startDate} - ${antardasha.endDate}');
  ///   }
  /// }
  /// ```
  Future<CharaDashaResult> getCharaDasha({
    required VedicChart natalChart,
    int levels = 3,
  }) async {
    _ensureInitialized();
    return _dashaService!.calculateCharaDasha(natalChart, levels: levels);
  }

  /// Calculates Narayana Dasha (Jaimini Rashi Dasha).
  ///
  /// [chart] - The Vedic chart
  /// [levels] - Number of dasha levels
  Future<NarayanaDashaResult> getNarayanaDasha({
    required VedicChart chart,
    int levels = 3,
  }) async {
    _ensureInitialized();
    return _dashaService!.getNarayanaDasha(chart, levels: levels);
  }

  /// Calculates complete planetary relationships (Panchadha Maitri).
  ///
  /// Includes Natural (Naisargika) and Temporary (Tatkalika) relationships.
  ///
  /// [natalChart] - The birth chart to calculate temporary relationships from.
  List<PlanetaryRelationship> getPlanetaryRelationships({
    required VedicChart natalChart,
  }) {
    _ensureInitialized();
    final matrix = _planetaryRelationshipService!.getAllRelationships(
      natalChart,
    );
    final results = <PlanetaryRelationship>[];
    for (final row in matrix.values) {
      results.addAll(row.values);
    }
    return results;
  }

  /// Applies reductions to an Ashtakavarga.
  ///
  /// [ashtakavarga] - The base Ashtakavarga to reduce
  /// [trikonaReduction] - Whether to apply Trikona Shodhana
  /// [ekadhipatiReduction] - Whether to apply Ekadhipati Shodhana
  Ashtakavarga getAshtakavargaReductions(
    Ashtakavarga ashtakavarga, {
    bool trikonaReduction = true,
    bool ekadhipatiReduction = true,
  }) {
    _ensureInitialized();
    _ashtakavargaService ??= AshtakavargaService();

    var result = ashtakavarga;
    if (trikonaReduction) {
      result = _ashtakavargaService!.applyTrikonaShodhana(result);
    }
    if (ekadhipatiReduction) {
      result = _ashtakavargaService!.applyEkadhipatiShodhana(result);
    }
    return result;
  }

  /// Ensures that the library has been initialized.
  void _ensureInitialized() {
    if (!_isInitialized) {
      throw JyotishException(
        'Jyotish library not initialized. Call initialize() first.',
      );
    }
  }

  /// Calculates Shadbala (six-fold strength) for all planets in a chart.
  ///
  /// [chart] - The Vedic birth chart
  /// Returns a map of planets to their Shadbala results.
  Future<Map<Planet, ShadbalaResult>> getShadbala(VedicChart chart) async {
    _ensureInitialized();
    return await _shadbalaService!.calculateShadbala(chart);
  }

  /// Calculates all 24 Hora lords for a complete day.
  ///
  /// Returns a list of 24 planetary hour lords starting from sunrise.
  /// Index 0 = first Hora after sunrise (daytime Horas 1-12)
  /// Index 12 = first Hora after sunset (nighttime Horas 13-24)
  ///
  /// [date] - The date for which to calculate Horas
  /// [location] - Geographic location for accurate sunrise/sunset
  Future<List<Planet>> calculateHoraLordsForDay({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    try {
      return await _shadbalaService!.calculateHoraLordsForDay(
        date: date,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate Hora Lords for day: ${e.toString()}',
        originalError: e,
      );
    }
  }

  // ============================================================
  // LUNAR MONTH (MASA) CALCULATIONS
  // ============================================================

  /// Calculates the lunar month (Masa) for a given date and location.
  ///
  /// Supports both Amanta (month starts from Amavasya/New Moon) and
  /// Purnimanta (month starts from Purnima/Full Moon) systems.
  ///
  /// [dateTime] - The date and time for calculation
  /// [location] - The geographic location
  /// [type] - The lunar month system to use (default: Amanta)
  ///
  /// Returns [MasaInfo] with month details including:
  /// - Month name (Chaitra, Vaishakha, etc.)
  /// - Month number (1-12)
  /// - System type (Amanta/Purnimanta)
  /// - Adhika Masa status (extra lunar month)
  ///
  /// Example:
  /// ```dart
  /// final masa = await jyotish.getMasa(
  ///   dateTime: DateTime.now(),
  ///   location: location,
  ///   type: MasaType.amanta,
  /// );
  /// print('Current month: ${masa.displayName}');
  /// ```
  Future<MasaInfo> getMasa({
    required DateTime dateTime,
    required GeographicLocation location,
    MasaType type = MasaType.amanta,
  }) async {
    _ensureInitialized();

    try {
      return await _masaService!.calculateMasa(
        dateTime: dateTime,
        location: location,
        type: type,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate Masa: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Calculates lunar month using Amanta system.
  ///
  /// Amanta: The lunar month starts from Amavasya (New Moon).
  /// Used in Southern India, Gujarat, and some other regions.
  Future<MasaInfo> getAmantaMasa({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    return getMasa(
      dateTime: dateTime,
      location: location,
      type: MasaType.amanta,
    );
  }

  /// Calculates lunar month using Purnimanta system.
  ///
  /// Purnimanta: The lunar month starts from Purnima (Full Moon).
  /// Used in Northern India.
  Future<MasaInfo> getPurnimantaMasa({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    return getMasa(
      dateTime: dateTime,
      location: location,
      type: MasaType.purnimanta,
    );
  }

  /// Gets Sudarshan Chakra strength.
  ///
  /// [chart] - The calculated Vedic birth chart
  ///
  /// Returns [SudarshanChakraResult] with strength analysis.
  SudarshanChakraResult getSudarshanChakra(VedicChart chart) {
    _ensureInitialized();
    return _sudarshanChakraService!.calculateSudarshanChakra(chart);
  }

  // ============================================================
  // STRENGTH CALCULATIONS (SHADBALA, BHAVA BALA, ETC.)
  // ============================================================

  /// Calculates Bhava Bala (House Strength).
  ///
  /// [chart] - The Vedic birth chart
  ///
  /// Returns map of house number (1-12) to [BhavaBalaResult].
  Future<Map<int, BhavaBalaResult>> getBhavaBala(VedicChart chart) async {
    _ensureInitialized();
    return await _bhavaBalaService!.calculateBhavaBala(chart);
  }

  /// Calculates Vimshopak Bala (20-fold strength) for a planet.
  ///
  /// [planet] - Planet to calculate strength for
  /// [chart] - Vedic chart
  ///
  /// Returns strength score (0-20).
  double getVimshopakBala(Planet planet, VedicChart chart) {
    _ensureInitialized();
    final planetInfo = chart.planets[planet];
    if (planetInfo == null) return 0.0;

    return _shadbalaService!.calculateVimshopakaBala(planet, chart);
  }

  /// Calculates Ishtaphala (auspicious potential) for a planet.
  ///
  /// [planet] - Planet to calculate
  /// [chart] - Vedic chart
  /// [shadbala] - Pre-calculated Shadbala result for the planet
  ///
  /// Returns score (0.0-60.0).
  double getIshtaphala(
    Planet planet,
    VedicChart chart,
    ShadbalaResult shadbala,
  ) {
    _ensureInitialized();
    final planetInfo = chart.planets[planet];
    if (planetInfo == null) return 0.0;

    return _strengthAnalysisService!.getIshtaphala(
      planet: planet,
      chart: chart,
      shadbalaStrength: shadbala.totalBala,
    );
  }

  /// Calculates Bhava Bala (House Strength).
  ///
  /// [chart] - The Vedic birth chart
  ///
  /// Returns map of house number (1-12) to [BhavaBalaResult].

  /// Calculates Kashtaphala (inauspicious potential) for a planet.
  ///
  /// [planet] - Planet to calculate
  /// [chart] - Vedic chart
  /// [shadbala] - Pre-calculated Shadbala result
  ///
  /// Returns score (0.0-60.0).
  double getKashtaphala(
    Planet planet,
    VedicChart chart,
    ShadbalaResult shadbala,
  ) {
    _ensureInitialized();
    final planetInfo = chart.planets[planet];
    if (planetInfo == null) return 0.0;

    return _strengthAnalysisService!.getKashtaphala(
      planet: planet,
      chart: chart,
      shadbalaStrength: shadbala.totalBala,
    );
  }

  /// Calculates an alternate Bhava Bala (House Strength).
  ///
  /// [chart] - The Vedic birth chart
  /// [shadbalaResults] - Pre-calculated Shadbala results
  ///
  /// Returns map of house number (1-12) to double strength score.
  Map<int, double> getStrengthBhavaBala({
    required VedicChart chart,
    required Map<Planet, double> shadbalaResults,
  }) {
    _ensureInitialized();
    return _strengthAnalysisService!.getBhavaBala(
      chart: chart,
      shadbalaResults: shadbalaResults,
    );
  }

  /// Calculates Vimshopak Bala for all planets.
  ///
  /// [chart] - The Vedic chart
  ///
  /// Returns a map of all traditional planets to their Vimshopak Bala
  Map<Planet, VimshopakBala> getAllPlanetsVimshopakBala(VedicChart chart) {
    _ensureInitialized();
    return _strengthAnalysisService!.getAllPlanetsVimshopakBala(chart);
  }

  /// Calculates 20-fold strength for all planets asynchronously.
  Future<Map<Planet, VimshopakBala>> getAllPlanetsVimshopakBalaAsync(
    VedicChart chart,
  ) async {
    _ensureInitialized();
    return await _strengthAnalysisService!.getAllPlanetsVimshopakBalaAsync(
      chart,
    );
  }

  // ============================================================
  // GOCHARA VEDHA (TRANSIT OBSTRUCTION)
  // ============================================================

  /// Calculates Gochara Vedha for a specific transit planet.
  ///
  /// [transitPlanet] - The planet in transit (Planet object or name)
  /// [houseFromMoon] - House position from natal Moon (1-12)
  /// [moonNakshatra] - Current Moon's nakshatra (number 1-27 or name)
  /// [otherTransits] - Map of other planets to their house from Moon
  ///
  /// Returns [VedhaResult] with obstruction details.
  Future<VedhaResult> calculateGocharaVedha({
    required dynamic transitPlanet,
    required int houseFromMoon,
    dynamic moonNakshatra,
    Map<dynamic, int> otherTransits = const {},
  }) async {
    _ensureInitialized();

    final Planet planet = transitPlanet is Planet
        ? transitPlanet
        : Planet.fromName(transitPlanet.toString()) ?? Planet.sun;

    final int nakNumber = moonNakshatra is int
        ? moonNakshatra
        : (moonNakshatra != null
              ? _getNakshatraNumber(moonNakshatra.toString())
              : 1);

    final Map<Planet, int> resolvedOtherTransits = {};
    otherTransits.forEach((key, value) {
      final p = key is Planet ? key : Planet.fromName(key.toString());
      if (p != null) resolvedOtherTransits[p] = value;
    });

    return _gocharaVedhaService!.calculateVedha(
      transitPlanet: planet,
      houseFromMoon: houseFromMoon,
      moonNakshatra: nakNumber,
      otherTransits: resolvedOtherTransits,
    );
  }

  int _getNakshatraNumber(String name) {
    const names = [
      'Ashwini',
      'Bharani',
      'Krittika',
      'Rohini',
      'Mrigashira',
      'Ardra',
      'Punarvasu',
      'Pushya',
      'Ashlesha',
      'Magha',
      'Purva Phalguni',
      'Uttara Phalguni',
      'Hasta',
      'Chitra',
      'Swati',
      'Vishakha',
      'Anuradha',
      'Jyeshtha',
      'Mula',
      'Purva Ashadha',
      'Uttara Ashadha',
      'Shravana',
      'Dhanishta',
      'Shatabhisha',
      'Purva Bhadrapada',
      'Uttara Bhadrapada',
      'Revati',
    ];
    final idx = names.indexWhere((n) => n.toLowerCase() == name.toLowerCase());
    return idx == -1 ? 1 : idx + 1;
  }

  /// Calculates Gochara Vedha for multiple planets needed for a chart.
  ///
  /// [transits] - Map of planets to their house positions from Moon
  /// [moonNakshatra] - Current Moon's nakshatra (number or name)
  ///
  /// Returns list of [VedhaResult].
  Future<List<VedhaResult>> calculateMultipleGocharaVedha({
    required Map<dynamic, int> transits,
    required dynamic moonNakshatra,
  }) async {
    _ensureInitialized();

    final int nakNumber = moonNakshatra is int
        ? moonNakshatra
        : _getNakshatraNumber(moonNakshatra.toString());

    final Map<Planet, int> resolvedTransits = {};
    transits.forEach((key, value) {
      final p = key is Planet ? key : Planet.fromName(key.toString());
      if (p != null) resolvedTransits[p] = value;
    });

    return _gocharaVedhaService!.calculateMultipleVedha(
      transits: resolvedTransits,
      moonNakshatra: nakNumber,
    );
  }

  /// Checks if there's mutual Vedha between two planets.
  ///
  /// Mutual Vedha occurs when two planets obstruct each other,
  /// effectively canceling out both results.
  ///
  /// [planet1] - First planet (Planet or name)
  /// [house1] - First planet's house from Moon
  /// [planet2] - Second planet (Planet or name)
  /// [house2] - Second planet's house from Moon
  ///
  /// Returns true if there's mutual obstruction
  bool hasMutualVedha(
    dynamic planet1,
    int house1,
    dynamic planet2,
    int house2,
  ) {
    _ensureInitialized();
    final p1 = planet1 is Planet
        ? planet1
        : Planet.fromName(planet1.toString());
    final p2 = planet2 is Planet
        ? planet2
        : Planet.fromName(planet2.toString());

    if (p1 == null || p2 == null) return false;

    return _gocharaVedhaService!.hasMutualVedha(p1, house1, p2, house2);
  }

  /// Finds the best transit periods without Vedha.
  ///
  /// [transitsOverTime] - List of transit snapshots with dates
  ///
  /// Returns list of favorable periods without obstruction
  List<FavorablePeriod> findFavorablePeriodsWithoutVedha(
    List<TransitSnapshot> transitsOverTime,
  ) {
    _ensureInitialized();
    return _gocharaVedhaService!.findFavorablePeriodsWithoutVedha(
      transitsOverTime,
    );
  }

  /// Gets remedial measures for Vedha.
  ///
  /// [vedhaResult] - The Vedha result to get remedies for
  ///
  /// Returns list of remedial suggestions
  List<String> getVedhaRemedies(VedhaResult vedhaResult) {
    _ensureInitialized();
    return _gocharaVedhaService!.getVedhaRemedies(vedhaResult);
  }

  /// Gets the Samvatsara (60-year Jupiter cycle) name for a given year.
  ///
  /// The Samvatsara is based on the 60-year cycle of Jupiter's transit
  /// through the zodiac.
  ///
  /// [dateTime] - The date to calculate for
  /// [location] - Geographic location
  ///
  /// Returns the Samvatsara name (e.g., 'Prabhava', 'Vibhava', etc.)
  Future<String> getSamvatsara({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      return await _masaService!.getSamvatsara(
        dateTime: dateTime,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get Samvatsara: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets Samvat information (Vikram Samvat, Shaka Samvat, Gujarati Samvat, Samvatsara).
  ///
  /// [dateTime] - The date to calculate for
  /// [location] - Geographic location
  Future<SamvatInfo> getSamvatInfo({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      return await _masaService!.getSamvatInfo(
        dateTime: dateTime,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get Samvat info: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets the solar half-year (Ayana: Uttarayana or Dakshinayana).
  ///
  /// [dateTime] - The date to calculate for
  /// [location] - Geographic location
  Future<Ayana> getAyana({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      return await _masaService!.getAyana(
        dateTime: dateTime,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get Ayana: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets the solar date (Pravishte / Gata - solar day and solar sign month).
  ///
  /// [dateTime] - The date to calculate for
  /// [location] - Geographic location
  Future<PravishteInfo> getPravishte({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      return await _masaService!.getPravishte(
        dateTime: dateTime,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get Pravishte: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets a list of all lunar months for a given year.
  ///
  /// Useful for generating a lunar calendar or displaying month transitions.
  ///
  /// [year] - The Gregorian year
  /// [location] - Geographic location
  /// [type] - Lunar month system to use
  Future<List<MasaInfo>> getMasaListForYear({
    required int year,
    required GeographicLocation location,
    MasaType type = MasaType.amanta,
  }) async {
    _ensureInitialized();

    try {
      return await _masaService!.getMasaListForYear(
        year: year,
        location: location,
        type: type,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get Masa list: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets the Hindu season (Ritu) based on the lunar month.
  ///
  /// [masaInfo] - The MasaInfo containing the lunar month
  ///
  /// Returns the corresponding Ritu.
  Ritu getRitu(MasaInfo masaInfo) {
    _ensureInitialized();
    return _masaService!.getRitu(masaInfo);
  }

  /// Gets detailed Ritu (season) information for a specific date.
  ///
  /// [dateTime] - The date to check
  /// [location] - Geographic location
  ///
  /// Returns detailed Ritu information including description and characteristics.
  Future<RituInfo> getRituDetails({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      return await _masaService!.getRituDetails(
        dateTime: dateTime,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get Ritu details: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Calculates house cusps and ascendant/midheaven.
  ///
  /// [dateTime] - The date and time for calculation
  /// [location] - Geographic location
  /// [houseSystem] - House system ('P' = Placidus, 'K' = Koch, 'W' = Whole Sign, etc.)
  ///
  /// Returns a map with 'cusps' and 'ascmc' arrays.
  Future<Map<String, List<double>>> calculateHouses({
    required DateTime dateTime,
    required GeographicLocation location,
    String houseSystem = 'P',
  }) async {
    _ensureInitialized();

    try {
      return await _ephemerisService!.calculateHouses(
        dateTime: dateTime,
        location: location,
        houseSystem: houseSystem,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate houses: ${e.toString()}',
        originalError: e,
      );
    }
  }

  // ============================================================
  // ABHIJIT NAKSHATRA
  // ============================================================

  /// Gets Nakshatra information including Abhijit (28th Nakshatra).
  ///
  /// Abhijit is the intercalary 28th nakshatra that spans from
  /// 6°40' to 10°53'20" in Capricorn (Uttara Ashadha).
  /// It's considered highly auspicious and ruled by Lord Brahma.
  ///
  /// [dateTime] - The date and time for calculation
  /// [location] - Geographic location
  ///
  /// Returns [NakshatraInfo] with:
  /// - Nakshatra name (0-27 for standard, 28 for Abhijit)
  /// - Ruling planet
  /// - Pada (1-4)
  /// - Whether it's Abhijit
  /// - Abhijit portion (0.0-1.0 if in Abhijit)
  ///
  /// Example:
  /// ```dart
  /// final nakshatra = await jyotish.getNakshatraWithAbhijit(
  ///   dateTime: DateTime.now(),
  ///   location: location,
  /// );
  /// print('Nakshatra: ${nakshatra.name}');
  /// if (nakshatra.isAbhijit) {
  ///   print('In auspicious Abhijit Nakshatra!');
  /// }
  /// ```
  Future<NakshatraInfo> getNakshatraWithAbhijit({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      return await _masaService!.getNakshatraWithAbhijit(
        dateTime: dateTime,
        location: location,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get Nakshatra with Abhijit: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Checks if a given longitude is within Abhijit Nakshatra.
  ///
  /// Abhijit spans from 276°40' to 286°40' (6°40' to 10°40' Capricorn).
  ///
  /// [longitude] - The longitude in degrees (0-360)
  ///
  /// Returns true if the longitude falls within Abhijit's range.
  bool isInAbhijitNakshatra(double longitude) {
    var normalized = longitude % 360;
    if (normalized < 0) normalized += 360;
    return normalized >= NakshatraInfo.abhijitStart &&
        normalized < NakshatraInfo.abhijitEnd;
  }

  /// Gets the Abhijit Nakshatra boundaries.
  ///
  /// Returns a tuple with (startLongitude, endLongitude) in degrees.
  (double start, double end) getAbhijitBoundaries() {
    return (NakshatraInfo.abhijitStart, NakshatraInfo.abhijitEnd);
  }

  /// Calculates Nakshatra information for any planet at a given date/time.
  ///
  /// This is a general method that can calculate nakshatra for any planet,
  /// not just the Moon. Useful for analyzing planetary positions in nakshatras.
  ///
  /// [planet] - The planet to calculate nakshatra for
  /// [dateTime] - The date and time for calculation
  /// [location] - Geographic location
  ///
  /// Returns [NakshatraInfo] with:
  /// - Nakshatra name and number (1-27)
  /// - Ruling planet (deity)
  /// - Pada (quarter, 1-4)
  /// - Longitude within nakshatra
  ///
  /// Example:
  /// ```dart
  /// final sunNakshatra = await jyotish.getNakshatraForPlanet(
  ///   planet: Planet.sun,
  ///   dateTime: DateTime.now(),
  ///   location: location,
  /// );
  /// print('Sun in ${sunNakshatra.name}, Pada ${sunNakshatra.pada}');
  /// ```
  Future<NakshatraInfo> getNakshatraForPlanet({
    required Planet planet,
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();

    try {
      final position = await _ephemerisService!.calculatePlanetPosition(
        planet: planet,
        dateTime: dateTime,
        location: location,
        flags: CalculationFlags.defaultFlags(),
      );

      return _masaService!.calculateNakshatraFromLongitude(position.longitude);
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to get Nakshatra for ${planet.displayName}: ${e.toString()}',
        originalError: e,
      );
    }
  }

  /// Gets whether library has been initialized.
  bool get isInitialized => _isInitialized;

  /// Calculates Abhijit Muhurta (the victorious midday period).
  ///
  /// [date] - Date to calculate for
  /// [location] - Geographic location
  Future<AbhijitMuhurta> calculateAbhijitMuhurta({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return _panchangaService!.calculateAbhijitMuhurta(
      date: date,
      location: location,
    );
  }

  /// Calculates Brahma Muhurta (the auspicious pre-dawn period).
  ///
  /// [date] - Date to calculate for
  /// [location] - Geographic location
  Future<BrahmaMuhurta> calculateBrahmaMuhurta({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return _panchangaService!.calculateBrahmaMuhurta(
      date: date,
      location: location,
    );
  }

  /// Calculates nighttime inauspicious periods (Nighttime Rahu Kaal equivalent).
  ///
  /// [date] - Date to calculate for
  /// [location] - Geographic location
  Future<NighttimeInauspiciousPeriods> calculateNighttimeInauspicious({
    required DateTime date,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return _panchangaService!.calculateNighttimeInauspicious(
      date: date,
      location: location,
    );
  }

  /// Gets the exact junction (change point) of a specific Tithi.
  ///
  /// [targetTithiNumber] - The Tithi number (1-30)
  /// [startDate] - Start date to search from
  /// [location] - Geographic location
  Future<DateTime> getTithiJunction({
    required int targetTithiNumber,
    required DateTime startDate,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return _panchangaService!.getTithiJunction(
      targetTithiNumber: targetTithiNumber,
      startDate: startDate,
      location: location,
    );
  }

  /// Gets the exact junction (change point) of a specific Nakshatra.
  Future<DateTime> getNakshatraJunction({
    required int targetNakshatraNumber,
    required DateTime startDate,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return _panchangaService!.getNakshatraJunction(
      targetNakshatraNumber: targetNakshatraNumber,
      startDate: startDate,
      location: location,
    );
  }

  /// Gets the exact junction (change point) of a specific Yoga.
  Future<DateTime> getYogaJunction({
    required int targetYogaNumber,
    required DateTime startDate,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return _panchangaService!.getYogaJunction(
      targetYogaNumber: targetYogaNumber,
      startDate: startDate,
      location: location,
    );
  }

  /// Gets detailed Moon phase information.
  ///
  /// [dateTime] - Date and time for the calculation
  /// [location] - Geographic location
  Future<MoonPhaseDetails> getMoonPhaseDetails({
    required DateTime dateTime,
    required GeographicLocation location,
  }) async {
    _ensureInitialized();
    return _panchangaService!.getMoonPhaseDetails(
      dateTime: dateTime,
      location: location,
    );
  }

  /// Gets the PanchangaService for advanced Panchanga calculations.
  ///
  /// Most methods are available directly on the [Jyotish] class.
  /// Access this service only for specialized operations.
  PanchangaService get panchangaService {
    _ensureInitialized();
    return _panchangaService!;
  }

  // ============================================================
  // SUDARSHAN CHAKRA ANALYSIS
  // ============================================================

  /// Calculates Sudarshan Chakra strength analysis.
  ///
  /// Sudarshan Chakra evaluates houses and planets from three perspectives:
  /// 1. Lagna (Ascendant) - The rising sign at birth
  /// 2. Chandra (Moon) - The Moon's sign position
  /// 3. Surya (Sun) - The Sun's sign position
  ///
  /// A house or planet is considered strong if it holds favorable positions
  /// across all three reference points.
  ///
  /// [chart] - A pre-calculated Vedic birth chart
  ///
  /// Returns a [SudarshanChakraResult] containing strength analysis
  /// for all 12 houses and all planets.
  ///
  /// Example:
  /// ```dart
  /// final chart = await jyotish.calculateVedicChart(
  ///   dateTime: DateTime(1990, 5, 15, 14, 30),
  ///   location: location,
  /// );
  ///
  /// final sudarshan = jyotish.calculateSudarshanChakra(chart);
  /// print('Overall Strength: ${sudarshan.overallStrength}%');
  /// print('Strong Houses: ${sudarshan.strongHouses}');
  ///
  /// for (final entry in sudarshan.planetStrengths.entries) {
  ///   print('${entry.key.displayName}: ${entry.value.category.name}');
  /// }
  /// ```
  SudarshanChakraResult calculateSudarshanChakra(VedicChart chart) {
    _ensureInitialized();
    return _sudarshanChakraService!.calculateSudarshanChakra(chart);
  }

  // ============================================================
  // HOUSE STRENGTH (VIMSOPAKA BALA)
  // ============================================================

  /// Calculates enhanced Bhava Bala with Vimsopaka integration.
  Future<Map<int, EnhancedBhavaBalaResult>> getEnhancedBhavaBala(
    VedicChart chart,
  ) async {
    _ensureInitialized();
    return await _houseStrengthService!.calculateEnhancedBhavaBala(chart);
  }

  /// Calculates Vimsopaka Bala (divisional chart strength).
  Map<Planet, VimsopakaBalaResult> getVimsopakaBala(VedicChart chart) {
    _ensureInitialized();
    return _houseStrengthService!.calculateVimsopakaBala(chart);
  }

  /// Calculates Vimsopaka Bala asynchronously using an isolate.
  Future<Map<Planet, VimsopakaBalaResult>> getVimsopakaBalaAsync(
    VedicChart chart,
  ) async {
    _ensureInitialized();
    return await _houseStrengthService!.calculateVimsopakaBalaAsync(chart);
  }

  /// Extracts the house strength summary from Bhava Bala results.
  HouseStrengthSummary getHouseStrengthSummary(
    Map<int, EnhancedBhavaBalaResult> results,
  ) {
    _ensureInitialized();
    return _houseStrengthService!.getHouseStrengthSummary(results);
  }

  // ============================================================
  // NADI ASTROLOGY
  // ============================================================

  /// Calculates the Nadi chart for a given Vedic chart.
  NadiChart calculateNadiChart(VedicChart chart) {
    _ensureInitialized();
    return _nadiService!.calculateNadiChart(chart);
  }

  /// Gets Nadi information from a specific longitude.
  NadiInfo getNadiFromLongitude(double longitude) {
    _ensureInitialized();
    return _nadiService!.getNadiFromLongitude(longitude);
  }

  /// Gets the Nadi interpretation for a given Nadi number.
  String getNadiInterpretation(int nadiNumber) {
    _ensureInitialized();
    return _nadiService!.getNadiInterpretation(nadiNumber);
  }

  /// Identifies the Nadi seed based on Nakshatra and Pada.
  NadiSeedResult identifyNadiSeed(int nakshatraNumber, int pada) {
    _ensureInitialized();
    return _nadiService!.identifyNadiSeed(nakshatraNumber, pada);
  }

  // ============================================================
  // PROGENY (CHILD) ANALYSIS
  // ============================================================

  /// Analyzes progeny prospects based on the chart.
  ProgenyResult analyzeProgeny(VedicChart chart) {
    _ensureInitialized();
    return _progenyService!.analyzeProgeny(chart);
  }

  /// Analyzes the D7 (Saptamsa) chart for progeny.
  D7Analysis analyzeD7Chart(VedicChart chart) {
    _ensureInitialized();
    return _progenyService!.analyzeD7Chart(chart);
  }

  /// Analyzes the strength of the 5th house for children.
  FifthHouseStrength analyzeFifthHouse(VedicChart chart) {
    _ensureInitialized();
    return _progenyService!.analyzeFifthHouse(chart);
  }

  /// Analyzes Jupiter's condition for child prospects.
  JupiterCondition analyzeJupiterCondition(VedicChart chart) {
    _ensureInitialized();
    return _progenyService!.analyzeJupiterCondition(chart);
  }

  /// Detects favorable child yogas in the chart.
  List<ChildYoga> detectChildYogas(VedicChart chart) {
    _ensureInitialized();
    return _progenyService!.detectChildYogas(chart);
  }

  /// Detects general natal, Raja, and Nabhasa yogas in the chart.
  List<NatalYoga> detectNatalYogas(VedicChart chart) {
    _ensureInitialized();
    return _yogaService!.detectNatalYogas(chart);
  }

  // ============================================================
  // MARRIAGE COMPATIBILITY (KUNDLI MILAN)
  // ============================================================

  /// Calculates compatibility between two charts.
  CompatibilityResult calculateCompatibility(
    VedicChart boyChart,
    VedicChart girlChart,
  ) {
    _ensureInitialized();
    return _compatibilityService!.calculateCompatibility(boyChart, girlChart);
  }

  /// Calculates Vashya compatibility score (0-2 pts).
  int calculateVashya(VedicChart boyChart, VedicChart girlChart) {
    _ensureInitialized();
    return _compatibilityService!.calculateVashya(boyChart, girlChart);
  }

  /// Calculates Yoni compatibility score (0-4 pts) between two Nakshatras.
  int calculateYoni(String boyNakshatra, String girlNakshatra) {
    _ensureInitialized();
    return _compatibilityService!.calculateYoni(boyNakshatra, girlNakshatra);
  }

  /// Calculates Dasha compatibility between two charts.
  DashaCompatibility calculateDashaCompatibility(
    VedicChart boyChart,
    VedicChart girlChart,
  ) {
    _ensureInitialized();
    return _compatibilityService!.calculateDashaCompatibility(
      boyChart,
      girlChart,
    );
  }

  /// Checks for all doshas (Nadi, Bhakoot, Manglik) between two charts.
  DoshaCheck checkDoshas(VedicChart boyChart, VedicChart girlChart) {
    _ensureInitialized();
    return _compatibilityService!.checkDoshas(boyChart, girlChart);
  }

  /// Calculates Guna Milan (Ashtakoota) scores.
  GunaScores calculateGunaMilan(VedicChart boyChart, VedicChart girlChart) {
    _ensureInitialized();
    return _compatibilityService!.calculateGunaMilan(boyChart, girlChart);
  }

  /// Checks for Manglik Dosha in a chart.
  ManglikDoshaResult checkManglikDosha(VedicChart chart) {
    _ensureInitialized();
    return _compatibilityService!.checkManglikDosha(chart);
  }

  /// Checks for Nadi Dosha between two charts.
  NadiDoshaResult checkNadiDosha(VedicChart boyChart, VedicChart girlChart) {
    _ensureInitialized();
    return _compatibilityService!.checkNadiDosha(boyChart, girlChart);
  }

  /// Checks for Bhakoot Dosha between two charts.
  BhakootDoshaResult checkBhakootDosha(
    VedicChart boyChart,
    VedicChart girlChart,
  ) {
    _ensureInitialized();
    return _compatibilityService!.checkBhakootDosha(boyChart, girlChart);
  }

  /// Analyzes a chart and produces a full report of natal doshas.
  FullDoshaReport checkNatalDoshas(VedicChart chart) {
    _ensureInitialized();
    return _doshaService!.calculateFullDoshaReport(chart);
  }

  /// Checks for Kala Sarpa Dosha in a chart.
  KalaSarpaDoshaResult checkKalaSarpaDosha(VedicChart chart) {
    _ensureInitialized();
    return _doshaService!.checkKalaSarpaDosha(chart);
  }

  /// Checks for Manglik Dosha using BV Raman's 17 exceptions.
  ManglikDoshaResult checkManglikDoshaWithRamanExceptions(VedicChart chart) {
    _ensureInitialized();
    return _doshaService!.checkManglikDoshaWithRamanExceptions(chart);
  }

  /// Checks for Pitru Dosha in a chart.
  PitruDoshaResult checkPitruDosha(VedicChart chart) {
    _ensureInitialized();
    return _doshaService!.checkPitruDosha(chart);
  }

  /// Checks for Guru Chandala Dosha in a chart.
  GuruChandalaDoshaResult checkGuruChandalaDosha(VedicChart chart) {
    _ensureInitialized();
    return _doshaService!.checkGuruChandalaDosha(chart);
  }

  /// Checks for Ganda Moola Dosha in a chart.
  GandaMoolaDoshaResult checkGandaMoolaDosha(VedicChart chart) {
    _ensureInitialized();
    return _doshaService!.checkGandaMoolaDosha(chart);
  }

  /// Checks for Kalathra Dosha in a chart.
  KalathraDoshaResult checkKalathraDosha(VedicChart chart) {
    _ensureInitialized();
    return _doshaService!.checkKalathraDosha(chart);
  }

  /// Checks for Ghata Dosha (Mars/Saturn conjunction) in a chart.
  ConjunctionDoshaResult checkGhataDosha(VedicChart chart) {
    _ensureInitialized();
    return _doshaService!.checkGhataDosha(chart);
  }

  /// Checks for Shrapit Dosha (Saturn/Rahu conjunction) in a chart.
  ConjunctionDoshaResult checkShrapitDosha(VedicChart chart) {
    _ensureInitialized();
    return _doshaService!.checkShrapitDosha(chart);
  }

  // ============================================================
  // BHAVA CHALIT (CUSPAL CHART)
  // ============================================================

  /// Computes the Bhava Chalit (Cuspal) chart from an existing Vedic chart.
  ///
  /// In Bhava Chalit each house boundary is the midpoint between adjacent
  /// cusps rather than a fixed 30° sign boundary. This redistribution is
  /// most significant with non-Whole-Sign house systems (Placidus, Koch…)
  /// and is crucial for transit and dasha result timing.
  ///
  /// [chart] — A previously calculated [VedicChart]. Any house system is
  /// supported; for Whole Sign the result will differ only for planets
  /// very close to cusp boundaries.
  ///
  /// Returns a [BhavaChalit] with 12 bhavas and their planet lists.
  /// Check [BhavaChalit.shiftedPlanets] to quickly see which planets
  /// moved house compared to the Rashi chart.
  ///
  /// Example:
  /// ```dart
  /// final rashiChart = await jyotish.calculateVedicChart(
  ///   dateTime: birthDateTime,
  ///   location: location,
  ///   houseSystem: 'P', // Placidus — differences are most visible
  /// );
  /// final chalit = jyotish.getBhavaChalit(rashiChart);
  ///
  /// for (final s in chalit.shiftedPlanets) {
  ///   print('${s.planet.displayName}: Rashi H${s.rashiHouse} → Chalit H${s.bhavaHouse}');
  /// }
  /// ```
  BhavaChalit getBhavaChalit(VedicChart chart) {
    _ensureInitialized();
    return _bhavaChalitService!.calculateBhavaChalit(chart);
  }

  // ============================================================
  // PANCHA-VARGEEYA MAITRI (5-FOLD PLANETARY FRIENDSHIP)
  // ============================================================

  /// Returns the complete 7×7 relationship matrix for all traditional
  /// planets in the given chart, including:
  ///
  /// - **Naisargika Maitri** (natural / permanent friendship)
  /// - **Tatkalika Maitri** (temporal / placement-based friendship)
  /// - **Panchadha Maitri** (5-fold compound = the combination of both)
  ///
  /// The result is a nested map: `planet → otherPlanet → PlanetaryRelationship`.
  /// This is the **matrix form** of the 5-fold friendship — use this when
  /// you want to query any pair in O(1) time. For a flat list form,
  /// see [getPlanetaryRelationships].
  ///
  /// Only the seven traditional planets (Sun–Saturn) are included;
  /// Rahu and Ketu do not participate in this system.
  ///
  /// Example:
  /// ```dart
  /// final matrix = jyotish.getPlanetaryRelationshipsMatrix(chart);
  /// final sunSaturn = matrix[Planet.sun]![Planet.saturn]!;
  /// print(sunSaturn.natural);   // enemy
  /// print(sunSaturn.temporary); // friend or enemy depending on chart
  /// print(sunSaturn.compound);  // great enemy / neutral
  /// ```
  Map<Planet, Map<Planet, PlanetaryRelationship>>
  getPlanetaryRelationshipsMatrix(VedicChart chart) {
    _ensureInitialized();
    return _planetaryRelationshipService!.getAllRelationships(chart);
  }

  /// Returns the [PlanetaryRelationship] between two specific planets
  /// in the context of [chart].
  ///
  /// [planet] — The reference planet (viewpoint).
  /// [otherPlanet] — The other planet.
  /// [chart] — The chart providing actual house placements.
  ///
  /// Example:
  /// ```dart
  /// final rel = jyotish.getPlanetaryRelationship(
  ///   Planet.jupiter, Planet.mercury, chart,
  /// );
  /// print(rel.compound); // great enemy
  /// ```
  PlanetaryRelationship getPlanetaryRelationship(
    Planet planet,
    Planet otherPlanet,
    VedicChart chart,
  ) {
    _ensureInitialized();
    return _planetaryRelationshipService!.getRelationship(
      planet,
      otherPlanet,
      chart,
    );
  }

  // ============================================================
  // GRAHA AVASTHA (PLANETARY STATES)
  // ============================================================

  /// Calculates the Avastha (state) of a specific planet.
  ///
  /// Evaluates both Baladi (age) and Jagratadi (consciousness) states.
  GrahaAvastha getGrahaAvastha(Planet planet, VedicChart chart) {
    _ensureInitialized();
    final planetInfo = chart.planets[planet];
    if (planetInfo == null) {
      throw JyotishException('Planet $planet not found in chart.');
    }
    return _grahaAvasthaService!.calculateAvastha(planetInfo);
  }

  /// Calculates Avasthas for all valid planets in a chart.
  Map<Planet, GrahaAvastha> getAllGrahaAvasthas(VedicChart chart) {
    _ensureInitialized();
    return _grahaAvasthaService!.calculateAllAvasthas(chart);
  }

  // ============================================================
  // STRENGTH SUMMARY REPORT
  // ============================================================

  /// Generates a comprehensive ChartStrengthReport for a given chart.
  Future<ChartStrengthReport> getChartStrengthReport(VedicChart chart) async {
    _ensureInitialized();
    return await _strengthReportService!.generateChartReport(chart);
  }

  /// Generates a comprehensive ChartStrengthReport for a given chart.
  /// (Alias for getChartStrengthReport)
  Future<ChartStrengthReport> getStrengthReport(VedicChart chart) async {
    return getChartStrengthReport(chart);
  }

  /// Extracts a detailed PlanetStrengthReport for a specific planet.
  Future<PlanetStrengthReport> getPlanetStrengthReport(
    Planet planet,
    VedicChart chart,
  ) async {
    _ensureInitialized();
    return await _strengthReportService!.getPlanetReport(planet, chart);
  }

  // ============================================================
  // EVENT TIMING (DASHA + TRANSIT)
  // ============================================================

  /// Analyzes a time range to find favorable windows for specific events.
  Future<List<EventTimingWindow>> findEventTimingWindows(
    EventTimingRequest request,
  ) async {
    _ensureInitialized();
    return await _eventTimingService!.findEventTimingWindows(request);
  }

  // ============================================================
  // CAREER ANALYSIS (D-10)
  // ============================================================

  /// Performs a career analysis based on the Dashamsha (D-10) chart.
  D10CareerAnalysis getD10CareerAnalysis({required VedicChart natalChart}) {
    _ensureInitialized();
    final d10 = getDivisionalChart(
      rashiChart: natalChart,
      type: DivisionalChartType.d10,
    );
    return _careerAnalysisService!.analyzeCareer(d10);
  }

  // ============================================================
  // KP ASTROLOGY
  // ============================================================

  /// Generates the complete KP 249-Division Sub-Lord table.
  ///
  /// Returns a statically or dynamically generated table of all 249 Sub-Lords.
  List<KPDivisionEntry> getKPDivisionTable() {
    _ensureInitialized();
    return _kpService!.generateKPDivisionTable();
  }

  /// Calculates complete KP data for a birth chart.
  Future<KPCalculations> getKPCalculations(
    VedicChart natalChart, {
    bool useNewAyanamsa = true,
  }) async {
    _ensureInitialized();
    return await _kpService!.calculateKPData(
      natalChart,
      useNewAyanamsa: useNewAyanamsa,
    );
  }

  // ============================================================
  // SARVATOBHADRA CHAKRA (TRANSIT VEDHA)
  // ============================================================

  /// Analyzes transits against a natal chart using Sarvatobhadra principles.
  Future<SarvatobhadraAnalysis> analyzeSarvatobhadra({
    required VedicChart natalChart,
    required dynamic transitPositions,
  }) async {
    _ensureInitialized();
    final Map<Planet, double> resolvedPositions = {};

    if (transitPositions is Map) {
      transitPositions.forEach((key, value) {
        final planet = key is Planet ? key : Planet.fromName(key.toString());
        if (planet != null) {
          if (value is double) {
            resolvedPositions[planet] = value;
          } else if (value is TransitInfo) {
            resolvedPositions[planet] = value.transitPosition.longitude;
          } else if (value is num) {
            resolvedPositions[planet] = value.toDouble();
          }
        }
      });
    }

    return _sarvatobhadraService!.analyzeTransits(
      natalChart: natalChart,
      transitPositions: resolvedPositions,
    );
  }

  // ============================================================
  // TAJAKA (ANNUAL CHART ENHANCEMENTS)
  // ============================================================

  /// Calculates Tajaka enhancements (Muntha, Sahams, Yogas) for a Varshapal chart.
  TajakaEnhancement getTajakaEnhancements({
    required VedicChart natalChart,
    required VedicChart annualChart,
    required int age,
  }) {
    _ensureInitialized();
    return _tajakaService!.calculateTajakaEnhancements(
      natalChart: natalChart,
      annualChart: annualChart,
      age: age,
    );
  }

  // ============================================================
  // PRASHNA (HORARY) CALCULATIONS
  // ============================================================

  /// Calculates the Arudha Lagna for a Prashna chart from a seed number.
  ///
  /// [seed] - A number (1–108 or 1–249) representing the moment of the query.
  ///
  /// Returns the [Rashi] corresponding to the Arudha Lagna.
  Rashi calculatePrashnaArudha(int seed) {
    _ensureInitialized();
    return _prashnaService!.calculatePrashnaArudha(seed);
  }

  /// Calculates Trisphuta, Chatursphuta, and Panchasphuta for a Prashna chart.
  ///
  /// [chart] - A [VedicChart] calculated for the moment of the query.
  ///
  /// Returns [PrashnaSphutas] with all three special points.
  Future<PrashnaSphutas> calculatePrashnaSphutas(VedicChart chart) async {
    _ensureInitialized();
    return await _prashnaService!.calculateSphutas(chart);
  }

  /// Calculates the Gulika Sphuta (Ascendant at Saturn's segment start).
  ///
  /// [chart] - A [VedicChart] calculated for the moment of the query.
  ///
  /// Returns the Gulika longitude in degrees (0–360).
  Future<double> calculateGulikaSphuta(VedicChart chart) async {
    _ensureInitialized();
    return await _prashnaService!.calculateGulikaSphuta(chart);
  }

  // ============================================================
  // AYANAMSA UTILITIES
  // ============================================================

  /// Returns the ayanamsa (sidereal offset) in degrees for a given date
  /// and ayanamsa mode.
  ///
  /// This is useful for:
  /// - Inspecting the offset applied to a chart.
  /// - Comparing different ayanamsa systems at the same date.
  /// - Verifying that a chart was calculated with the expected offset.
  ///
  /// [dateTime] — The date and time for the calculation (UTC or local).
  /// [mode] — The ayanamsa system to use (default: [SiderealMode.lahiri]).
  /// [location] — Optional location; only used if [dateTime] needs
  ///              timezone-aware conversion.
  ///
  /// Returns the ayanamsa in degrees (e.g. ~24.1° for Lahiri in 2025).
  ///
  /// Example:
  /// ```dart
  /// final lahiri   = await jyotish.getAyanamsa(dateTime: now);
  /// final kpOffset = await jyotish.getAyanamsa(
  ///   dateTime: now,
  ///   mode: SiderealMode.krishnamurtiVP291,
  /// );
  /// print('Lahiri: $lahiri°, KP: $kpOffset°');
  /// ```
  Future<double> getAyanamsa({
    required DateTime dateTime,
    SiderealMode mode = SiderealMode.lahiri,
    GeographicLocation? location,
  }) async {
    _ensureInitialized();
    try {
      return await _ephemerisService!.getAyanamsa(
        dateTime: dateTime,
        mode: mode,
        timezoneId: location?.timezone,
      );
    } catch (e) {
      if (e is JyotishException) rethrow;
      throw JyotishException(
        'Failed to calculate ayanamsa: ${e.toString()}',
        originalError: e,
      );
    }
  }

  // ============================================================
  // PANCHANG STRENGTH (CHANDRABALAM & TARABALAM)
  // ============================================================

  /// Calculates Chandrabalam (Moon strength) for all 12 Rashis.
  ///
  /// Chandrabalam indicates how favourable the current Moon position is for
  /// each Rashi (ascendant / natal Moon sign). Strong Chandrabalam supports
  /// auspicious activities; weak Chandrabalam is inauspicious.
  ///
  /// [currentMoonNakshatra] - The Moon's current Nakshatra (from [getNakshatra]).
  ///
  /// Returns [ChandrabalamInfo] with a strength level for each of the 12 Rashis.
  ///
  /// Example:
  /// ```dart
  /// final nakshatra = await jyotish.getNakshatra(dateTime: now, location: loc);
  /// final chandrabalam = jyotish.calculateChandrabalam(
  ///   currentMoonNakshatra: nakshatra,
  /// );
  /// for (final entry in chandrabalam.entries) {
  ///   print('Rashi ${entry.rashiIndex}: ${entry.level.description}');
  /// }
  /// ```
  ChandrabalamInfo calculateChandrabalam({
    required NakshatraInfo currentMoonNakshatra,
  }) {
    _ensureInitialized();
    return _panchangStrengthService!.calculateChandrabalam(
      currentMoonNakshatra: currentMoonNakshatra,
    );
  }

  /// Calculates Tarabalam (Star strength) for a specific birth Nakshatra.
  ///
  /// Tarabalam classifies the current day's Nakshatra into one of 9 Tara types
  /// (Janma, Sampat, Vipat, Kshema, Pratyak, Sadhana, Naidhana, Mitra,
  /// Param Mitra) relative to the native's birth Nakshatra.
  ///
  /// [birthNakshatraIndex] - Birth Nakshatra index (0-26, where 0 = Ashwini).
  /// [currentNakshatra] - Today's Moon Nakshatra (from [getNakshatra]).
  ///
  /// Returns [TarabalamInfo] with the Tara type and whether it is auspicious.
  ///
  /// Example:
  /// ```dart
  /// final nakshatra = await jyotish.getNakshatra(dateTime: now, location: loc);
  /// final tarabalam = jyotish.calculateTarabalam(
  ///   birthNakshatraIndex: 4, // Mrigashira = index 4
  ///   currentNakshatra: nakshatra,
  /// );
  /// print('Tara: ${tarabalam.taraType.name}');
  /// print('Auspicious: ${tarabalam.isAuspicious}');
  /// ```
  TarabalamInfo calculateTarabalam({
    required int birthNakshatraIndex,
    required NakshatraInfo currentNakshatra,
  }) {
    _ensureInitialized();
    return _panchangStrengthService!.calculateTarabalam(
      birthNakshatraIndex: birthNakshatraIndex,
      currentNakshatra: currentNakshatra,
    );
  }

  // ============================================================
  // UDAYA LAGNA (DAILY ASCENDANT PERIODS)
  // ============================================================

  /// Calculates the 12 Udaya Lagna (rising sign) periods for a full day.
  ///
  /// Each of the 12 zodiac signs rises over the horizon for approximately
  /// 2 hours during a 24-hour period starting from sunrise. These periods
  /// are used in Muhurta (electional astrology) to determine the Lagna
  /// that governs a given moment of the day.
  ///
  /// [date] - The date for which to calculate Udaya Lagnas.
  /// [location] - Geographic location.
  /// [sunrise] - The sunrise time for this date (from [getSunriseSunset]).
  ///
  /// Returns a list of [UdayaLagnaPeriod] objects, one per Lagna sign,
  /// from sunrise to the next sunrise.
  ///
  /// Example:
  /// ```dart
  /// final (sunrise, _) = await jyotish.getSunriseSunset(
  ///   date: today,
  ///   location: location,
  /// );
  /// final lagnas = await jyotish.calculateUdayaLagnas(
  ///   date: today,
  ///   location: location,
  ///   sunrise: sunrise!,
  /// );
  /// for (final lagna in lagnas) {
  ///   print('${lagna.rashiName}: ${lagna.startTime} — ${lagna.endTime}');
  /// }
  /// ```
  Future<List<UdayaLagnaPeriod>> calculateUdayaLagnas({
    required DateTime date,
    required GeographicLocation location,
    required DateTime sunrise,
    SiderealMode siderealMode = SiderealMode.lahiri,
  }) async {
    _ensureInitialized();
    return _udayaLagnaService!.calculateUdayaLagnas(
      date: date,
      location: location,
      sunrise: sunrise,
      siderealMode: siderealMode,
    );
  }

  // ============================================================
  // RITUAL ELEMENTS (MUHURTA)
  // ============================================================

  /// Calculates the ceremonial ritual elements for a day from its Panchanga.
  ///
  /// Returns Homahuti (fire-offering suitability), Agnivasa (fire residence),
  /// Shivavasa (Shiva's abode), and Kumbha Chakra — all derived from the
  /// Tithi, Nakshatra, and Vara of the given Panchanga.
  ///
  /// [panchanga] - A pre-calculated Panchanga for the day
  ///              (from [calculatePanchanga]).
  ///
  /// Returns [RitualElements] with all four ritual indicators.
  ///
  /// Example:
  /// ```dart
  /// final panchanga = await jyotish.calculatePanchanga(
  ///   dateTime: now,
  ///   location: location,
  /// );
  /// final rituals = jyotish.calculateRitualElements(panchanga: panchanga);
  /// print('Homahuti: ${rituals.homahuti.name}');
  /// print('Agnivasa: ${rituals.agnivasa}');
  /// print('Shivavasa: ${rituals.shivavasa}');
  /// print('Kumbha Chakra: ${rituals.kumbhaChakra.name}');
  /// ```
  RitualElements calculateRitualElements({required Panchanga panchanga}) {
    _ensureInitialized();
    return _ritualService!.calculateRitualElements(panchanga: panchanga);
  }

  // ============================================================
  // EXTENDED DAY PANCHANG & CALENDAR EPOCHS
  // ============================================================

  /// Gets the end time of the current Karana.
  Future<DateTime> getKaranaEndTime({
    required DateTime dateTime,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.getKaranaEndTime(
      dateTime: dateTime,
      location: location,
    );
  }

  /// Gets the exact junction of a specific Karana (1-60).
  Future<DateTime> getKaranaJunction({
    required int targetKaranaNumber,
    required DateTime startFrom,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.getKaranaJunction(
      targetKaranaNumber: targetKaranaNumber,
      startFrom: startFrom,
      location: location,
    );
  }

  /// Calculates Dinamana, Ratrimana, and Madhyahna for a Panchang day.
  Future<DayNightMetrics> calculateDayNightMetrics({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.calculateDayNightMetrics(
      date: date,
      location: location,
    );
  }

  /// Calculates Vijaya Muhurta (11th of 15 daytime Muhurtas).
  Future<PanchangaTimePeriod> calculateVijayaMuhurta({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.calculateVijayaMuhurta(
      date: date,
      location: location,
    );
  }

  /// Calculates Godhuli Muhurta (24-minute window centered on sunset).
  Future<PanchangaTimePeriod> calculateGodhuliMuhurta({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.calculateGodhuliMuhurta(
      date: date,
      location: location,
    );
  }

  /// Calculates Pratah Sandhya (pre-sunrise twilight period).
  Future<PanchangaTimePeriod> calculatePratahSandhya({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.calculatePratahSandhya(
      date: date,
      location: location,
    );
  }

  /// Calculates Sayahna Sandhya (post-sunset twilight period).
  Future<PanchangaTimePeriod> calculateSayahnaSandhya({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.calculateSayahnaSandhya(
      date: date,
      location: location,
    );
  }

  /// Calculates Nishita Muhurta (8th of 15 nighttime Muhurtas).
  Future<PanchangaTimePeriod> calculateNishitaMuhurta({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.calculateNishitaMuhurta(
      date: date,
      location: location,
    );
  }

  /// Lists all Tithi transitions from sunrise to next sunrise.
  Future<List<PanchangaTransition<TithiInfo>>> getDailyTithiTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.getDailyTithiTransitions(
      date: date,
      location: location,
    );
  }

  /// Lists all Karana transitions from sunrise to next sunrise.
  Future<List<PanchangaTransition<KaranaInfo>>> getDailyKaranaTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.getDailyKaranaTransitions(
      date: date,
      location: location,
    );
  }

  /// Lists all Moon Nakshatra transitions from sunrise to next sunrise.
  Future<List<PanchangaTransition<NakshatraInfo>>>
  getDailyNakshatraTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.getDailyNakshatraTransitions(
      date: date,
      location: location,
    );
  }

  /// Lists all Moon Nakshatra Pada transitions from sunrise to next sunrise.
  Future<List<PanchangaTransition<NakshatraInfo>>>
  getDailyNakshatraPadaTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.getDailyNakshatraPadaTransitions(
      date: date,
      location: location,
    );
  }

  /// Lists all Yoga transitions from sunrise to next sunrise.
  Future<List<PanchangaTransition<YogaInfo>>> getDailyYogaTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.getDailyYogaTransitions(
      date: date,
      location: location,
    );
  }

  /// Lists all Surya Nakshatra transitions from sunrise to next sunrise.
  Future<List<PanchangaTransition<NakshatraInfo>>>
  getDailySuryaNakshatraTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.getDailySuryaNakshatraTransitions(
      date: date,
      location: location,
    );
  }

  /// Gets the Drik Ritu (tropical solar season).
  Future<Ritu> getDrikRitu({
    required DateTime dateTime,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _masaService!.getDrikRitu(dateTime: dateTime, location: location);
  }

  /// Gets the Vedic Ayana (sidereal solar half-year).
  Future<Ayana> getVedicAyana({
    required DateTime dateTime,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _masaService!.getVedicAyana(dateTime: dateTime, location: location);
  }

  /// Gets astronomical epochs and parallel calendar dates (Kaliyuga, Kali Ahargana,
  /// JD, MJD, Rata Die, Julian Date, National Civil & Nirayana Dates).
  Future<CalendarEpochs> getCalendarEpochs({
    required DateTime dateTime,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _masaService!.getCalendarEpochs(
      dateTime: dateTime,
      location: location,
    );
  }

  /// Gets the 10-lord Mantri Mandala (Dashadhikari) for the Samvat year.
  Future<MantriMandala> getMantriMandala({
    required int gregorianYear,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _masaService!.getMantriMandala(
      gregorianYear: gregorianYear,
      location: location,
    );
  }

  /// Calculates the Rashi and exact Nakshatra Padas experiencing Ashtama Chandra.
  AshtamaChandraInfo calculateAshtamaChandra({
    required NakshatraInfo currentMoonNakshatra,
  }) {
    _ensureInitialized();
    return _panchangStrengthService!.calculateAshtamaChandra(
      currentMoonNakshatra: currentMoonNakshatra,
    );
  }

  /// Calculates 28-fold Anandadi Yoga.
  AnandadiYogaInfo getAnandadiYoga({
    required int weekday,
    required int nakshatra28Index,
  }) {
    _ensureInitialized();
    return _ritualService!.getAnandadiYoga(
      weekday: weekday,
      nakshatra28Index: nakshatra28Index,
    );
  }

  /// Calculates Tamil Yoga (Amrita / Siddha / Marana).
  TamilYogaType getTamilYoga({
    required int weekday,
    required int nakshatraNumber,
  }) {
    _ensureInitialized();
    return _ritualService!.getTamilYoga(
      weekday: weekday,
      nakshatraNumber: nakshatraNumber,
    );
  }

  /// Calculates Jeevanama (vitality index) relative to Surya Nakshatra.
  JeevanamaLevel getJeevanama({
    required int sunNakshatraNumber,
    required int moonNakshatraNumber,
  }) {
    _ensureInitialized();
    return _ritualService!.getJeevanama(
      sunNakshatraNumber: sunNakshatraNumber,
      moonNakshatraNumber: moonNakshatraNumber,
    );
  }

  /// Calculates Netrama (vision index) relative to Surya Nakshatra.
  NetramaLevel getNetrama({
    required int sunNakshatraNumber,
    required int moonNakshatraNumber,
  }) {
    _ensureInitialized();
    return _ritualService!.getNetrama(
      sunNakshatraNumber: sunNakshatraNumber,
      moonNakshatraNumber: moonNakshatraNumber,
    );
  }

  /// Calculates Bhadravasa (realm of Bhadra during Vishti Karana).
  BhadravasaLocation getBhadravasa({
    required int moonRashiIndex,
    bool isVishtiKarana = true,
  }) {
    _ensureInitialized();
    return _ritualService!.getBhadravasa(
      moonRashiIndex: moonRashiIndex,
      isVishtiKarana: isVishtiKarana,
    );
  }

  /// Calculates Nakshatra Shool direction for travel.
  NakshatraShoolInfo getNakshatraShool({required int nakshatraNumber}) {
    _ensureInitialized();
    return _ritualService!.getNakshatraShool(nakshatraNumber: nakshatraNumber);
  }

  /// Calculates Aadal and Vidaal Yoga windows.
  List<AadalVidaalYogaPeriod> calculateAadalVidaalYogas({
    required List<(int nakshatra28Index, DateTime start, DateTime end)>
    sunNakshatra28Periods,
    required List<(int nakshatra28Index, DateTime start, DateTime end)>
    moonNakshatra28Periods,
  }) {
    _ensureInitialized();
    return _muhurtaService!.calculateAadalVidaalYogas(
      sunNakshatra28Periods: sunNakshatra28Periods,
      moonNakshatra28Periods: moonNakshatra28Periods,
    );
  }

  /// Evaluates Baana (Pancha-baana).
  BaanaInfo calculateBaana({
    required int tithiNumber,
    required int weekday,
    required int nakshatraNumber,
    required int lagnaRashiIndex,
  }) {
    _ensureInitialized();
    return _muhurtaService!.calculateBaana(
      tithiNumber: tithiNumber,
      weekday: weekday,
      nakshatraNumber: nakshatraNumber,
      lagnaRashiIndex: lagnaRashiIndex,
    );
  }

  /// Evaluates the 5-day monthly Panchaka period.
  MonthlyPanchakaInfo calculateMonthlyPanchaka({
    required double moonLongitude,
    required int weekday,
  }) {
    _ensureInitialized();
    return _muhurtaService!.calculateMonthlyPanchaka(
      moonLongitude: moonLongitude,
      weekday: weekday,
    );
  }

  /// Checks whether the Moon is in Vinchhudo (Vrishchika Rashi).
  bool isVinchhudo({required double moonLongitude}) {
    _ensureInitialized();
    return _muhurtaService!.isVinchhudo(moonLongitude: moonLongitude);
  }

  /// Checks whether a Nakshatra (1-27) is a Ganda Moola Nakshatra.
  bool isGandaMoolaNakshatra({required int nakshatraNumber}) {
    _ensureInitialized();
    return _muhurtaService!.isGandaMoolaNakshatra(
      nakshatraNumber: nakshatraNumber,
    );
  }

  /// Gets Disha Shool (unfavorable travel direction) for a date.
  DishashoolInfo getDishashool({required DateTime date}) {
    _ensureInitialized();
    return _muhurtaService!.getDishashool(date: date);
  }

  /// Gets Rahu Vasa (residence of Rahu) for a Nakshatra.
  RahuVasaInfo getRahuVasa({required NakshatraInfo nakshatra}) {
    _ensureInitialized();
    return _muhurtaService!.getRahuVasa(nakshatra: nakshatra);
  }

  /// Gets Chandra Vasa (residence of Moon) from Moon longitude.
  ChandraVasaInfo getChandraVasa({required double moonLongitude}) {
    _ensureInitialized();
    return _muhurtaService!.getChandraVasa(moonLongitude: moonLongitude);
  }

  /// Evaluates Panchaka Rahita suitability for a Muhurta.
  PanchakaResult calculatePanchakaRahita({
    required int tithiNumber,
    required int weekday,
    required int nakshatraNumber,
    required int lagnaRashiIndex,
  }) {
    _ensureInitialized();
    return _muhurtaService!.calculatePanchakaRahita(
      tithiNumber: tithiNumber,
      weekday: weekday,
      nakshatraNumber: nakshatraNumber,
      lagnaRashiIndex: lagnaRashiIndex,
    );
  }

  /// Calculates Varjyam (Thyajya) inauspicious window within a Nakshatra transit.
  TimePeriod? calculateVarjyam({
    required NakshatraInfo nakshatra,
    required DateTime nakshatraStart,
    required DateTime nakshatraEnd,
  }) {
    _ensureInitialized();
    return _muhurtaService!.calculateVarjyam(
      nakshatra: nakshatra,
      nakshatraStart: nakshatraStart,
      nakshatraEnd: nakshatraEnd,
    );
  }

  /// Calculates Amrit Kalam (auspicious 4-Ghati window) within a Nakshatra transit.
  TimePeriod? calculateAmritKalam({
    required NakshatraInfo nakshatra,
    required DateTime nakshatraStart,
    required DateTime nakshatraEnd,
  }) {
    _ensureInitialized();
    return _muhurtaService!.calculateAmritKalam(
      nakshatra: nakshatra,
      nakshatraStart: nakshatraStart,
      nakshatraEnd: nakshatraEnd,
    );
  }

  /// Calculates Durmuhurtam (inauspicious 1/15th-daytime Muhurta windows).
  List<TimePeriod> calculateDurmuhurtam({
    required DateTime date,
    required DateTime sunrise,
    required DateTime sunset,
  }) {
    _ensureInitialized();
    return _muhurtaService!.calculateDurmuhurtam(
      date: date,
      sunrise: sunrise,
      sunset: sunset,
    );
  }

  /// Calculates special Muhurta Yogas (Sarvartha Siddhi, Amrit Siddhi, Guru/Ravi Pushya,
  /// Dwi/Tri Pushkar, Ravi Yoga, Jwalamukhi Yoga).
  List<SpecialYoga> calculateSpecialYogas({
    required DateTime date,
    required DateTime sunrise,
    required List<(int tithiNumber, DateTime start, DateTime end)> tithiPeriods,
    required List<(int nakshatraNumber, DateTime start, DateTime end)>
    nakshatraPeriods,
    List<(int nakshatraNumber, DateTime start, DateTime end)>?
    sunNakshatraPeriods,
    List<(int lagnaRashiIndex, DateTime start, DateTime end)>? lagnaPeriods,
  }) {
    _ensureInitialized();
    return _muhurtaService!.calculateSpecialYogas(
      date: date,
      sunrise: sunrise,
      tithiPeriods: tithiPeriods,
      nakshatraPeriods: nakshatraPeriods,
      sunNakshatraPeriods: sunNakshatraPeriods,
      lagnaPeriods: lagnaPeriods,
    );
  }

  /// Classifies Tithi occurrence across consecutive sunrises (Normal, Adhika, or Kshaya).
  Future<TithiOccurrenceType> getTithiOccurrenceType({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.getTithiOccurrenceType(
      date: date,
      location: location,
    );
  }

  /// Gets the Barhaspatya Samvatsara transition timestamp for [gregorianYear].
  SamvatsaraTransition getSamvatsaraTransition({required int gregorianYear}) {
    _ensureInitialized();
    return _masaService!.getSamvatsaraTransition(gregorianYear: gregorianYear);
  }

  /// Gets the presiding Homahuti planetary deity (Agni Chakra).
  Planet getHomahutiDeity({
    required int weekday,
    required int nakshatraNumber,
  }) {
    _ensureInitialized();
    return _ritualService!.getHomahutiDeity(
      weekday: weekday,
      nakshatraNumber: nakshatraNumber,
    );
  }

  /// Calculates Surya Baana from the Sun's sidereal longitude (0-360°).
  BaanaInfo calculateSuryaBaana({required double sunLongitude}) {
    _ensureInitialized();
    return _muhurtaService!.calculateSuryaBaana(sunLongitude: sunLongitude);
  }

  /// Lists all 1-based birth Nakshatra numbers (1-27) with auspicious Tarabalam.
  List<int> getGoodTarabalamNakshatras({
    required NakshatraInfo currentMoonNakshatra,
  }) {
    _ensureInitialized();
    return _panchangStrengthService!.getGoodTarabalamNakshatras(
      currentMoonNakshatra: currentMoonNakshatra,
    );
  }

  /// Lists all Surya Nakshatra Pada transitions during the Panchang day.
  Future<List<PanchangaTransition<NakshatraInfo>>>
  getDailySuryaPadaTransitions({
    required DateTime date,
    required GeographicLocation location,
  }) {
    _ensureInitialized();
    return _panchangaService!.getDailySuryaPadaTransitions(
      date: date,
      location: location,
    );
  }

  /// Builds the full sunrise-to-next-sunrise Panchaka Rahita Muhurta schedule
  /// by intersecting daily Tithi, Nakshatra, and Udaya Lagna transitions.
  Future<List<PanchakaRahitaPeriod>> getDailyPanchakaRahitaSchedule({
    required DateTime date,
    required GeographicLocation location,
    SiderealMode siderealMode = SiderealMode.lahiri,
  }) async {
    _ensureInitialized();
    final metrics = await calculateDayNightMetrics(
      date: date,
      location: location,
    );
    final tithis = await getDailyTithiTransitions(
      date: date,
      location: location,
    );
    final naks = await getDailyNakshatraTransitions(
      date: date,
      location: location,
    );
    final lagnas = await calculateUdayaLagnas(
      date: date,
      location: location,
      sunrise: metrics.sunrise,
      siderealMode: siderealMode,
    );

    final boundaries =
        <DateTime>{
              metrics.sunrise,
              metrics.nextSunrise,
              for (final t in tithis) ...[t.start, t.end],
              for (final n in naks) ...[n.start, n.end],
              for (final l in lagnas) ...[l.startTime, l.endTime],
            }
            .where(
              (dt) =>
                  !dt.isBefore(metrics.sunrise) &&
                  !dt.isAfter(metrics.nextSunrise),
            )
            .toList()
          ..sort();

    final vara = await getVara(dateTime: metrics.sunrise, location: location);
    final weekday1Based = vara.weekday + 1;

    final schedule = <PanchakaRahitaPeriod>[];
    for (int i = 0; i < boundaries.length - 1; i++) {
      final start = boundaries[i];
      final end = boundaries[i + 1];
      if (!start.isBefore(end)) continue;
      final mid = start.add(
        Duration(milliseconds: end.difference(start).inMilliseconds ~/ 2),
      );

      final tithi = tithis.firstWhere(
        (t) => !mid.isBefore(t.start) && mid.isBefore(t.end),
        orElse: () => tithis.last,
      );
      final nak = naks.firstWhere(
        (n) => !mid.isBefore(n.start) && mid.isBefore(n.end),
        orElse: () => naks.last,
      );
      final lagna = lagnas.firstWhere(
        (l) => !mid.isBefore(l.startTime) && mid.isBefore(l.endTime),
        orElse: () => lagnas.last,
      );

      final res = calculatePanchakaRahita(
        tithiNumber: tithi.value.number,
        weekday: weekday1Based,
        nakshatraNumber: nak.value.number,
        lagnaRashiIndex: lagna.rashiIndex,
      );

      schedule.add(
        PanchakaRahitaPeriod(
          type: res.type,
          startTime: start,
          endTime: end,
          lagnaRashiIndex: lagna.rashiIndex,
          tithiNumber: tithi.value.number,
          nakshatraNumber: nak.value.number,
        ),
      );
    }
    return schedule;
  }

  /// Calculates the Avakahada Chakra and natal astronomical metadata.
  AvakahadaChakra calculateAvakahadaChakra({
    required VedicChart chart,
    required DateTime dateTime,
    required GeographicLocation location,
    required DateTime sunrise,
    double? ayanamsa,
    double? standardTimezoneOffsetHours,
  }) {
    _ensureInitialized();
    return const AvakahadaService().calculateAvakahada(
      chart: chart,
      dateTime: dateTime,
      location: location,
      sunrise: sunrise,
      ayanamsa: ayanamsa,
      standardTimezoneOffsetHours: standardTimezoneOffsetHours,
    );
  }

  /// Determines the Jaimini Ishta Devata from D-1 and D-9 (Navamsa) charts.
  IshtaDevataResult getIshtaDevata({
    required VedicChart rashiChart,
    required VedicChart navamsaChart,
  }) {
    _ensureInitialized();
    return _jaiminiService!.getIshtaDevata(
      rashiChart: rashiChart,
      navamsaChart: navamsaChart,
    );
  }

  /// Generates a 100-year chronological Sade Sati & Dhaiya (Chhoti Panoti) table.
  Future<List<LifetimeSaturnTransitEntry>> getLifetimeSadeSatiReport({
    required VedicChart natalChart,
    required GeographicLocation location,
    int years = 100,
    DateTime? startFrom,
  }) {
    _ensureInitialized();
    return _specialTransitService!.getLifetimeSadeSatiReport(
      natalChart: natalChart,
      location: location,
      years: years,
      startFrom: startFrom,
    );
  }

  /// Calculates Western planet-to-planet aspects (including minor aspects).
  List<WesternAspectInfo> calculateWesternAspects(
    VedicChart chart, {
    bool includeMinorAspects = true,
    bool includeNodesAndOuter = true,
  }) {
    _ensureInitialized();
    return _aspectService!.calculateWesternAspects(
      chart,
      includeMinorAspects: includeMinorAspects,
      includeNodesAndOuter: includeNodesAndOuter,
    );
  }

  /// Calculates Western aspects from planets onto Bhava Madhya / KP Sandhi cusps.
  List<WesternCuspAspect> calculateCuspAspects({
    required VedicChart chart,
    required List<double> cusps,
    bool includeMinorAspects = true,
  }) {
    _ensureInitialized();
    return _aspectService!.calculateCuspAspects(
      chart: chart,
      cusps: cusps,
      includeMinorAspects: includeMinorAspects,
    );
  }

  /// Generates a complete Lal Kitab report (Kundli, Teva, 9 Rinas, 35-year Dasha, Varshaphal).
  LalKitabReport analyzeLalKitab({
    required VedicChart chart,
    required DateTime birthDate,
    int? targetAge,
  }) {
    _ensureInitialized();
    return const LalKitabService().analyze(
      chart: chart,
      birthDate: birthDate,
      targetAge: targetAge,
    );
  }

  /// Calculates the 35-year Lal Kitab Mahadasha & Antardasha schedule.
  List<LalKitabMahadasha> calculateLalKitabDasha({
    required DateTime birthDate,
    int cycles = 3,
  }) {
    _ensureInitialized();
    return const LalKitabService().calculateLalKitabDasha(
      birthDate: birthDate,
      cycles: cycles,
    );
  }

  /// Computes Lal Kitab Varshaphal house placements for [age] and 12 monthly charts.
  LalKitabVarshaphalChart calculateLalKitabVarshaphal({
    required Map<Planet, int> natalHouses,
    required int age,
  }) {
    _ensureInitialized();
    return const LalKitabService().calculateLalKitabVarshaphal(
      natalHouses: natalHouses,
      age: age,
    );
  }

  /// Computes Ghaat Chakra and Anukool Bindu (favourable points).
  GhaatAndAnukoolReport calculateGhaatAndAnukool({required VedicChart chart}) {
    _ensureInitialized();
    return const GhaatChakraService().calculate(chart: chart);
  }

  /// Computes Ank Jyotish (Mulank, Bhagyank, Chaldean Namank, lucky attributes).
  NumerologyReport calculateNumerology({
    required String name,
    required DateTime birthDate,
  }) {
    _ensureInitialized();
    return const NumerologyService().calculate(
      name: name,
      birthDate: birthDate,
    );
  }

  /// Computes Gemstone, Jadi, Rudraksha, and Yantra recommendations.
  RemedialReport calculateRemedies({required VedicChart chart}) {
    _ensureInitialized();
    return const RemediesService().calculate(chart: chart);
  }

  /// Evaluates Shubh Ghadi Dasha-scoring windows for Marriage, Career, Business, or House Construction.
  List<ShubhGhadiWindow> calculateShubhGhadi({
    required VedicChart chart,
    required DashaResult vimshottariDasha,
    required ShubhGhadiCategory category,
    int minAgeYears = 18,
    int maxAgeYears = 65,
  }) {
    _ensureInitialized();
    return const ShubhGhadiService().evaluate(
      chart: chart,
      vimshottariDasha: vimshottariDasha,
      category: category,
      minAgeYears: minAgeYears,
      maxAgeYears: maxAgeYears,
    );
  }

  /// Calculates a unified [FullKundaliReport] bundling natal chart, key
  /// divisional charts (defaults to D9 and D10), Bhava Chalit, Panchanga,
  /// Shadbala, Ashtakavarga, Vimshottari Dasha, Yogas, Doshas, Upagrahas,
  /// and Special Lagnas.
  Future<FullKundaliReport> calculateFullKundaliReport({
    required DateTime dateTime,
    required GeographicLocation location,
    String houseSystem = 'W',
    CalculationFlags? flags,
    List<DivisionalChartType> vargas = const [
      DivisionalChartType.d9,
      DivisionalChartType.d10,
    ],
  }) async {
    _ensureInitialized();
    final natalChart = await calculateVedicChart(
      dateTime: dateTime,
      location: location,
      houseSystem: houseSystem,
      flags: flags,
    );
    final divisionalCharts = <DivisionalChartType, VedicChart>{
      for (final varga in vargas)
        varga: getDivisionalChart(rashiChart: natalChart, type: varga),
    };
    final bhavaChalit = getBhavaChalit(natalChart);
    final panchanga = await calculatePanchanga(
      dateTime: dateTime,
      location: location,
    );
    final shadbala = await getShadbala(natalChart);
    final ashtakavarga = calculateAshtakavarga(natalChart);
    final vimshottariDasha = await getVimshottariDasha(natalChart: natalChart);
    final yogas = detectNatalYogas(natalChart);
    final doshas = checkNatalDoshas(natalChart);
    final upagrahas = await calculateUpagrahas(natalChart);
    final specialLagnas = calculateSpecialLagnas(natalChart, panchanga.sunrise);

    return FullKundaliReport(
      natalChart: natalChart,
      divisionalCharts: divisionalCharts,
      bhavaChalit: bhavaChalit,
      panchanga: panchanga,
      shadbala: shadbala,
      ashtakavarga: ashtakavarga,
      vimshottariDasha: vimshottariDasha,
      yogas: yogas,
      doshas: doshas,
      upagrahas: upagrahas,
      specialLagnas: specialLagnas,
    );
  }

  /// Calculates daily [Panchanga] snapshots across [days] starting at [startDate].
  Future<List<Panchanga>> calculatePanchangaRange({
    required DateTime startDate,
    required int days,
    required GeographicLocation location,
    int hour = 6,
    int minute = 0,
  }) async {
    _ensureInitialized();
    return _panchangaService!.getPanchangaRange(
      startDate: startDate,
      days: days,
      location: location,
      hour: hour,
      minute: minute,
    );
  }
}

/// A facade for specialized jyotish systems.
class JyotishSystems {
  final Jyotish _jyotish;
  JyotishSystems(this._jyotish);

  ArgalaService get argala => _jyotish.argala;
  ArudhaPadaService get arudhaPada => _jyotish.arudhaPada;
  AshtakavargaService get ashtakavarga => _jyotish.ashtakavarga;
  DashaService get dasha => _jyotish.dasha;
  JaiminiService get jaimini => _jyotish.jaimini;
  KPService get kp => _jyotish.kp;
  PrashnaService get prashna => _jyotish.prashna;
  ShadbalaService get shadbala => _jyotish.shadbala;
  TajakaService get tajaka => _jyotish.tajaka;
  VarshapalService get varshapal => _jyotish.varshapal;
  MuhurtaScoringService get muhurtaScoring => _jyotish.muhurtaScoring;
  DoshaService get dosha => _jyotish.dosha;
  YogaService get yoga => _jyotish.yoga;
  GrahaYuddhaService get grahaYuddha => _jyotish.grahaYuddha;
  GocharaVedhaService get gocharaVedha => _jyotish.gocharaVedha;
  SarvatobhadraService get sarvatobhadra => _jyotish.sarvatobhadra;
  NadiService get nadi => _jyotish.nadi;
  SpecialTransitService get specialTransit => _jyotish.specialTransit;
  BhavaBalaService get bhavaBala => _jyotish.bhavaBala;
  BhavaChalitService get bhavaChalit => _jyotish.bhavaChalit;
  HouseStrengthService get houseStrength => _jyotish.houseStrength;
  GrahaAvasthaService get grahaAvastha => _jyotish.grahaAvastha;
  StrengthReportService get strengthReport => _jyotish.strengthReport;
  StrengthAnalysisService get strengthAnalysis => _jyotish.strengthAnalysis;
  PlanetaryRelationshipService get planetaryRelationship =>
      _jyotish.planetaryRelationship;
  PanchangStrengthService get panchangStrength => _jyotish.panchangStrength;
  CompatibilityService get compatibility => _jyotish.compatibility;
  CareerAnalysisService get careerAnalysis => _jyotish.careerAnalysis;
  ProgenyService get progeny => _jyotish.progeny;
  EventTimingService get eventTiming => _jyotish.eventTiming;
  SudarshanChakraService get sudarshanChakra => _jyotish.sudarshanChakra;
  HoraService get hora => _jyotish.hora;
  ChoghadiyaService get choghadiya => _jyotish.choghadiya;
  GowriPanchangamService get gowriPanchangam => _jyotish.gowriPanchangam;
  MasaService get masa => _jyotish.masa;
  SpecialLagnasService get specialLagnas => _jyotish.specialLagnas;
  UdayaLagnaService get udayaLagna => _jyotish.udayaLagna;
  RitualService get ritual => _jyotish.ritual;
  PanchangaService get panchanga => _jyotish.panchanga;
  VedicChartService get vedicChart => _jyotish.vedicChart;
  DivisionalChartService get divisionalChart => _jyotish.divisionalChart;
  AspectService get aspect => _jyotish.aspect;
  TransitService get transit => _jyotish.transit;
  MuhurtaService get muhurta => _jyotish.muhurta;
  EclipseService get eclipse => _jyotish.eclipse;
  EphemerisService get ephemeris => _jyotish.ephemeris;
}
