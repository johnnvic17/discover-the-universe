import 'package:discover_the_universe/models/gallery/item.dart';

class Collection {
  final List<Item> items;

  Collection({required this.items});

  factory Collection.fromMap(Map<String, dynamic> map){
    return Collection(
      items: map["items"].map<Item>(
        (item) => Item.fromMap(item)
      ).toList() ?? <Item>[],
    );
  }
}