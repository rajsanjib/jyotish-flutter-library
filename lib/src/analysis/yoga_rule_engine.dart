import 'dart:convert';

import 'package:jyotish/src/models/planet.dart';
import 'package:jyotish/src/models/rashi.dart';
import 'package:jyotish/src/models/vedic_chart.dart';

/// A single data-driven classical Yoga rule that can be loaded from JSON,
/// making it possible to scale to thousands of rules without editing Dart.
class YogaRule {
  const YogaRule({
    required this.id,
    required this.name,
    required this.category,
    required this.sourceText,
    this.verseRef = '',
    required this.description,
    this.benefits = '',
    required this.condition,
  });

  factory YogaRule.fromJson(Map<String, dynamic> json) {
    return YogaRule(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      category: json['category'] as String? ?? 'Classical',
      sourceText: json['sourceText'] as String? ?? 'Classical Jyotish',
      verseRef: json['verseRef'] as String? ?? '',
      description: json['description'] as String? ?? '',
      benefits: json['benefits'] as String? ?? '',
      condition: Map<String, dynamic>.from(
        json['condition'] as Map? ?? const {},
      ),
    );
  }

  final String id;
  final String name;
  final String category;
  final String sourceText;
  final String verseRef;
  final String description;
  final String benefits;
  final Map<String, dynamic> condition;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'sourceText': sourceText,
    'verseRef': verseRef,
    'description': description,
    'benefits': benefits,
    'condition': condition,
  };
}

/// Result of evaluating a [YogaRule] against a single [VedicChart].
class YogaRuleMatch {
  const YogaRuleMatch({
    required this.rule,
    required this.isPresent,
    required this.formingPlanets,
    required this.explanation,
  });

  final YogaRule rule;
  final bool isPresent;
  final List<Planet> formingPlanets;
  final String explanation;
}

/// Data-driven Yoga Rule Engine supporting JSON-defined composable predicates:
/// - `all`: list of child conditions (logical AND)
/// - `any`: list of child conditions (logical OR)
/// - `planetInHouse`: `{ "planet": "jupiter", "houses": [1,4,7,10] }`
/// - `planetInSign`: `{ "planet": "sun", "signs": ["aries","leo"] }`
/// - `lordInHouse`: `{ "lordOf": 1, "houses": [1,4,7,10] }`
/// - `conjunction`: `{ "planets": ["moon","mars"] }`
/// - `opposite`: `{ "planets": ["sun","moon"] }`
/// - `kendraFrom`: `{ "planet": "jupiter", "from": "moon" }`
/// - `exalted`: `{ "planet": "sun" }`
/// - `ownSign`: `{ "planet": "mars" }`
class YogaRuleEngine {
  const YogaRuleEngine();

  static const Map<Planet, Rashi> _exaltationSigns = {
    Planet.sun: Rashi.aries,
    Planet.moon: Rashi.taurus,
    Planet.mars: Rashi.capricorn,
    Planet.mercury: Rashi.virgo,
    Planet.jupiter: Rashi.cancer,
    Planet.venus: Rashi.pisces,
    Planet.saturn: Rashi.libra,
  };

  static const Map<Planet, List<Rashi>> _ownSigns = {
    Planet.sun: [Rashi.leo],
    Planet.moon: [Rashi.cancer],
    Planet.mars: [Rashi.aries, Rashi.scorpio],
    Planet.mercury: [Rashi.gemini, Rashi.virgo],
    Planet.jupiter: [Rashi.sagittarius, Rashi.pisces],
    Planet.venus: [Rashi.taurus, Rashi.libra],
    Planet.saturn: [Rashi.capricorn, Rashi.aquarius],
  };

  /// Evaluates a list of [YogaRule] objects against [chart] using a
  /// precomputed per-chart [_ChartFactIndex] for fast batch evaluation.
  List<YogaRuleMatch> evaluate(
    VedicChart chart,
    List<YogaRule> rules, {
    bool onlyPresent = true,
  }) {
    final index = _ChartFactIndex.fromChart(chart);
    final results = <YogaRuleMatch>[];
    for (final rule in rules) {
      final involved = <Planet>{};
      final notes = <String>[];
      final ok = _evalCondition(index, rule.condition, involved, notes);
      if (!onlyPresent || ok) {
        results.add(
          YogaRuleMatch(
            rule: rule,
            isPresent: ok,
            formingPlanets: involved.toList(),
            explanation: ok ? notes.join('; ') : 'Condition not satisfied',
          ),
        );
      }
    }
    return results;
  }

  /// Parses a JSON array (or `{ "rules": [...] }` object) into [YogaRule]s.
  static List<YogaRule> parseCatalog(String jsonString) {
    final decoded = jsonDecode(jsonString);
    final List<dynamic> list;
    if (decoded is List) {
      list = decoded;
    } else if (decoded is Map && decoded['rules'] is List) {
      list = decoded['rules'] as List;
    } else {
      return const [];
    }
    return list
        .whereType<Map>()
        .map((e) => YogaRule.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// Convenience helper evaluating raw JSON rule maps.
  List<YogaRuleMatch> evaluateJson(
    VedicChart chart,
    List<Map<String, dynamic>> rawRules, {
    bool onlyPresent = true,
  }) {
    return evaluate(
      chart,
      rawRules.map(YogaRule.fromJson).toList(),
      onlyPresent: onlyPresent,
    );
  }


  static Planet? _parsePlanet(Object? raw) {
    if (raw is! String) return null;
    final key = raw.trim().toLowerCase();
    return switch (key) {
      'sun' => Planet.sun,
      'moon' => Planet.moon,
      'mars' => Planet.mars,
      'mercury' => Planet.mercury,
      'jupiter' => Planet.jupiter,
      'venus' => Planet.venus,
      'saturn' => Planet.saturn,
      'rahu' || 'meannode' => Planet.meanNode,
      'ketu' => Planet.ketu,
      _ => null,
    };
  }

  static Rashi? _parseRashi(Object? raw) {
    if (raw is! String) return null;
    final key = raw.trim().toLowerCase();
    for (final r in Rashi.values) {
      if (r.name.toLowerCase() == key) return r;
    }
    return null;
  }

  bool _evalCondition(
    _ChartFactIndex chart,
    Map<String, dynamic> cond,
    Set<Planet> involved,
    List<String> notes,
  ) {
    if (cond.containsKey('all')) {
      final list = (cond['all'] as List?) ?? const [];
      for (final item in list) {
        if (!_evalCondition(
          chart,
          Map<String, dynamic>.from(item as Map),
          involved,
          notes,
        )) {
          return false;
        }
      }
      return list.isNotEmpty;
    }

    if (cond.containsKey('any')) {
      final list = (cond['any'] as List?) ?? const [];
      for (final item in list) {
        final subInvolved = <Planet>{};
        final subNotes = <String>[];
        if (_evalCondition(
          chart,
          Map<String, dynamic>.from(item as Map),
          subInvolved,
          subNotes,
        )) {
          involved.addAll(subInvolved);
          notes.addAll(subNotes);
          return true;
        }
      }
      return false;
    }

    final type = cond['type'] as String? ?? '';
    switch (type) {
      case 'planetInHouse':
        final p = _parsePlanet(cond['planet']);
        final houses = ((cond['houses'] as List?) ?? const [])
            .map((e) => e as int)
            .toSet();
        if (p == null) return false;
        final h = chart.houseOf(p);
        if (houses.contains(h)) {
          involved.add(p);
          notes.add('${p.displayName} in H$h');
          return true;
        }
        return false;

      case 'planetInSign':
        final p = _parsePlanet(cond['planet']);
        final signs = ((cond['signs'] as List?) ?? const [])
            .map(_parseRashi)
            .whereType<Rashi>()
            .toSet();
        if (p == null) return false;
        final r = chart.rashiOf(p);
        if (r != null && signs.contains(r)) {
          involved.add(p);
          notes.add('${p.displayName} in ${r.name}');
          return true;
        }
        return false;

      case 'lordInHouse':
        final lordOf = cond['lordOf'] as int?;
        final houses = ((cond['houses'] as List?) ?? const [])
            .map((e) => e as int)
            .toSet();
        if (lordOf == null || lordOf < 1 || lordOf > 12) return false;
        final lord = chart.lordOfHouse(lordOf);
        final h = chart.houseOf(lord);
        if (houses.contains(h)) {
          involved.add(lord);
          notes.add('H$lordOf lord (${lord.displayName}) in H$h');
          return true;
        }
        return false;

      case 'conjunction':
        final planets = ((cond['planets'] as List?) ?? const [])
            .map(_parsePlanet)
            .whereType<Planet>()
            .toList();
        if (planets.length < 2) return false;
        final firstHouse = chart.houseOf(planets.first);
        if (firstHouse < 1) return false;
        if (planets.every((p) => chart.houseOf(p) == firstHouse)) {
          involved.addAll(planets);
          notes.add(
            '${planets.map((p) => p.displayName).join(' + ')} conjunct in H$firstHouse',
          );
          return true;
        }
        return false;

      case 'opposite':
        final planets = ((cond['planets'] as List?) ?? const [])
            .map(_parsePlanet)
            .whereType<Planet>()
            .toList();
        if (planets.length != 2) return false;
        final h1 = chart.houseOf(planets[0]);
        final h2 = chart.houseOf(planets[1]);
        if (h1 > 0 && ((h1 - h2).abs() == 6)) {
          involved.addAll(planets);
          notes.add(
            '${planets[0].displayName} (H$h1) opposite ${planets[1].displayName} (H$h2)',
          );
          return true;
        }
        return false;

      case 'kendraFrom':
        final p = _parsePlanet(cond['planet']);
        final ref = _parsePlanet(cond['from']);
        if (p == null || ref == null) return false;
        final h1 = chart.houseOf(p);
        final h2 = chart.houseOf(ref);
        final rel = ((h1 - h2 + 12) % 12) + 1;
        if (const {1, 4, 7, 10}.contains(rel)) {
          involved
            ..add(p)
            ..add(ref);
          notes.add(
            '${p.displayName} in Kendra ($rel) from ${ref.displayName}',
          );
          return true;
        }
        return false;

      case 'exalted':
        final p = _parsePlanet(cond['planet']);
        if (p == null) return false;
        final r = chart.rashiOf(p);
        if (r != null && _exaltationSigns[p] == r) {
          involved.add(p);
          notes.add('${p.displayName} exalted in ${r.name}');
          return true;
        }
        return false;

      case 'ownSign':
        final p = _parsePlanet(cond['planet']);
        if (p == null) return false;
        final r = chart.rashiOf(p);
        if (r != null && (_ownSigns[p]?.contains(r) ?? false)) {
          involved.add(p);
          notes.add('${p.displayName} in own sign (${r.name})');
          return true;
        }
        return false;

      case 'houseFromPlanet':
        final p = _parsePlanet(cond['planet']);
        final ref = _parsePlanet(cond['from']);
        final houses = ((cond['houses'] as List?) ?? const [])
            .map((e) => e as int)
            .toSet();
        if (p == null || ref == null || houses.isEmpty) return false;
        final h1 = chart.houseOf(p);
        final h2 = chart.houseOf(ref);
        if (h1 < 1 || h2 < 1) return false;
        final rel = ((h1 - h2 + 12) % 12) + 1;
        if (houses.contains(rel)) {
          involved
            ..add(p)
            ..add(ref);
          notes.add('${p.displayName} in H$rel from ${ref.displayName}');
          return true;
        }
        return false;

      case 'parivartana':
        final pair = ((cond['houses'] as List?) ?? const [])
            .map((e) => e as int)
            .toList();
        if (pair.length != 2) return false;
        final hA = pair[0];
        final hB = pair[1];
        if (hA < 1 || hA > 12 || hB < 1 || hB > 12 || hA == hB) return false;
        final lordA = chart.lordOfHouse(hA);
        final lordB = chart.lordOfHouse(hB);
        if (chart.houseOf(lordA) == hB && chart.houseOf(lordB) == hA) {
          involved
            ..add(lordA)
            ..add(lordB);
          notes.add(
            'Exchange between H$hA (${lordA.displayName}) & H$hB (${lordB.displayName})',
          );
          return true;
        }
        return false;

      case 'lordConjunction':
        final pair = ((cond['lords'] as List?) ?? const [])
            .map((e) => e as int)
            .toList();
        if (pair.length != 2) return false;
        final lordA = chart.lordOfHouse(pair[0]);
        final lordB = chart.lordOfHouse(pair[1]);
        final hA = chart.houseOf(lordA);
        if (hA > 0 && hA == chart.houseOf(lordB)) {
          involved
            ..add(lordA)
            ..add(lordB);
          notes.add(
            'H${pair[0]} lord (${lordA.displayName}) & H${pair[1]} lord (${lordB.displayName}) in H$hA',
          );
          return true;
        }
        return false;

      case 'occupiedHouseCount':
        final minCount = cond['min'] as int? ?? 1;
        final maxCount = cond['max'] as int? ?? 7;
        final count = chart.occupiedClassicalHouseCount;
        if (count >= minCount && count <= maxCount) {
          notes.add('7 classical planets occupy $count house(s)');
          return true;
        }
        return false;

      case 'planetsInSignNature':
        final nature = (cond['nature'] as String? ?? '').toLowerCase();
        final minCount = cond['min'] as int? ?? 7;
        final targetMod = switch (nature) {
          'movable' || 'chara' => 0,
          'fixed' || 'sthira' => 1,
          'dual' || 'dviswabhava' => 2,
          _ => -1,
        };
        if (targetMod < 0) return false;
        final matching = chart.classicalByNature[targetMod] ?? const [];
        if (matching.length >= minCount) {
          involved.addAll(matching);
          notes.add('${matching.length} planet(s) in $nature signs');
          return true;
        }
        return false;

      case 'planetsInHousesCount':
        final targetHouses = ((cond['houses'] as List?) ?? const [])
            .map((e) => e as int)
            .toSet();
        final minCount = cond['min'] as int? ?? 7;
        var count = 0;
        for (final p in _ChartFactIndex.classical7) {
          if (targetHouses.contains(chart.houseOf(p))) {
            count++;
            involved.add(p);
          }
        }
        if (count >= minCount) {
          notes.add('$count planet(s) in houses $targetHouses');
          return true;
        }
        return false;

      case 'aspectBy':
        final p = _parsePlanet(cond['planet']);
        final targetHouse = cond['targetHouse'] as int?;
        if (p == null || targetHouse == null) return false;
        final h = chart.houseOf(p);
        if (h < 1) return false;
        final rel = ((targetHouse - h + 12) % 12) + 1;
        final aspects = switch (p) {
          Planet.mars => const {4, 7, 8},
          Planet.jupiter => const {5, 7, 9},
          Planet.saturn => const {3, 7, 10},
          _ => const {7},
        };
        if (aspects.contains(rel)) {
          involved.add(p);
          notes.add('${p.displayName} (H$h) aspects H$targetHouse');
          return true;
        }
        return false;

      default:
        return false;
    }
  }

  /// Starter source-cited classical rule catalog demonstrating the JSON schema.
  static const List<YogaRule> defaultClassicalRules = [
    YogaRule(
      id: 'gajakesari',
      name: 'Gajakesari Yoga',
      category: 'Raja / Fame',
      sourceText: 'Brihat Parashara Hora Shastra',
      verseRef: 'Ch. 36',
      description: 'Jupiter placed in a Kendra (1, 4, 7, 10) from the Moon.',
      benefits: 'Wisdom, lasting reputation, eloquence, and noble conduct.',
      condition: {
        'type': 'kendraFrom',
        'planet': 'jupiter',
        'from': 'moon',
      },
    ),
    YogaRule(
      id: 'chandra_mangala',
      name: 'Chandra-Mangala Yoga',
      category: 'Dhana / Wealth',
      sourceText: 'Sarvartha Chintamani',
      verseRef: 'Ch. 3',
      description: 'Moon and Mars either conjunct or in mutual 7th opposition.',
      benefits: 'Financial acumen, enterprise, and strong willpower.',
      condition: {
        'any': [
          {
            'type': 'conjunction',
            'planets': ['moon', 'mars'],
          },
          {
            'type': 'opposite',
            'planets': ['moon', 'mars'],
          },
        ],
      },
    ),
    YogaRule(
      id: 'budhaditya',
      name: 'Budhaditya Yoga',
      category: 'Intellect / Skill',
      sourceText: 'Phaladeepika',
      verseRef: 'Ch. 6',
      description: 'Sun and Mercury conjunct in the same house.',
      benefits: 'Sharp intellect, communication skill, and scholarly aptitude.',
      condition: {
        'type': 'conjunction',
        'planets': ['sun', 'mercury'],
      },
    ),
    YogaRule(
      id: 'hamsa_mahapurusha',
      name: 'Hamsa Mahapurusha Yoga',
      category: 'Pancha Mahapurusha',
      sourceText: 'Brihat Parashara Hora Shastra',
      verseRef: 'Ch. 75',
      description: 'Jupiter in own sign or exaltation in a Kendra house.',
      benefits: 'Righteousness, teaching ability, respect, and spiritual depth.',
      condition: {
        'all': [
          {
            'type': 'planetInHouse',
            'planet': 'jupiter',
            'houses': [1, 4, 7, 10],
          },
          {
            'any': [
              {'type': 'ownSign', 'planet': 'jupiter'},
              {'type': 'exalted', 'planet': 'jupiter'},
            ],
          },
        ],
      },
    ),
    YogaRule(
      id: 'malavya_mahapurusha',
      name: 'Malavya Mahapurusha Yoga',
      category: 'Pancha Mahapurusha',
      sourceText: 'Brihat Parashara Hora Shastra',
      verseRef: 'Ch. 75',
      description: 'Venus in own sign or exaltation in a Kendra house.',
      benefits: 'Artistic refinement, comforts, harmony, and charm.',
      condition: {
        'all': [
          {
            'type': 'planetInHouse',
            'planet': 'venus',
            'houses': [1, 4, 7, 10],
          },
          {
            'any': [
              {'type': 'ownSign', 'planet': 'venus'},
              {'type': 'exalted', 'planet': 'venus'},
            ],
          },
        ],
      },
    ),
    YogaRule(
      id: 'ruchaka_mahapurusha',
      name: 'Ruchaka Mahapurusha Yoga',
      category: 'Pancha Mahapurusha',
      sourceText: 'Brihat Parashara Hora Shastra',
      verseRef: 'Ch. 75',
      description: 'Mars in own sign or exaltation in a Kendra house.',
      benefits: 'Courage, leadership, strategic strength, and vitality.',
      condition: {
        'all': [
          {
            'type': 'planetInHouse',
            'planet': 'mars',
            'houses': [1, 4, 7, 10],
          },
          {
            'any': [
              {'type': 'ownSign', 'planet': 'mars'},
              {'type': 'exalted', 'planet': 'mars'},
            ],
          },
        ],
      },
    ),
    YogaRule(
      id: 'bhadra_mahapurusha',
      name: 'Bhadra Mahapurusha Yoga',
      category: 'Pancha Mahapurusha',
      sourceText: 'Brihat Parashara Hora Shastra',
      verseRef: 'Ch. 75',
      description: 'Mercury in own sign or exaltation in a Kendra house.',
      benefits: 'Eloquence, analytical mastery, trade acumen, and learning.',
      condition: {
        'all': [
          {
            'type': 'planetInHouse',
            'planet': 'mercury',
            'houses': [1, 4, 7, 10],
          },
          {
            'any': [
              {'type': 'ownSign', 'planet': 'mercury'},
              {'type': 'exalted', 'planet': 'mercury'},
            ],
          },
        ],
      },
    ),
    YogaRule(
      id: 'shasha_mahapurusha',
      name: 'Shasha Mahapurusha Yoga',
      category: 'Pancha Mahapurusha',
      sourceText: 'Brihat Parashara Hora Shastra',
      verseRef: 'Ch. 75',
      description: 'Saturn in own sign or exaltation in a Kendra house.',
      benefits: 'Discipline, authority, organizational power, and endurance.',
      condition: {
        'all': [
          {
            'type': 'planetInHouse',
            'planet': 'saturn',
            'houses': [1, 4, 7, 10],
          },
          {
            'any': [
              {'type': 'ownSign', 'planet': 'saturn'},
              {'type': 'exalted', 'planet': 'saturn'},
            ],
          },
        ],
      },
    ),
    YogaRule(
      id: 'dharma_karmadhipati',
      name: 'Dharma-Karmadhipati Indicator (9th Lord in 10th)',
      category: 'Raja / Career',
      sourceText: 'Jataka Parijata',
      verseRef: 'Ch. 7',
      description: 'Lord of the 9th house placed in the 10th house.',
      benefits: 'Alignment of fortune and vocation leading to high stature.',
      condition: {
        'type': 'lordInHouse',
        'lordOf': 9,
        'houses': [10],
      },
    ),
    YogaRule(
      id: 'kendra_trikona_lagna',
      name: 'Strong Lagna Lord in Kendra/Trikona',
      category: 'Raja / Strength',
      sourceText: 'Brihat Parashara Hora Shastra',
      verseRef: 'Ch. 41',
      description: 'Ascendant lord placed in houses 1, 4, 5, 7, 9, or 10.',
      benefits: 'Self-reliance, resilience, and supportive life direction.',
      condition: {
        'type': 'lordInHouse',
        'lordOf': 1,
        'houses': [1, 4, 5, 7, 9, 10],
      },
    ),
  ];
}

/// Precomputed per-chart lookup structure so evaluating thousands of rules
/// runs in constant time per predicate.
class _ChartFactIndex {
  _ChartFactIndex._({
    required this.houses,
    required this.rashis,
    required this.lords,
    required this.occupiedClassicalHouseCount,
    required this.classicalByNature,
  });

  static const List<Planet> classical7 = [
    Planet.sun,
    Planet.moon,
    Planet.mars,
    Planet.mercury,
    Planet.jupiter,
    Planet.venus,
    Planet.saturn,
  ];

  final Map<Planet, int> houses;
  final Map<Planet, Rashi> rashis;
  final List<Planet> lords;
  final int occupiedClassicalHouseCount;
  final Map<int, List<Planet>> classicalByNature;

  factory _ChartFactIndex.fromChart(VedicChart chart) {
    final ascSign = (((chart.ascendant % 360) + 360) % 360) ~/ 30;
    final houses = <Planet, int>{};
    final rashis = <Planet, Rashi>{};

    chart.planets.forEach((p, info) {
      final norm = ((info.longitude % 360) + 360) % 360;
      final signIdx = norm ~/ 30;
      rashis[p] = Rashi.values[signIdx];
      houses[p] = ((signIdx - ascSign + 12) % 12) + 1;
    });

    final lords = List<Planet>.generate(
      12,
      (i) => Rashi.values[(ascSign + i) % 12].lord,
    );

    final occHouses = <int>{};
    final byNature = <int, List<Planet>>{0: [], 1: [], 2: []};
    for (final p in classical7) {
      final h = houses[p];
      if (h != null) occHouses.add(h);
      final r = rashis[p];
      if (r != null) byNature[r.index % 3]!.add(p);
    }

    return _ChartFactIndex._(
      houses: houses,
      rashis: rashis,
      lords: lords,
      occupiedClassicalHouseCount: occHouses.length,
      classicalByNature: byNature,
    );
  }

  int houseOf(Planet p) => houses[p] ?? -1;
  Rashi? rashiOf(Planet p) => rashis[p];
  Planet lordOfHouse(int house) => lords[(house - 1).clamp(0, 11)];
}
