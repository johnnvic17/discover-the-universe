import 'package:discover_the_universe/styles/app_color_style.dart';
import 'package:flutter/material.dart';

class ExplorerItem extends StatelessWidget {
  final String title;

  ExplorerItem({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColorStyle.deepBlue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontFamily: 'SpaceGrotesk',
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}