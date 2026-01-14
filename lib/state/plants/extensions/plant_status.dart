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
}