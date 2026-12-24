import 'package:jyotish/src/panchanga/panchanga.dart';

/// The five sacred birds in Pancha Pakshi Shastra.
enum PakshiBird {
  vulture('Vulture', 'Valluru'),
  owl('Owl', 'Aanthai'),
  crow('Crow', 'Kaagam'),
  cock('Cock', 'Kozhi'),
  peacock('Peacock', 'Mayil');

  const PakshiBird(this.englishName, this.tamilName);

  final String englishName;
  final String tamilName;
}

/// The five states (activities) of a bird during each Yama.
enum PakshiActivity {
  ruling('Ruling', 'Arasu', 5, true),
  eating('Eating', 'Oon', 4, true),
  walking('Walking', 'Nadai', 3, true),
  sleeping('Sleeping', 'Thuyil', 2, false),
  dying('Dying', 'Saavu', 1, false);

  const PakshiActivity(
    this.englishName,
    this.tamilName,
    this.powerRank,
    this.isAuspicious,
  );

  final String englishName;
  final String tamilName;
  final int powerRank; // 5 (strongest) to 1 (weakest)
  final bool isAuspicious;
}

/// A single 1/5th daytime or 1/5th nighttime Yama in Pancha Pakshi Shastra.
class PakshiYama {
  const PakshiYama({
    required this.yamaNumber,
    required this.isDaytime,
    required this.startTime,
    required this.endTime,
    required this.bird,
    required this.activity,
  });

  /// 1-indexed Yama within day (1-5) or night (1-5).
  final int yamaNumber;
  final bool isDaytime;
  final DateTime startTime;
  final DateTime endTime;
  final PakshiBird bird;
  final PakshiActivity activity;

  Duration get duration => endTime.difference(startTime);

  bool contains(DateTime time) =>
      !time.isBefore(startTime) && time.isBefore(endTime);

  Map<String, dynamic> toJson() => {
    'yamaNumber': yamaNumber,
    'isDaytime': isDaytime,
    'startTime': startTime.toIso8601String(),
    'endTime': endTime.toIso8601String(),
    'bird': bird.englishName,
    'activity': activity.englishName,
    'powerRank': activity.powerRank,
    'isAuspicious': activity.isAuspicious,
  };
}

/// Complete 24-hour (Sunrise-to-Sunrise) Pancha Pakshi schedule for a birth bird.
class PanchaPakshiSchedule {
  const PanchaPakshiSchedule({
    required this.date,
    required this.paksha,
    required this.birthBird,
    required this.sunrise,
    required this.sunset,
    required this.nextSunrise,
    required this.yamas,
    this.currentYama,
  });

  final DateTime date;
  final Paksha paksha;
  final PakshiBird birthBird;
  final DateTime sunrise;
  final DateTime sunset;
  final DateTime nextSunrise;
  final List<PakshiYama> yamas;
  final PakshiYama? currentYama;

  List<PakshiYama> get dayYamas => yamas.where((y) => y.isDaytime).toList();
  List<PakshiYama> get nightYamas => yamas.where((y) => !y.isDaytime).toList();

  Map<String, dynamic> toJson() => {
    'date': date.toIso8601String(),
    'paksha': paksha.name,
    'birthBird': birthBird.englishName,
    'sunrise': sunrise.toIso8601String(),
    'sunset': sunset.toIso8601String(),
    'nextSunrise': nextSunrise.toIso8601String(),
    'currentYama': currentYama?.toJson(),
    'yamas': yamas.map((y) => y.toJson()).toList(),
  };
}
