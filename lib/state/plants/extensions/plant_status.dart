import '../models/plant.dart';

extension PlantStatus on Plant {
  bool get isThirsty {
    return daysUntilWatering <= 0;
  }

  int get daysUntilWatering {
    final now = DateTime.now();
    final nextWatering = lastWatered.add(Duration(days: waterFrequencyDays));

    final todayMidnight = DateTime(now.year, now.month, now.day);
    final nextWateringMidnight = DateTime(nextWatering.year, nextWatering.month, nextWatering.day);

    final difference = nextWateringMidnight.difference(todayMidnight);

    return difference.inDays;
  }

  double get hydrationLevel {
    final now = DateTime.now();
    final nextWatering = lastWatered.add(Duration(days: waterFrequencyDays));

    final totalHours = Duration(days: waterFrequencyDays).inHours;
    if (totalHours == 0) return 0.0;

    final hoursLeft = nextWatering.difference(now).inHours;

    double level = hoursLeft / totalHours;

    return level.clamp(0.0, 1.0);
  }
}