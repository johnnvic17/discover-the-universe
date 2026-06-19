import 'package:discover_the_universe/constants/explorer_items.dart';
import 'package:discover_the_universe/pages/gallery/gallery_explorer_page.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:discover_the_universe/widgets/explorer_item.dart';
import 'package:flutter/material.dart';

class ExplorerSection extends StatelessWidget {
  const ExplorerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 80),

        Text('Explorer', style: AppTextStyles.title),

        GridView.builder(
          itemCount: explorerListItems.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 4,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => GalleryExplorerPage(
                    search: explorerListItems[index]),
                  ),
                );
              },
              child: ExplorerItem(
                title: explorerListItems[index],
              ),
            );
          },
        ),
      ],
    );
  }
}
