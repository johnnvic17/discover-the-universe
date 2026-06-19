import 'package:discover_the_universe/models/credits/credits_image.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:flutter/material.dart';

class CreditsImageCard extends StatelessWidget {
  final CreditsImage credits;

  CreditsImageCard({required this.credits});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: Column(
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/${credits.image}'),
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
      
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 16),
      
                Text(
                  'Photo by ${credits.author}',
                  style: AppTextStyles.body,
                  textAlign: TextAlign.center,
                ),
      
                SizedBox(height: 12,),
      
                Text('Source: ${credits.font}', style: AppTextStyles.body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
