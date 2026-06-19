import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:flutter/material.dart';

class ImageOfDaySection extends StatelessWidget {
  const ImageOfDaySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Image of Day', style: AppTextStyles.title),

        SizedBox(height: 12),

        Text(
          'Discover a new image of space exploration and astronomy every day.',
          style: AppTextStyles.body,
          textAlign: TextAlign.justify,
        ),

        SizedBox(height: 16),

        Image.asset(
          'assets/images/dark_wolf_high.jpg',
          filterQuality: FilterQuality.high,
        ),
      ],
    );
  }
}
