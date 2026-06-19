import 'package:discover_the_universe/pages/earth/earth_real_time_page.dart';
import 'package:discover_the_universe/pages/gallery/gallery_page.dart';
import 'package:discover_the_universe/pages/image_of_day/image_of_day_page.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:discover_the_universe/widgets/category_item.dart';
import 'package:flutter/material.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 80),

        Text('Categories', style: AppTextStyles.title),

        SizedBox(height: 30),

        InkWell(
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ImageOfDayPage())),
          child: CategoryItem(
            title: 'Image of Day',
            backgroundImage: 'galaxy_high.jpg',
          ),
        ),

        SizedBox(height: 16,),

        InkWell(
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => EarthRealTimePage())),
          child: CategoryItem(
            title: 'Earth in Real-time',
            backgroundImage: 'epic_presentation.png',
          ),
        ),

        SizedBox(height: 16,),

        InkWell(
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => GalleryPage())),
          child: CategoryItem(
            title: 'Gallery',
            backgroundImage: 'nebula_high.jpg',
          ),
        ),
      ],
    );
  }
}
