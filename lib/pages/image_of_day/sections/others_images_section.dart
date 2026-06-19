import 'package:discover_the_universe/pages/image_of_day/other_image_of_day_page.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:discover_the_universe/widgets/category_item.dart';
import 'package:flutter/material.dart';

class OthersImagesSection extends StatelessWidget {
  const OthersImagesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Others Images', style: AppTextStyles.title),

        SizedBox(height: 12),

        Text(
          'Discover fascinating images and stories from past days',
          style: AppTextStyles.body,
        ),

        SizedBox(height: 16,),

        InkWell(
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => OtherImageOfDayPage())),
          child: CategoryItem(
            title: 'Discover new Images',
            backgroundImage: 'astronomy_high.jpg',
          ),
        ),

        SizedBox(height: 32,),
      ],
    );
  }
}
