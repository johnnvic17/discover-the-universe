import 'package:discover_the_universe/pages/image_of_day/sections/image_of_day_container_section.dart';
import 'package:flutter/material.dart';

class ImageOfDayPage extends StatefulWidget {
  const ImageOfDayPage({super.key});

  @override
  State<ImageOfDayPage> createState() => _ImageOfDayPageState();
}

class _ImageOfDayPageState extends State<ImageOfDayPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ImageOfDayContainerSection(),
    );
  }
}
