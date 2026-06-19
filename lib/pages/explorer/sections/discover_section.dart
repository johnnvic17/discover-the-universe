import 'dart:math';

import 'package:discover_the_universe/constants/surprise_me_items.dart';
import 'package:discover_the_universe/pages/gallery/gallery_explorer_page.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:discover_the_universe/widgets/category_item.dart';
import 'package:flutter/material.dart';

class DiscoverSection extends StatelessWidget {
  const DiscoverSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 80),

        Text('Discover', style: AppTextStyles.title),

        SizedBox(height: 30),

        InkWell(
          onTap: () {
            
            final random = Random();

            final randomSearch = supriseListItems[random.nextInt(supriseListItems.length)];

            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => GalleryExplorerPage(search: randomSearch),),
            );
          },
          child: CategoryItem(
            title: 'Surprise me',
            backgroundImage: 'stars_high.jpg',
          ),
        ),

        SizedBox(height: 30,),
      ],
    );
  }
}
