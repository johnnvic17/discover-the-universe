import 'package:discover_the_universe/models/gallery/item.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:discover_the_universe/utils/date_format_utils.dart';
import 'package:discover_the_universe/widgets/gallery_keywords_card.dart';
import 'package:flutter/material.dart';

class GalleryDetailsPage extends StatefulWidget {
  final Item item;
  GalleryDetailsPage({required this.item});

  @override
  State<GalleryDetailsPage> createState() => _GalleryDetailsPageState();
}

class _GalleryDetailsPageState extends State<GalleryDetailsPage> {
  String formattedDate = '';

  List<String> keywords = [];

  @override
  void initState() {
    super.initState();

    setState(() {
      formattedDate = DateFormatUtils.galleryItemDateFormatter(
        widget.item.data.first.dateCreated,
      );

      if (widget.item.data.first.keywords != List.empty()) {
        keywords.addAll(widget.item.data.first.keywords);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              widget.item.links.first.href,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.high,
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 32),

                  Text(
                    widget.item.data.first.title,
                    style: AppTextStyles.title,
                  ),

                  SizedBox(height: 30),

                  Text(
                    widget.item.data.first.description,
                    style: AppTextStyles.body,
                    textAlign: TextAlign.justify,
                  ),

                  SizedBox(height: 30),

                  Text(
                    'Location: ${widget.item.data.first.location}',
                    style: AppTextStyles.body,
                  ),

                  SizedBox(height: 16),

                  Text(
                    'Photographer: ${widget.item.data.first.photographer}',
                    style: AppTextStyles.body,
                  ),

                  SizedBox(height: 16),

                  Text('Date: $formattedDate', style: AppTextStyles.body),

                  SizedBox(height: 30),

                  Text('Keywords', style: AppTextStyles.title),

                  SizedBox(height: 16,),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: keywords.map((keyword){
                      return GalleryKeywordsCard(title: keyword);
                    }).toList(),
                  ),

                  SizedBox(height: 30,)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
