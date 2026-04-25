import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../AppStyle.dart';
import 'global_top_50_page.dart';
import 'viral_50_page.dart';

class TopChartsPage extends StatefulWidget {
  const TopChartsPage({super.key});

  @override
  State<TopChartsPage> createState() => _TopChartsPageState();
}

class _TopChartsPageState extends State<TopChartsPage> {
  final List<Map<String, dynamic>> charts = [
    {
      "name": "Global Top 50",
      "description": "Your daily update of the most played tracks right now - Global.",
      "image": "assets/img/alb_1.png",
      "color": const Color(0xff57419D),
      "page": () => const GlobalTop50Page(),
    },
    {
      "name": "Viral 50 - Global",
      "description": "Your daily update of the most viral tracks right now - Global.",
      "image": "assets/img/alb_2.png",
      "color": const Color(0xff1C7A7B),
      "page": () => const Viral50Page(),
    },
    {
      "name": "Top 50 - Indonesia",
      "description": "Your daily update of the most played tracks right now - Indonesia.",
      "image": "assets/img/alb_3.png",
      "color": const Color(0xff9D4141),
      "page": () => const GlobalTop50Page(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: Text(
          "Top Charts",
          style: TextStyle(
            color: TColor.primaryText,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: charts.length,
        itemBuilder: (context, index) {
          var chart = charts[index];
          return GestureDetector(
            onTap: () {
              Get.to(chart["page"] as Widget Function());
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              height: 160,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    chart["color"] as Color,
                    (chart["color"] as Color).withOpacity(0.5),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: (chart["color"] as Color).withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            chart["name"].toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            chart["description"].toString(),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        chart["image"].toString(),
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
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
