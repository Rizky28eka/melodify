import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/all_songs_model.dart';
import '../../widget/all_song_row.dart';

class WorkoutEnergyPage extends StatefulWidget {
  const WorkoutEnergyPage({super.key});

  @override
  State<WorkoutEnergyPage> createState() => _WorkoutEnergyPageState();
}

class _WorkoutEnergyPageState extends State<WorkoutEnergyPage> {
  final allVM = Get.put(AllSongsModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffF5A623),
        elevation: 0,
        title: const Text("Workout Energy", style: TextStyle(color: Colors.black)),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Container(
        color: const Color(0xffF5A623).withOpacity(0.1),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              decoration: const BoxDecoration(
                color: Color(0xffF5A623),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: const Icon(Icons.bolt, color: Colors.black, size: 100),
            ),
            Expanded(
              child: Obx(
                () => ListView.builder(
                  padding: const EdgeInsets.all(10),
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
      ),
    );
  }
}
