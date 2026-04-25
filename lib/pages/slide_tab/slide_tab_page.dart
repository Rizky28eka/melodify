import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../AppStyle.dart';
import '../../models/splash_model.dart';
import '../../widget/icon_text_row.dart';
import '../home/home_page.dart';
import '../songs/songs_page.dart';
import '../settings/settings_page.dart';
import '../search/search_page.dart';
import '../downloads/downloads_page.dart';
import '../profile/profile_page.dart';
import '../charts/top_charts_page.dart';
import '../moods/moods_hub_page.dart';
import '../premium/premium_hub_page.dart';
import '../podcasts/podcasts_hub_page.dart';
import '../stats/melodify_wrapped_page.dart';

class SlideTabPage extends StatefulWidget {
  const SlideTabPage({super.key});

  @override
  State<SlideTabPage> createState() => _SlideTabPageState();
}

class _SlideTabPageState extends State<SlideTabPage>
    with SingleTickerProviderStateMixin {
  TabController? controller;
  int selectTab = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller = TabController(length: 5, vsync: this);

    controller?.addListener(() {
      selectTab = controller?.index ?? 0;
      setState(() {});
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);

    var splashVM = Get.find<SplashModel>();

    return Scaffold(
      key: splashVM.scaffoldKey,
      drawer: Drawer(
        backgroundColor: const Color(0xff10121D),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(
              height: 260,
              child: DrawerHeader(
                decoration: BoxDecoration(
                  color: TColor.primaryText.withOpacity(0.03),
                ),
                child: Column(
                  children: [
                    Image.asset(
                      "assets/img/app_logo.png",
                      width: media.width * 0.17,
                    ),
                    const SizedBox(height: 20),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              "323\nSongs",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xffC1C0C0),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "52\nAlbums",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xffC1C0C0),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "87\nArtists",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xffC1C0C0),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            IconTextRow(
              title: "Themes",
              icon: "assets/img/m_theme.png",
              onTap: () {},
            ),
            IconTextRow(
              title: "Search",
              icon: "assets/img/search.png",
              onTap: () {
                controller?.animateTo(2);
                splashVM.closeDrawer();
              },
            ),
            IconTextRow(
              title: "Downloads",
              icon: "assets/img/s_audio.png",
              onTap: () {
                controller?.animateTo(3);
                splashVM.closeDrawer();
              },
            ),
            IconTextRow(
              title: "Profile",
              icon: "assets/img/s_menu.png",
              onTap: () {
                controller?.animateTo(4);
                splashVM.closeDrawer();
              },
            ),
            IconTextRow(
              title: "Top Charts",
              icon: "assets/img/play_eq.png",
              onTap: () {
                Get.to(() => const TopChartsPage());
                splashVM.closeDrawer();
              },
            ),
            IconTextRow(
              title: "Moods",
              icon: "assets/img/m_ring_cut.png",
              onTap: () {
                Get.to(() => const MoodsHubPage());
                splashVM.closeDrawer();
              },
            ),
            IconTextRow(
              title: "Podcasts",
              icon: "assets/img/s_audio.png",
              onTap: () {
                Get.to(() => const PodcastsHubPage());
                splashVM.closeDrawer();
              },
            ),
            IconTextRow(
              title: "Wrapped",
              icon: "assets/img/m_theme.png",
              onTap: () {
                Get.to(() => const MelodifyWrappedPage());
                splashVM.closeDrawer();
              },
            ),
            IconTextRow(
              title: "Premium",
              icon: "assets/img/fav.png",
              onTap: () {
                Get.to(() => const PremiumHubPage());
                splashVM.closeDrawer();
              },
            ),
            const Divider(color: Colors.white12, height: 1),
            IconTextRow(
              title: "Ringtone Cutter",
              icon: "assets/img/m_ring_cut.png",
              onTap: () {},
            ),
            IconTextRow(
              title: "Sleep Timer",
              icon: "assets/img/m_sleep_timer.png",
              onTap: () {},
            ),
            IconTextRow(
              title: "Equalizer",
              icon: "assets/img/m_eq.png",
              onTap: () {},
            ),
            IconTextRow(
              title: "Driver Mode",
              icon: "assets/img/m_driver_mode.png",
              onTap: () {},
            ),
            IconTextRow(
              title: "Hidden Folders",
              icon: "assets/img/m_hidden_folder.png",
              onTap: () {},
            ),
            IconTextRow(
              title: "Scan Media",
              icon: "assets/img/m_scan_media.png",
              onTap: () {},
            ),
            const Divider(color: Colors.white12, height: 1),
            IconTextRow(
              title: "Settings",
              icon: "assets/img/setting_tab.png",
              onTap: () {
                Get.to(() => const SettingsPage());
                splashVM.closeDrawer();
              },
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: controller,
        children: const [
          HomePage(),
          SongsPage(),
          SearchPage(),
          DownloadsPage(),
          ProfilePage()
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: TColor.bg,
          boxShadow: const [
            BoxShadow(
              color: Colors.black38,
              blurRadius: 5,
              offset: Offset(0, -3),
            ),
          ],
        ),
        child: BottomAppBar(
          color: Colors.transparent,
          elevation: 0,
          child: TabBar(
            controller: controller,
            indicatorColor: Colors.transparent,
            indicatorWeight: 1,
            labelColor: TColor.primary,
            labelStyle: const TextStyle(fontSize: 10),
            unselectedLabelColor: TColor.primaryText28,
            unselectedLabelStyle: const TextStyle(fontSize: 10),
            tabs: [
              Tab(
                text: "Home",
                icon: Image.asset(
                  selectTab == 0
                      ? "assets/img/home_tab.png"
                      : "assets/img/home_tab_un.png",
                  width: 20,
                  height: 20,
                ),
              ),
              Tab(
                text: "Songs",
                icon: Image.asset(
                  selectTab == 1
                      ? "assets/img/songs_tab.png"
                      : "assets/img/songs_tab_un.png",
                  width: 20,
                  height: 20,
                ),
              ),
              Tab(
                text: "Search",
                icon: Image.asset(
                  "assets/img/search.png",
                  width: 20,
                  height: 20,
                  color: selectTab == 2 ? TColor.primary : TColor.primaryText28,
                ),
              ),
              Tab(
                text: "Downloads",
                icon: Image.asset(
                  "assets/img/s_audio.png",
                  width: 20,
                  height: 20,
                  color: selectTab == 3 ? TColor.primary : TColor.primaryText28,
                ),
              ),
              Tab(
                text: "Profile",
                icon: Image.asset(
                  "assets/img/s_menu.png",
                  width: 20,
                  height: 20,
                  color: selectTab == 4 ? TColor.primary : TColor.primaryText28,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
