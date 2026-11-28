import 'package:flutter/material.dart';
import 'horse.dart';
import 'feeding.dart';
import 'my_widgets.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _ageController = TextEditingController();
  Horse horse = horses[0];
  String activity = 'Rest';
  bool pregnant = false;
  FeedingPlan? plan;
  String message = '';

  @override
  void dispose() {
    _ageController.dispose();
    super.dispose();
  }

  void updateHorse(Horse horse) {
    setState(() {
      this.horse = horse;
    });
    if (plan != null) {
      calculate();
    }
  }

  void updateActivity(String activity) {
    setState(() {
      this.activity = activity;
    });
    if (plan != null) {
      calculate();
    }
  }

  void updatePregnant(bool? value) {
    setState(() {
      pregnant = value as bool;
    });
    if (plan != null) {
      calculate();
    }
  }

  void calculate() {
    setState(() {
      try {
        int age = int.parse(_ageController.text);
        if (age < 0 || age > 40) {
          message = 'Please enter an age between 0 and 40';
          plan = null;
        } else {
          message = '';
          plan = FeedingPlan(horse, age, activity, pregnant);
        }
      } catch (e) {
        message = 'Please enter a valid age';
        plan = null;
      }
    });
  }

  void reset() {
    setState(() {
      _ageController.clear();
      activity = 'Rest';
      pregnant = false;
      plan = null;
      message = '';
    });
  }

  Widget showResult() {
    if (plan == null) {
      return const SizedBox();
    }
    return ResultCard(plan: plan!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Horse Feeding Planner'),
        actions: [
          IconButton(onPressed: reset, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(child: Image.asset(horse.image, width: 300, height: 190)),
          const SizedBox(height: 20),
          Center(child: HorseDropdown(updateHorse: updateHorse)),
          const SizedBox(height: 16),
          Center(child: AgeField(controller: _ageController)),
          const SizedBox(height: 16),
          const Center(
            child: Text('Daily activity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          ActivityRadio(activity: activity, updateActivity: updateActivity),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Checkbox(value: pregnant, onChanged: updatePregnant),
              const Text('Pregnant mare (+10%)', style: TextStyle(fontSize: 16)),
            ],
          ),
          const SizedBox(height: 10),
          Center(
            child: ElevatedButton(
              onPressed: calculate,
              child: const Text('Calculate', style: TextStyle(fontSize: 18)),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(message, style: const TextStyle(color: Colors.red, fontSize: 16)),
          ),
          const SizedBox(height: 10),
          Center(child: showResult()),
        ],
      ),
    );
  }
}
