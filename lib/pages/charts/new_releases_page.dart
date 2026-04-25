import 'package:flutter/material.dart';
import '../../AppStyle.dart';
import '../../widget/playlist_cell.dart';

class NewReleasesPage extends StatefulWidget {
  const NewReleasesPage({super.key});

  @override
  State<NewReleasesPage> createState() => _NewReleasesPageState();
}

class _NewReleasesPageState extends State<NewReleasesPage> {
  final List<Map<String, String>> newAlbums = [
    {"image": "assets/img/alb_1.png", "name": "Sky High", "artists": "Dilon Bruce"},
    {"image": "assets/img/alb_2.png", "name": "Love & Peace", "artists": "Alecia Keys"},
    {"image": "assets/img/alb_3.png", "name": "The Journey", "artists": "Piano Guys"},
    {"image": "assets/img/alb_4.png", "name": "Urban Beats", "artists": "Beats Master"},
    {"image": "assets/img/alb_5.png", "name": "Classic Vibes", "artists": "Vibe Tribe"},
    {"image": "assets/img/alb_6.png", "name": "Midnight Sun", "artists": "Luna Park"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: const Text("New Releases"),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(15),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemCount: newAlbums.length,
        itemBuilder: (context, index) {
          var mObj = newAlbums[index];
          return PlaylistCell(mObj: mObj);
        },
      ),
    );
  }
}
