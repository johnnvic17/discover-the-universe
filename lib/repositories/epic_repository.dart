import 'dart:convert';

import 'package:discover_the_universe/models/epic.dart';
import 'package:http/http.dart' as http;

class EpicRepository {

  Future<List<Epic>> findEpic() async{

    final response = await http.get(Uri.parse('https://epic.gsfc.nasa.gov/api/natural'));

    if(response.statusCode != 200){
      throw Exception('Connection Error');
    }

    final responseData = jsonDecode(response.body);

    return responseData.map<Epic>((e) => Epic.fromMap(e)).toList();
  }
}