import 'package:flutter/material.dart';
import '../../AppStyle.dart';

class SharedPlaylistPage extends StatefulWidget {
  const SharedPlaylistPage({super.key});

  @override
  State<SharedPlaylistPage> createState() => _SharedPlaylistPageState();
}

class _SharedPlaylistPageState extends State<SharedPlaylistPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: const Text("Collaborative Playlists"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: 2,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: TColor.primaryText.withOpacity(0.05),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset("assets/img/mp_${index + 1}.png", width: 80, height: 80, fit: BoxFit.cover),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        index == 0 ? "Summer Vibes '25" : "Weekend Chill",
                        style: TextStyle(color: TColor.primaryText, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          const CircleAvatar(radius: 10, backgroundImage: AssetImage("assets/img/ar_1.png")),
                          const SizedBox(width: 5),
                          const CircleAvatar(radius: 10, backgroundImage: AssetImage("assets/img/ar_2.png")),
                          const SizedBox(width: 10),
                          Text(
                            "3 Members",
                            style: TextStyle(color: TColor.primaryText80, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(onPressed: () {}, icon: const Icon(Icons.person_add_alt_1, color: Colors.blue)),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: TColor.primary,
        label: const Text("CREATE COLLABORATION"),
        icon: const Icon(Icons.group_add),
      ),
    );
  }
}
