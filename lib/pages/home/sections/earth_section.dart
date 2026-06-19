import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:flutter/material.dart';

class EarthSection extends StatelessWidget {
  const EarthSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: 30,),
              Text(
                'Earth in Real-time',
                style: AppTextStyles.title,
              ),

              SizedBox(height: 12,),

              Text(
                'Explore the latest real-time observations of Earth, with photos, coordinates and detailed data for each record.',
                style: AppTextStyles.body,
              ),
            ],
          ),
        ),

        Image.asset(
          'assets/images/epic_presentation.png',
          width: 200,
          height: 200,
        ),
      ],
    );
  }
}
