import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/all_songs_model.dart';
import '../../widget/all_song_row.dart';

class SleepRelaxPage extends StatefulWidget {
  const SleepRelaxPage({super.key});

  @override
  State<SleepRelaxPage> createState() => _SleepRelaxPageState();
}

class _SleepRelaxPageState extends State<SleepRelaxPage> {
  final allVM = Get.put(AllSongsModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0F0C29),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff0F0C29), Color(0xff302B63), Color(0xff24243E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.transparent,
              expandedHeight: 200,
              flexibleSpace: FlexibleSpaceBar(
                background: Center(
                  child: Icon(Icons.nights_stay, color: Colors.blue.shade100, size: 80),
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  "Sweet Dreams",
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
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
                  childCount: allVM.allList.length > 4 ? 4 : allVM.allList.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
