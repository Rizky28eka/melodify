import 'package:flutter/material.dart';
import '../../AppStyle.dart';

class PodcastDetailsPage extends StatelessWidget {
  const PodcastDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: const Text("Podcast Details"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset("assets/img/alb_1.png", width: 200, height: 200, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "The Daily Tech AI",
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              "by Tech Master",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Exploring the latest in artificial intelligence, from LLMs to robotics. Join us every Monday for a deep dive into the future.",
                textAlign: TextAlign.center,
                style: TextStyle(color: TColor.primaryText80, fontSize: 14),
              ),
            ),
            const SizedBox(height: 30),
            const Divider(color: Colors.white10),
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Episodes", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            _buildEpisodeTile("Ep 42: The Rise of Agents", "45 mins"),
            _buildEpisodeTile("Ep 41: Generative Video", "52 mins"),
            _buildEpisodeTile("Ep 40: Future of Chips", "38 mins"),
          ],
        ),
      ),
    );
  }

  Widget _buildEpisodeTile(String title, String duration) {
    return ListTile(
      leading: const Icon(Icons.play_circle, color: Colors.white70),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 16)),
      subtitle: Text(duration, style: const TextStyle(color: Colors.white38, fontSize: 12)),
      trailing: const Icon(Icons.download_for_offline, color: Colors.white24),
    );
  }
}
