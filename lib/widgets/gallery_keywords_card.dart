import 'package:discover_the_universe/styles/app_color_style.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:flutter/material.dart';

class GalleryKeywordsCard extends StatelessWidget {
  final String title;
  const GalleryKeywordsCard({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColorStyle.deepBlue,
        borderRadius: BorderRadius.circular(12)
      ),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Text(
          title,
          style: AppTextStyles.body,
        ),
      ),
    );
  }
}