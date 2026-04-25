import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../AppStyle.dart';
import '../../models/all_songs_model.dart';
import '../../widget/all_song_row.dart';

class DiscoveryWeeklyPage extends StatefulWidget {
  const DiscoveryWeeklyPage({super.key});

  @override
  State<DiscoveryWeeklyPage> createState() => _DiscoveryWeeklyPageState();
}

class _DiscoveryWeeklyPageState extends State<DiscoveryWeeklyPage> {
  final allVM = Get.put(AllSongsModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff41103E), Color(0xff10121D)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.transparent,
              expandedHeight: 250,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text("Discovery Weekly"),
                background: Container(
                  padding: const EdgeInsets.only(bottom: 50),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.auto_awesome, color: TColor.primary, size: 60),
                      const SizedBox(height: 10),
                      Text(
                        "Made for You",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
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
      ),
    );
  }
}
