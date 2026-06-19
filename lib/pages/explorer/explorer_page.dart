import 'package:discover_the_universe/pages/explorer/sections/categories_section.dart';
import 'package:discover_the_universe/pages/explorer/sections/discover_section.dart';
import 'package:discover_the_universe/pages/explorer/sections/explorer_section.dart';
import 'package:flutter/material.dart';

class ExplorerPage extends StatelessWidget {
  const ExplorerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              CategoriesSection(),
              ExplorerSection(),
              DiscoverSection(),
            ],
          ),
        ),
      ),
    );
  }
}
