import 'package:flutter/material.dart';
import 'horse.dart';
import 'feeding.dart';

class HorseDropdown extends StatelessWidget {
  const HorseDropdown({required this.updateHorse, super.key});

  final Function(Horse) updateHorse;

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<Horse>(
      width: 300,
      initialSelection: horses[0],
      onSelected: (horse) {
        updateHorse(horse as Horse);
      },
      dropdownMenuEntries: horses.map<DropdownMenuEntry<Horse>>((Horse horse) {
        return DropdownMenuEntry(value: horse, label: horse.toString());
      }).toList(),
    );
  }
}

class AgeField extends StatelessWidget {
  const AgeField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: const TextStyle(fontSize: 18),
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          hintText: 'Enter age in years',
        ),
      ),
    );
  }
}

class ActivityRadio extends StatelessWidget {
  const ActivityRadio({required this.activity, required this.updateActivity, super.key});

  final String activity;
  final Function(String) updateActivity;

  @override
  Widget build(BuildContext context) {
    return RadioGroup<String>(
      groupValue: activity,
      onChanged: (value) {
        if (value != null) {
          updateActivity(value);
        }
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Radio<String>(value: 'Rest'),
          const Text('Rest', style: TextStyle(fontSize: 16)),
          const SizedBox(width: 8),
          Radio<String>(value: 'Light'),
          const Text('Light', style: TextStyle(fontSize: 16)),
          const SizedBox(width: 8),
          Radio<String>(value: 'Heavy'),
          const Text('Heavy', style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  const InfoRow({required this.icon, required this.title, required this.value, super.key});

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [
            Icon(icon, color: Colors.brown),
            const SizedBox(width: 10),
            Text(title, style: const TextStyle(fontSize: 16)),
          ]),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class ResultCard extends StatelessWidget {
  const ResultCard({required this.plan, super.key});

  final FeedingPlan plan;

  @override
  Widget build(BuildContext context) {
    List<String> times = plan.mealTimes();

    return Container(
      width: 340,
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Daily plan - ${plan.horse.breed}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.brown)),
          const SizedBox(height: 10),
          InfoRow(icon: Icons.restaurant, title: 'Total food', value: '${plan.dailyFood().toStringAsFixed(1)} kg'),
          InfoRow(icon: Icons.grass, title: 'Hay', value: '${plan.hay().toStringAsFixed(1)} kg'),
          InfoRow(icon: Icons.grain, title: 'Grain', value: '${plan.grain().toStringAsFixed(1)} kg'),
          InfoRow(icon: Icons.water_drop, title: 'Water', value: '${plan.water().toStringAsFixed(1)} L'),
          InfoRow(icon: Icons.schedule, title: 'Meals per day', value: '${times.length}'),
          const SizedBox(height: 12),
          const Text('Meal times', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          SizedBox(
            height: times.length * 45.0,
            child: ListView.builder(
              itemCount: times.length,
              itemBuilder: (context, index) {
                return Container(
                  padding: const EdgeInsets.all(10),
                  color: index % 2 == 0 ? Colors.brown.shade50 : Colors.brown.shade100,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Meal ${index + 1}  -  ${times[index]}', style: const TextStyle(fontSize: 16)),
                      Text('${plan.mealSize().toStringAsFixed(1)} kg', style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
