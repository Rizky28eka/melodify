import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../AppStyle.dart';
import '../../models/artists_model.dart';

class TopArtistsAnalyticsPage extends StatefulWidget {
  const TopArtistsAnalyticsPage({super.key});

  @override
  State<TopArtistsAnalyticsPage> createState() => _TopArtistsAnalyticsPageState();
}

class _TopArtistsAnalyticsPageState extends State<TopArtistsAnalyticsPage> {
  final artistsVM = Get.put(ArtistsModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: const Text("Top Artists Analytics"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: 5,
        itemBuilder: (context, index) {
          var artist = artistsVM.allList[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: TColor.primaryText.withOpacity(0.05),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Text(
                  "${index + 1}",
                  style: TextStyle(color: TColor.primary, fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 20),
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(artist["image"].toString(), width: 60, height: 60, fit: BoxFit.cover),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        artist["name"].toString(),
                        style: TextStyle(color: TColor.primaryText, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "${(100 - index * 15)} hours listened",
                        style: TextStyle(color: TColor.primaryText80, fontSize: 14),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.trending_up, color: Colors.green),
              ],
            ),
          );
        },
      ),
    );
  }
}
