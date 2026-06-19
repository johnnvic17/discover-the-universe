import 'dart:convert';

import 'package:discover_the_universe/models/gallery/gallery.dart';
import 'package:http/http.dart' as http;

class GalleryRepository {

  Future<Gallery> findGallery({String? search, int? page}) async{
    final response = await http.get(Uri.parse('https://images-api.nasa.gov/search?q=$search&media_type=image&page=$page'));

    if(response.statusCode != 200){
      throw Exception('Connection Error');
    }

    return Gallery.fromMap(jsonDecode(response.body));
  }
}