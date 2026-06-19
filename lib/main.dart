import 'package:discover_the_universe/pages/presentation_page.dart';
import 'package:discover_the_universe/styles/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Discover the Universe',
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: PresentationPage(),
    );
  }
}