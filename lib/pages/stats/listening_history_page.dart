import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../AppStyle.dart';
import '../../models/all_songs_model.dart';
import '../../widget/all_song_row.dart';

class ListeningHistoryPage extends StatefulWidget {
  const ListeningHistoryPage({super.key});

  @override
  State<ListeningHistoryPage> createState() => _ListeningHistoryPageState();
}

class _ListeningHistoryPageState extends State<ListeningHistoryPage> {
  final allVM = Get.put(AllSongsModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: const Text("Listening History"),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.delete_outline)),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: allVM.allList.length,
        itemBuilder: (context, index) {
          var sObj = allVM.allList[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (index == 0)
                const Padding(
                  padding: EdgeInsets.only(left: 15, top: 10, bottom: 5),
                  child: Text("Today", style: TextStyle(color: Colors.white24, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              if (index == 3)
                const Padding(
                  padding: EdgeInsets.only(left: 15, top: 20, bottom: 5),
                  child: Text("Yesterday", style: TextStyle(color: Colors.white24, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              AllSongRow(
                sObj: sObj,
                onPressed: () {},
                onPressedPlay: () {},
                onPressedMenu: (i) {},
              ),
            ],
          );
        },
      ),
    );
  }
}
