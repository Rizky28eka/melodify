import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../AppStyle.dart';
import 'focus_station_page.dart';
import 'workout_energy_page.dart';
import 'sleep_relax_page.dart';
import 'party_mix_page.dart';

class MoodsHubPage extends StatefulWidget {
  const MoodsHubPage({super.key});

  @override
  State<MoodsHubPage> createState() => _MoodsHubPageState();
}

class _MoodsHubPageState extends State<MoodsHubPage> {
  final List<Map<String, dynamic>> moods = [
    {"name": "Focus", "icon": Icons.psychology, "color": const Color(0xff4A90E2), "page": () => const FocusStationPage()},
    {"name": "Workout", "icon": Icons.fitness_center, "color": const Color(0xffF5A623), "page": () => const WorkoutEnergyPage()},
    {"name": "Sleep", "icon": Icons.nights_stay, "color": const Color(0xff9013FE), "page": () => const SleepRelaxPage()},
    {"name": "Party", "icon": Icons.celebration, "color": const Color(0xffD0021B), "page": () => const PartyMixPage()},
    {"name": "Chill", "icon": Icons.beach_access, "color": const Color(0xff7ED321), "page": () => const SleepRelaxPage()},
    {"name": "Travel", "icon": Icons.flight, "color": const Color(0xff50E3C2), "page": () => const WorkoutEnergyPage()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: const Text("Moods & Activities"),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: 1.1,
        ),
        itemCount: moods.length,
        itemBuilder: (context, index) {
          var mood = moods[index];
          return GestureDetector(
            onTap: () {
              Get.to(mood["page"] as Widget Function());
            },
            child: Container(
              decoration: BoxDecoration(
                color: (mood["color"] as Color).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: (mood["color"] as Color).withOpacity(0.3), width: 1),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(mood["icon"] as IconData, color: mood["color"] as Color, size: 40),
                  const SizedBox(height: 10),
                  Text(
                    mood["name"].toString(),
                    style: TextStyle(
                      color: TColor.primaryText,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
