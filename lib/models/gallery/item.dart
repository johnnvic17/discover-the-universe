import 'package:discover_the_universe/models/gallery/data_info.dart';
import 'package:discover_the_universe/models/gallery/link_info.dart';

class Item {
  final List<DataInfo> data;
  final List<LinkInfo> links;

  Item({required this.data, required this.links});

  factory Item.fromMap(Map<String, dynamic> map){
    return Item(
      data: map["data"].map<DataInfo>((data) => DataInfo.fromMap(data)).toList() ?? <DataInfo>[],
      links: map["links"].map<LinkInfo>((link) => LinkInfo.fromMap(link)).toList() ?? <LinkInfo>[],
    );
  }
}