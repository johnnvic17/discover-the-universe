import 'package:discover_the_universe/pages/earth/earth_real_time_page.dart';
import 'package:discover_the_universe/pages/explorer/explorer_page.dart';
import 'package:discover_the_universe/pages/gallery/gallery_page.dart';
import 'package:discover_the_universe/pages/home/home_content.dart';
import 'package:discover_the_universe/styles/app_color_style.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int itemIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColorStyle.deepBlue,
        unselectedItemColor: Colors.white,
        showUnselectedLabels: false,
        selectedItemColor: AppColorStyle.lightBlue,
        type: BottomNavigationBarType.fixed,
        currentIndex: itemIndex,
        onTap: (index) {
          setState(() {
            itemIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            tooltip: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.rocket),
            label: 'Explorer',
            tooltip: 'Explorer',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle),
            label: 'Earth Real-Time',
            tooltip: 'Earth in Real-time'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.photo_library),
            label: 'Gallery',
            tooltip: 'Gallery Image'
          ),
        ],
      ),
      body: IndexedStack(
        index: itemIndex,
        children: [
          HomeContent(),
          ExplorerPage(),
          EarthRealTimePage(),
          GalleryPage(),
        ],
      ),
    );
  }
}
