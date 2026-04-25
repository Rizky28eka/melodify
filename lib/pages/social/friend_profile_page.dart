import 'package:flutter/material.dart';
import '../../AppStyle.dart';
import '../../widget/playlist_cell.dart';

class FriendProfilePage extends StatelessWidget {
  const FriendProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: const Text("Friend Profile"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/img/ar_1.png"),
            ),
            const SizedBox(height: 15),
            Text(
              "Alex Johnson",
              style: TextStyle(color: TColor.primaryText, fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              "124 Following • 452 Followers",
              style: TextStyle(color: TColor.primaryText80, fontSize: 14),
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: TColor.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: const Text("FOLLOW"),
                ),
                const SizedBox(width: 15),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: TColor.primary),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: Text("MESSAGE", style: TextStyle(color: TColor.primary)),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Public Playlists", style: TextStyle(color: TColor.primaryText, fontSize: 18, fontWeight: FontWeight.bold)),
                  Text("See all", style: TextStyle(color: TColor.primary, fontSize: 14)),
                ],
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              height: 200,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return PlaylistCell(
                    mObj: {
                      "image": "assets/img/playlist_${index + 1}.png",
                      "name": "Alex's Favs $index",
                      "artists": "Alex Johnson"
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
