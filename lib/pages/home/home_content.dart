import 'package:discover_the_universe/pages/home/sections/intro_section.dart';
import 'package:discover_the_universe/pages/home/sections/welcome_section.dart';
import 'package:flutter/material.dart';

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            IntroSection(),
            WelcomeSection(),
          ],
        ),
      ),
    );
  }
}