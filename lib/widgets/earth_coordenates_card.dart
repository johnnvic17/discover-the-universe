import 'package:discover_the_universe/styles/app_color_style.dart';
import 'package:flutter/material.dart';

class EarthCoordenatesCard extends StatelessWidget {
  final double lat;
  final double lon;

  EarthCoordenatesCard({required this.lat, required this.lon});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColorStyle.deepBlue.withOpacity(0.5),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              Text(
                'Earth Coordenates',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'SpaceGrotesk',
                ),
              ),

              SizedBox(height: 16),

              Text(
                'Lat: $lat',
                style: TextStyle(color: Colors.white, fontFamily: 'Inter'),
              ),

              SizedBox(height: 8),

              Text(
                'Lon: $lon',
                style: TextStyle(color: Colors.white, fontFamily: 'Inter'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
