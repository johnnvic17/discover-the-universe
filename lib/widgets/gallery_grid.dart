import 'package:discover_the_universe/models/gallery/gallery.dart';
import 'package:discover_the_universe/pages/gallery/gallery_details_page.dart';
import 'package:discover_the_universe/repositories/gallery_repository.dart';
import 'package:discover_the_universe/styles/app_text_style.dart';
import 'package:discover_the_universe/widgets/error_message_card.dart';
import 'package:flutter/material.dart';

class GalleryGrid extends StatefulWidget {
  String search;
  double gridPaddingTop;

  GalleryGrid({required this.search, required this.gridPaddingTop});

  @override
  State<GalleryGrid> createState() => _GalleryGridState();
}

class _GalleryGridState extends State<GalleryGrid> {
  late Future<Gallery> galleryFuture;
  final _galleryRepository = GalleryRepository();

  int pageIndex = 1;

  @override
  void initState() {
    super.initState();

    _galleryLoad();
  }

  @override
  void didUpdateWidget(covariant GalleryGrid oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.search != widget.search) {
      setState(() {
        pageIndex = 1;

        galleryFuture = _galleryRepository.findGallery(
          search: widget.search,
          page: pageIndex,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: galleryFuture,
      builder: (context, snapshot) {
        final collection = snapshot.data?.collection;

        final items = collection?.items;

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [CircularProgressIndicator(color: Colors.white)],
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ErrorMessageCard(
                  icon: 'gallery_icon',
                  title: 'Sorry. Connection Error...',
                  description: 'Please try again',
                ),

                SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _galleryLoad();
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
                ErrorMessageCard(
                  icon: 'gallery_icon',
                  title: 'Items not found',
                  description: 'Try reload page',
                ),

                SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      pageIndex = 1;
                      _galleryLoad();
                    });
                  },
                  child: Text('Refresh'),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.only(top: widget.gridPaddingTop),
                itemCount: items!.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 0.5,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                ),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              GalleryDetailsPage(item: items[index]),
                        ),
                      );
                    },
                    child: Image.network(
                      items[index].links.first.href,
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.high,
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      if (pageIndex == 1) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'You are in the first page.',
                              style: AppTextStyles.body,
                            ),
                            backgroundColor: Colors.indigo,
                          ),
                        );
                        return;
                      }

                      setState(() {
                        pageIndex--;
                        _galleryLoad();
                      });
                    },
                    child: Column(
                      children: [
                        Icon(Icons.arrow_back, color: Colors.white, size: 20),

                        SizedBox(height: 6),

                        Text('Previous', style: AppTextStyles.body),
                      ],
                    ),
                  ),

                  Text('Page: $pageIndex', style: AppTextStyles.body),

                  InkWell(
                    onTap: () {
                      setState(() {
                        pageIndex++;
                        _galleryLoad();
                      });
                    },
                    child: Column(
                      children: [
                        Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 20,
                        ),

                        SizedBox(height: 6),

                        Text('Next', style: AppTextStyles.body),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  void _galleryLoad() {
    galleryFuture = _galleryRepository.findGallery(
      search: widget.search,
      page: pageIndex,
    );
  }
}
