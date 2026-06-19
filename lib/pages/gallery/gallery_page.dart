import 'package:discover_the_universe/styles/app_color_style.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:discover_the_universe/widgets/gallery_grid.dart';
import 'package:flutter/material.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  String gallerySearch = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            child: Column(
              children: [
                Expanded(
                  child: GalleryGrid(
                    search: gallerySearch,
                    gridPaddingTop: 140,
                  ),
                ),
              ],
            ),
          ),

          Positioned(
            top: 60,
            left: 16,
            right: 16,
            child: SearchBar(
              backgroundColor: WidgetStatePropertyAll(AppColorStyle.deepBlue),
              leading: Icon(Icons.search, color: Colors.white),
              padding: WidgetStatePropertyAll(
                EdgeInsetsGeometry.symmetric(horizontal: 16),
              ),
              hintText: 'Search for images',
              hintStyle: WidgetStatePropertyAll(
                TextStyle(color: Colors.grey, fontFamily: 'Inter'),
              ),
              textStyle: WidgetStatePropertyAll(AppTextStyles.body),
              onSubmitted: (value) {
                setState(() {
                  gallerySearch = value;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
