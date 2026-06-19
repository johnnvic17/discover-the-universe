import 'package:discover_the_universe/models/gallery/gallery.dart';
import 'package:discover_the_universe/repositories/gallery_repository.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:discover_the_universe/widgets/error_message_card.dart';
import 'package:flutter/material.dart';

class GallerySection extends StatefulWidget {
  GallerySection({super.key});

  @override
  State<GallerySection> createState() => _GallerySectionState();
}

class _GallerySectionState extends State<GallerySection> {
  late Future<Gallery> galleryFuture;
  final _galleryRepository = GalleryRepository();

  @override
  void initState() {
    super.initState();
    _loadGallerySection();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Gallery', style: AppTextStyles.title),

        SizedBox(height: 12),

        Text(
          'Explore a gallery of images and discoveries related to space, planets, galaxies and astronomy.',
          style: AppTextStyles.body,
        ),

        FutureBuilder(
          future: galleryFuture,
          builder: (context, snapshot) {
            final collection = snapshot.data?.collection;

            final items = collection?.items;

            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 80),
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 80),

                    ErrorMessageCard(
                      icon: 'gallery_icon',
                      title: 'Sorry. Connection Error...',
                      description: 'Please try again',
                    ),

                    SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _loadGallerySection();
                        });
                      },
                      child: Text('Refresh'),
                    ),
                  ],
                ),
              );
            }

            if (!snapshot.hasData || snapshot.data!.collection.items.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 80),

                    ErrorMessageCard(
                      icon: 'gallery_icon',
                      title: 'Items not found',
                      description: 'Try reload page',
                    ),

                    SizedBox(height: 30),

                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _loadGallerySection();
                        });
                      },
                      child: Text('Refresh'),
                    ),
                  ],
                ),
              );
            }

            return GridView.builder(
              itemCount: 9,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
              ),
              itemBuilder: (context, index) {
                return Image.network(
                  items![index].links.first.href,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                );
              },
            );
          },
        ),
      ],
    );
  }

  void _loadGallerySection(){
    galleryFuture = _galleryRepository.findGallery(search: 'Space', page: 1);
  }
}
