/// Pure-Dart headless backend entry point for Jyotish calculations.
///
/// Exports all astronomical, Vedic chart, Dasha, Panchanga, Muhurta,
/// Ashtakavarga, Shadbala, KP, Jaimini, Tajaka, Nadi, Yoga, Dosha, and
/// SVG rendering APIs without any Flutter (`package:flutter/*`) dependencies.
///
/// Use this barrel in Dart servers (Dart Frog, Shelf, Serverpod), CLI tools,
/// and background isolates. For Flutter UI widgets (`VedicChartView`,
/// `VedicDigitalClock`, `VedicAnalogClock`), import `package:jyotish/widgets.dart`
/// or `package:jyotish/jyotish.dart`.
library;

// Jyotish Core
export 'package:jyotish/src/jyotish_core.dart';

// Constants
export 'package:jyotish/src/constants/planet_constants.dart';

// Exceptions
export 'package:jyotish/src/exceptions/jyotish_exception.dart';

// Models (Core)
export 'package:jyotish/src/models/calculation_flags.dart';
export 'package:jyotish/src/models/divisional_chart_type.dart';
export 'package:jyotish/src/models/geographic_location.dart';
export 'package:jyotish/src/models/planet.dart';
export 'package:jyotish/src/models/rashi.dart';
export 'package:jyotish/src/models/aspect.dart';
export 'package:jyotish/src/models/varga_configuration.dart';
export 'package:jyotish/src/models/graha_yuddha.dart';
export 'package:jyotish/src/models/prastara_result.dart';
export 'package:jyotish/src/models/special_lagnas.dart';
export 'package:jyotish/src/models/compatibility_report.dart';
export 'package:jyotish/src/models/upagrahas.dart';
export 'package:jyotish/src/models/avakahada.dart';
export 'package:jyotish/src/models/full_kundali_report.dart';
export 'package:jyotish/src/models/vedic_chart.dart';

// Astronomy
export 'package:jyotish/src/astronomy/planet_position.dart';
export 'package:jyotish/src/astronomy/ephemeris_service.dart';
export 'package:jyotish/src/astronomy/ephemeris_loader.dart';
export 'package:jyotish/src/astronomy/astrology_time_service.dart';
export 'package:jyotish/src/astronomy/udaya_lagna_service.dart';
export 'package:jyotish/src/astronomy/special_lagnas_service.dart';
export 'package:jyotish/src/astronomy/eclipse_service.dart';
export 'package:jyotish/src/astronomy/upagraha_service.dart';
export 'package:jyotish/src/astronomy/avakahada_service.dart';
export 'package:jyotish/src/astronomy/jyotish_compute.dart';

// Analysis (pure Dart + SVG)
export 'package:jyotish/src/analysis/vedic_chart_service.dart';
export 'package:jyotish/src/analysis/divisional_chart_service.dart';
export 'package:jyotish/src/analysis/aspect_service.dart';
export 'package:jyotish/src/analysis/compatibility.dart';
export 'package:jyotish/src/analysis/compatibility_service.dart';
export 'package:jyotish/src/analysis/graha_yuddha_service.dart';
export 'package:jyotish/src/analysis/career_analysis.dart';
export 'package:jyotish/src/analysis/career_analysis_service.dart';
export 'package:jyotish/src/analysis/event_timing.dart';
export 'package:jyotish/src/analysis/event_timing_service.dart';
export 'package:jyotish/src/analysis/sudarshan_chakra.dart';
export 'package:jyotish/src/analysis/sudarshan_chakra_service.dart';
export 'package:jyotish/src/analysis/progeny.dart';
export 'package:jyotish/src/analysis/progeny_service.dart';
export 'package:jyotish/src/analysis/yoga.dart';
export 'package:jyotish/src/analysis/yoga_service.dart';
export 'package:jyotish/src/analysis/chart_svg_renderer.dart';
export 'package:jyotish/src/analysis/dosha.dart';
export 'package:jyotish/src/analysis/dosha_service.dart';
export 'package:jyotish/src/analysis/ghaat_chakra_service.dart';
export 'package:jyotish/src/analysis/numerology_service.dart';
export 'package:jyotish/src/analysis/remedies_service.dart';
export 'package:jyotish/src/analysis/shubh_ghadi_service.dart';
export 'package:jyotish/src/analysis/mundane_service.dart';
export 'package:jyotish/src/analysis/yoga_rule_engine.dart';
export 'package:jyotish/src/analysis/batch_research_service.dart';

// Panchanga
export 'package:jyotish/src/panchanga/panchanga.dart';
export 'package:jyotish/src/panchanga/panchanga_service.dart';
export 'package:jyotish/src/panchanga/masa.dart';
export 'package:jyotish/src/panchanga/masa_service.dart';
export 'package:jyotish/src/panchanga/nakshatra.dart';
export 'package:jyotish/src/panchanga/vratha.dart';
export 'package:jyotish/src/panchanga/vratha_service.dart';

// Systems
export 'package:jyotish/src/systems/dasha.dart';
export 'package:jyotish/src/systems/dasha_service.dart';
export 'package:jyotish/src/systems/ashtakavarga.dart';
export 'package:jyotish/src/systems/ashtakavarga_service.dart';
export 'package:jyotish/src/systems/kp_calculations.dart';
export 'package:jyotish/src/systems/kp_service.dart';
export 'package:jyotish/src/systems/varshapal.dart';
export 'package:jyotish/src/systems/varshapal_service.dart';
export 'package:jyotish/src/systems/tajaka.dart';
export 'package:jyotish/src/systems/tajaka_service.dart';
export 'package:jyotish/src/systems/jaimini.dart';
export 'package:jyotish/src/systems/jaimini_service.dart';
export 'package:jyotish/src/systems/prashna.dart';
export 'package:jyotish/src/systems/prashna_service.dart';
export 'package:jyotish/src/systems/argala.dart';
export 'package:jyotish/src/systems/argala_service.dart';
export 'package:jyotish/src/systems/arudha_pada.dart';
export 'package:jyotish/src/systems/arudha_pada_service.dart';
export 'package:jyotish/src/systems/shadbala_service.dart';
export 'package:jyotish/src/systems/ayurdaya_service.dart';
export 'package:jyotish/src/systems/lal_kitab.dart';
export 'package:jyotish/src/systems/lal_kitab_service.dart';
export 'package:jyotish/src/systems/sphuta_service.dart';
export 'package:jyotish/src/systems/dasha_applicability_service.dart';
export 'package:jyotish/src/systems/extended_dasha_service.dart';

// Muhurta (pure Dart, excluding VedicClock Flutter widget)
export 'package:jyotish/src/muhurta/muhurta.dart';
export 'package:jyotish/src/muhurta/muhurta_service.dart';
export 'package:jyotish/src/muhurta/hora_service.dart';
export 'package:jyotish/src/muhurta/choghadiya_service.dart';
export 'package:jyotish/src/muhurta/gowri_panchangam.dart';
export 'package:jyotish/src/muhurta/gowri_panchangam_service.dart';
export 'package:jyotish/src/muhurta/chandrabalam.dart';
export 'package:jyotish/src/muhurta/tarabalam.dart';
export 'package:jyotish/src/muhurta/ritual_elements.dart';
export 'package:jyotish/src/muhurta/ritual_service.dart';
export 'package:jyotish/src/muhurta/vedic_time.dart';
export 'package:jyotish/src/muhurta/muhurta_scoring_service.dart';
export 'package:jyotish/src/muhurta/pancha_pakshi.dart';
export 'package:jyotish/src/muhurta/pancha_pakshi_service.dart';

// Transit
export 'package:jyotish/src/transit/transit.dart';
export 'package:jyotish/src/transit/transit_service.dart';
export 'package:jyotish/src/transit/special_transits.dart';
export 'package:jyotish/src/transit/special_transit_service.dart';
export 'package:jyotish/src/transit/gochara_vedha_service.dart';
export 'package:jyotish/src/transit/sarvatobhadra.dart' hide VedhaSeverity;
export 'package:jyotish/src/transit/sarvatobhadra_service.dart';
export 'package:jyotish/src/transit/classical_chakras_service.dart';

// Strength
export 'package:jyotish/src/strength/relationship.dart';
export 'package:jyotish/src/strength/planetary_relationship_service.dart';
export 'package:jyotish/src/strength/strength_analysis_service.dart';
export 'package:jyotish/src/strength/strength_report.dart';
export 'package:jyotish/src/strength/strength_report_service.dart';
export 'package:jyotish/src/strength/bhava_bala.dart';
export 'package:jyotish/src/strength/bhava_bala_service.dart';
export 'package:jyotish/src/strength/bhava_chalit.dart';
export 'package:jyotish/src/strength/bhava_chalit_service.dart';
export 'package:jyotish/src/strength/house_strength.dart';
export 'package:jyotish/src/strength/house_strength_service.dart';
export 'package:jyotish/src/strength/graha_avastha.dart';
export 'package:jyotish/src/strength/graha_avastha_service.dart';
export 'package:jyotish/src/strength/panchang_strength_service.dart';

// Nadi
export 'package:jyotish/src/nadi/nadi.dart';
export 'package:jyotish/src/nadi/nadi_service.dart';
