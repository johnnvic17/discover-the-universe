import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ErrorMessageCard extends StatelessWidget {
  final String icon;
  final String title;
  final String description;

  ErrorMessageCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          'assets/images/$icon.svg',
          width: 100,
          color: Colors.white,
        ),

        SizedBox(height: 20),

        Text(title, style: AppTextStyles.title),

        SizedBox(height: 8),

        Text(description, style: AppTextStyles.body),
      ],
    );
  }
}
