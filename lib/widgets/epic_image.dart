import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:flutter/material.dart';

class EpicImage extends StatelessWidget {
  final String date;
  final String image;

  EpicImage({required this.date, required this.image});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      'https://epic.gsfc.nasa.gov/archive/natural/$date/png/$image.png',
      filterQuality: FilterQuality.high,
      loadingBuilder: (context, child, progress) {
        if (progress == null) {
          return child;
        }

        return SizedBox(
          width: double.infinity,
          height: 480,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(color: Colors.white),

                SizedBox(height: 32),

                Text('Loading Earth image...', style: AppTextStyles.body),
              ],
            ),
          ),
        );
      },
    );
  }
}
