import 'package:flutter/material.dart';
import '../../AppStyle.dart';

class PodcastsHubPage extends StatefulWidget {
  const PodcastsHubPage({super.key});

  @override
  State<PodcastsHubPage> createState() => _PodcastsHubPageState();
}

class _PodcastsHubPageState extends State<PodcastsHubPage> {
  final List<Map<String, String>> categories = [
    {"name": "True Crime", "image": "assets/img/alb_1.png"},
    {"name": "Tech & AI", "image": "assets/img/alb_2.png"},
    {"name": "Comedy", "image": "assets/img/alb_3.png"},
    {"name": "Self Help", "image": "assets/img/alb_4.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: const Text("Podcasts"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text("Top Categories", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            SizedBox(
              height: 120,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  var cat = categories[index];
                  return Container(
                    width: 160,
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(
                        image: AssetImage(cat["image"].toString()),
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        cat["name"].toString(),
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text("Popular Episodes", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            _buildEpisodeItem("The Daily News", "25 mins ago • 45 mins", "assets/img/alb_5.png"),
            _buildEpisodeItem("Tech Weekly", "2 hours ago • 62 mins", "assets/img/alb_6.png"),
            _buildEpisodeItem("Crime Stories", "Yesterday • 38 mins", "assets/img/alb_1.png"),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildEpisodeItem(String title, String sub, String img) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: TColor.primaryText.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(img, width: 60, height: 60, fit: BoxFit.cover),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text(sub, style: TextStyle(color: TColor.primaryText80, fontSize: 12)),
              ],
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.play_circle_outline, color: Colors.white, size: 30)),
        ],
      ),
    );
  }
}
