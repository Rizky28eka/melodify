import 'package:flutter/material.dart';
import '../../AppStyle.dart';

class FriendsActivityPage extends StatefulWidget {
  const FriendsActivityPage({super.key});

  @override
  State<FriendsActivityPage> createState() => _FriendsActivityPageState();
}

class _FriendsActivityPageState extends State<FriendsActivityPage> {
  final List<Map<String, String>> activities = [
    {
      "name": "Alex Johnson",
      "action": "is listening to",
      "song": "Billie Jean",
      "artist": "Michael Jackson",
      "image": "assets/img/ar_1.png",
      "time": "Just now"
    },
    {
      "name": "Sarah Miller",
      "action": "added to playlist",
      "song": "Earth Song",
      "artist": "Michael Jackson",
      "image": "assets/img/ar_2.png",
      "time": "5m ago"
    },
    {
      "name": "David Chen",
      "action": "is listening to",
      "song": "Mirror",
      "artist": "Justin Timberlake",
      "image": "assets/img/ar_3.png",
      "time": "12m ago"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: const Text("Friends Activity"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: activities.length,
        itemBuilder: (context, index) {
          var act = activities[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 25),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage(act["image"].toString()),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: TextStyle(color: TColor.primaryText, fontSize: 14),
                          children: [
                            TextSpan(text: act["name"], style: const TextStyle(fontWeight: FontWeight.bold)),
                            TextSpan(text: " ${act["action"]} ", style: TextStyle(color: TColor.primaryText80)),
                            TextSpan(text: act["song"], style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "${act["artist"]} • ${act["time"]}",
                        style: TextStyle(color: TColor.primaryText28, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.more_horiz, color: TColor.primaryText28),
              ],
            ),
          );
        },
      ),
    );
  }
}
