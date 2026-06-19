import 'package:discover_the_universe/pages/credits/credits_page.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:flutter/material.dart';

class CreditsSection extends StatelessWidget {
  const CreditsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Credits', style: AppTextStyles.title),

        SizedBox(height: 12),

        Text(
          'Resources, artwork, icons and APIs used during the development of this project.',
          style: AppTextStyles.body,
        ),

        SizedBox(height: 16),

        InkWell(
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => CreditsPage())),
          child: Container(
            width: double.infinity,
            height: 60,
            decoration: BoxDecoration(
              color: Color(0xFF406AAF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Text('See credits', style: AppTextStyles.title)),
          ),
        ),

        SizedBox(height: 16,),
      ],
    );
  }
}
