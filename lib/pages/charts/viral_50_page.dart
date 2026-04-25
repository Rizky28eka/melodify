import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../AppStyle.dart';
import '../../models/all_songs_model.dart';
import '../../widget/all_song_row.dart';

class Viral50Page extends StatefulWidget {
  const Viral50Page({super.key});

  @override
  State<Viral50Page> createState() => _Viral50PageState();
}

class _Viral50PageState extends State<Viral50Page> {
  final allVM = Get.put(AllSongsModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.bg,
        elevation: 0,
        title: const Text("Viral 50 - Global"),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    "assets/img/alb_2.png",
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Viral Tracks",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Updated daily with the most shared tracks.",
                        style: TextStyle(
                          color: TColor.primaryText80,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemCount: allVM.allList.length,
                itemBuilder: (context, index) {
                  var sObj = allVM.allList[index];
                  return AllSongRow(
                    sObj: sObj,
                    onPressed: () {},
                    onPressedPlay: () {},
                    onPressedMenu: (i) {},
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
