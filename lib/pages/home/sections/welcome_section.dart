import 'package:discover_the_universe/pages/home/sections/credits_section.dart';
import 'package:discover_the_universe/pages/home/sections/earth_section.dart';
import 'package:discover_the_universe/pages/home/sections/gallery_section.dart';
import 'package:discover_the_universe/pages/home/sections/image_of_day_section.dart';
import 'package:flutter/material.dart';

class WelcomeSection extends StatelessWidget {
  const WelcomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.black,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(right: 104),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    height: 1.2,
                    fontFamily: 'SpaceGrotesk',
                    fontWeight: FontWeight.w400,
                  ),
                  children: [
                    TextSpan(text: 'Welcome to immersive experience about '),

                    TextSpan(
                      text: 'Space',
                      style: TextStyle(
                        color: Colors.indigo,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    TextSpan(text: '.'),
                  ],
                ),
              ),
            ),

            SizedBox(height: 80),

            ImageOfDaySection(),

            SizedBox(height: 80),

            EarthSection(),

            SizedBox(height: 60),

            GallerySection(),

            SizedBox(height: 80,),

            CreditsSection()
          ],
        ),
      ),
    );
  }
}
