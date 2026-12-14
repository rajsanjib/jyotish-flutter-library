import 'package:jyotish/src/analysis/dosha.dart';
import 'package:jyotish/src/analysis/yoga.dart';
import 'package:jyotish/src/models/divisional_chart_type.dart';
import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/special_lagnas.dart';
import 'package:jyotish/src/models/upagrahas.dart';
import 'package:jyotish/src/models/vedic_chart.dart';
import 'package:jyotish/src/panchanga/panchanga.dart';
import 'package:jyotish/src/strength/bhava_chalit.dart';
import 'package:jyotish/src/systems/ashtakavarga.dart';
import 'package:jyotish/src/systems/dasha.dart';
import 'package:jyotish/src/systems/shadbala_service.dart';

/// Unified, JSON-serializable Kundali snapshot bundling natal chart, vargas,
/// Bhava Chalit, Panchanga, Shadbala, Ashtakavarga, Vimshottari Dasha, Yogas,
/// Doshas, Upagrahas, and Special Lagnas for API responses and local caching.
class FullKundaliReport {
  const FullKundaliReport({
    required this.natalChart,
    required this.divisionalCharts,
    required this.bhavaChalit,
    required this.panchanga,
    required this.shadbala,
    required this.ashtakavarga,
    required this.vimshottariDasha,
    required this.yogas,
    required this.doshas,
    required this.upagrahas,
    required this.specialLagnas,
  });

  final VedicChart natalChart;
  final Map<DivisionalChartType, VedicChart> divisionalCharts;
  final BhavaChalit bhavaChalit;
  final Panchanga panchanga;
  final Map<Planet, ShadbalaResult> shadbala;
  final Ashtakavarga ashtakavarga;
  final DashaResult vimshottariDasha;
  final List<NatalYoga> yogas;
  final FullDoshaReport doshas;
  final UpagrahaResult upagrahas;
  final SpecialLagnas specialLagnas;

  /// Converts the complete report to a JSON-serializable map.
  Map<String, dynamic> toJson() => {
    'natalChart': natalChart.toJson(),
    'divisionalCharts': {
      for (final e in divisionalCharts.entries) e.key.code: e.value.toJson(),
    },
    'bhavaChalit': {
      'bhavas': [
        for (final b in bhavaChalit.bhavas)
          {
            'house': b.houseNumber,
            'midCuspStart': b.midCuspStart,
            'midCuspEnd': b.midCuspEnd,
            'cusp': b.cusp,
            'planets': b.planets.map((p) => p.name).toList(),
          },
      ],
    },
    'panchanga': {
      'dateTime': panchanga.dateTime.toIso8601String(),
      'tithi': panchanga.tithi.name,
      'tithiNumber': panchanga.tithi.number,
      'paksha': panchanga.tithi.paksha.name,
      'nakshatra': panchanga.nakshatra.name,
      'nakshatraPada': panchanga.nakshatra.pada,
      'yoga': panchanga.yoga.name,
      'karana': panchanga.karana.name,
      'vara': panchanga.vara.name,
      'sunrise': panchanga.sunrise.toIso8601String(),
      'sunset': panchanga.sunset.toIso8601String(),
      if (panchanga.moonrise != null)
        'moonrise': panchanga.moonrise!.toIso8601String(),
      if (panchanga.moonset != null)
        'moonset': panchanga.moonset!.toIso8601String(),
    },
    'shadbala': {
      for (final e in shadbala.entries)
        e.key.name: {
          'sthanaBala': e.value.sthanaBala,
          'digBala': e.value.digBala,
          'kalaBala': e.value.kalaBala,
          'chestaBala': e.value.chestaBala,
          'naisargikaBala': e.value.naisargikaBala,
          'drikBala': e.value.drikBala,
          'totalBala': e.value.totalBala,
          'strengthCategory': e.value.strengthCategory.name,
          'ishtaPhala': e.value.ishtaPhala,
          'kashtaPhala': e.value.kashtaPhala,
          'netPhala': e.value.netPhala,
        },
    },
    'ashtakavarga': {
      'sarvashtakavarga': ashtakavarga.sarvashtakavarga.bindus,
      'bhinnashtakavarga': {
        for (final e in ashtakavarga.bhinnashtakavarga.entries)
          e.key.name: e.value.bindus,
      },
    },
    'vimshottariDasha': vimshottariDasha.toJson(),
    'yogas': yogas.map((y) => y.toJson()).toList(),
    'doshas': {
      'hasKalaSarpa': doshas.kalaSarpa.hasDosha,
      'hasManglik': doshas.manglik.isManglik,
      'manglikSeverity': doshas.manglik.severity,
      'hasPitru': doshas.pitru.hasDosha,
      'hasGuruChandala': doshas.guruChandala.hasDosha,
      'hasGandaMoola': doshas.gandaMoola.hasDosha,
      'hasKalathra': doshas.kalathra.hasDosha,
      'hasGhata': doshas.ghata.hasDosha,
      'hasShrapit': doshas.shrapit.hasDosha,
    },
    'upagrahas': upagrahas.toJson(),
    'specialLagnas': specialLagnas.toJson(),
  };
}
