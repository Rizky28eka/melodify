import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/all_songs_model.dart';
import '../../widget/all_song_row.dart';

class PartyMixPage extends StatefulWidget {
  const PartyMixPage({super.key});

  @override
  State<PartyMixPage> createState() => _PartyMixPageState();
}

class _PartyMixPageState extends State<PartyMixPage> {
  final allVM = Get.put(AllSongsModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned(
            top: -50,
            right: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.pink.withOpacity(0.2),
              ),
            ),
          ),
          Positioned(
            bottom: 100,
            left: -30,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.purple.withOpacity(0.2),
              ),
            ),
          ),
          CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: Colors.transparent,
                expandedHeight: 200,
                flexibleSpace: FlexibleSpaceBar(
                  title: const Text("Party Mix", style: TextStyle(letterSpacing: 2)),
                  background: Center(
                    child: Icon(Icons.music_note, color: Colors.pink.shade300, size: 80),
                  ),
                ),
              ),
              Obx(
                () => SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      var sObj = allVM.allList[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: AllSongRow(
                          sObj: sObj,
                          onPressed: () {},
                          onPressedPlay: () {},
                          onPressedMenu: (i) {},
                        ),
                      );
                    },
                    childCount: allVM.allList.length,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
