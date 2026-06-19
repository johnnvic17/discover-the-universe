import 'package:discover_the_universe/pages/home/home_page.dart';
import 'package:discover_the_universe/styles/app_color_style.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:flutter/material.dart';

class PresentationPage extends StatefulWidget {
  const PresentationPage({super.key});

  @override
  State<PresentationPage> createState() => _PresentationPageState();
}

class _PresentationPageState extends State<PresentationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset(
              'assets/images/galaxy_high.jpg',
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
            ),
          ),

          Container(color: Colors.black.withOpacity(0.4)),

          Positioned(
            bottom: 70,
            left: 16,
            right: 16,
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => HomePage())
                );
              },
              child: Card(
                color: AppColorStyle.deepBlue,
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      'Get started',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'An experience about space exploration.',
                style: AppTextStyles.body,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
