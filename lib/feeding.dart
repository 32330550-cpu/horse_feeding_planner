import 'horse.dart';

class FeedingPlan {
  Horse horse;
  int age;
  String activity;
  bool pregnant;

  FeedingPlan(this.horse, this.age, this.activity, this.pregnant);

  double ageRate() {
    if (age < 1) {
      return 0.03;
    } else if (age <= 3) {
      return 0.025;
    }
    return 0.02;
  }

  double activityFactor() {
    if (activity == 'Light') {
      return 1.10;
    } else if (activity == 'Heavy') {
      return 1.25;
    }
    return 1.0;
  }

  double grainPercent() {
    if (activity == 'Light') {
      return 0.20;
    } else if (activity == 'Heavy') {
      return 0.35;
    }
    return 0.0;
  }

  double dailyFood() {
    double food = horse.weight * ageRate() * activityFactor();
    if (pregnant) {
      food = food * 1.10;
    }
    return food;
  }

  double grain() {
    return dailyFood() * grainPercent();
  }

  double hay() {
    return dailyFood() - grain();
  }

  double water() {
    double litres = horse.weight * 0.05;
    if (activity == 'Heavy') {
      litres = litres * 1.5;
    }
    if (pregnant) {
      litres = litres * 1.10;
    }
    return litres;
  }

  List<String> mealTimes() {
    if (age < 1) {
      return ['6:00', '9:00', '12:00', '15:00', '18:00'];
    } else if (age <= 3 || age >= 20) {
      return ['6:00', '11:00', '16:00', '21:00'];
    }
    return ['7:00', '13:00', '19:00'];
  }

  double mealSize() {
    return dailyFood() / mealTimes().length;
  }
}
