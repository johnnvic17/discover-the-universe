import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:discover_the_universe/widgets/gallery_grid.dart';
import 'package:flutter/material.dart';

class GalleryExplorerPage extends StatefulWidget {
  final String search;

  GalleryExplorerPage({required this.search});

  @override
  State<GalleryExplorerPage> createState() => _GalleryExplorerPageState();
}

class _GalleryExplorerPageState extends State<GalleryExplorerPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 80),

          Center(
            child: Text('Search: ${widget.search}', style: AppTextStyles.title),
          ),

          SizedBox(height: 16),

          Expanded(child: GalleryGrid(search: widget.search, gridPaddingTop: 0,)),
        ],
      ),
    );
  }
}
