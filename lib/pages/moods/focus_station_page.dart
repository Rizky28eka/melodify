import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/all_songs_model.dart';
import '../../widget/all_song_row.dart';

class FocusStationPage extends StatefulWidget {
  const FocusStationPage({super.key});

  @override
  State<FocusStationPage> createState() => _FocusStationPageState();
}

class _FocusStationPageState extends State<FocusStationPage> {
  final allVM = Get.put(AllSongsModel());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1A212E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Focus Station"),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Column(
                children: [
                  Icon(Icons.spa, color: Color(0xff4A90E2), size: 80),
                  SizedBox(height: 20),
                  Text(
                    "Pure Concentration",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Obx(
              () => ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                itemCount: allVM.allList.length > 5 ? 5 : allVM.allList.length,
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
