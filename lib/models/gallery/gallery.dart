import 'package:discover_the_universe/models/gallery/collection.dart';

class Gallery{
  final Collection collection;

  Gallery({required this.collection});

  factory Gallery.fromMap(Map<String, dynamic> map){
    return Gallery(
      collection: Collection.fromMap(map["collection"] ?? <String, dynamic>{}),
    );
  }
}