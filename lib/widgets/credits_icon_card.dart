import 'package:discover_the_universe/models/credits/credits_icons.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CreditsIconCard extends StatelessWidget {
  final CreditsIcons credits;

  CreditsIconCard({required this.credits});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Column(
        children: [
          SvgPicture.asset(
            'assets/images/${credits.icon}.svg',
            color: Colors.white,
            width: 80,
          ),

          SizedBox(height: 32,),

          Text(
            'Art by ${credits.author}',
            style: AppTextStyles.body,
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 12,),

          Text(
            'License: ${credits.license}',
            style: AppTextStyles.body,
          ),

          SizedBox(height: 8,),

          Text(
            'Source: ${credits.font}',
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}