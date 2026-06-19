import 'dart:convert';

import 'package:discover_the_universe/constants/api_key.dart';
import 'package:discover_the_universe/models/apod.dart';
import 'package:discover_the_universe/utils/date_format_utils.dart';
import 'package:discover_the_universe/utils/random_date_utils.dart';
import 'package:http/http.dart' as http;

class ApodRepository {
  Future<Apod> findApod() async {
    final response = await http.get(
      Uri.parse('https://api.nasa.gov/planetary/apod?api_key=$apiKey'),
    );

    if (response.statusCode != 200) {
      throw Exception('Connection Error');
    }

    return Apod.fromMap(jsonDecode(response.body));
  }

  Future<Apod> getOtherApod() async {

    final randomDate = RandomDateUtils.getRandomDate();
    final dateFormat = DateFormatUtils.apodDateFormatter(randomDate);

    print('Date: $dateFormat');

    final response = await http.get(Uri.parse('https://api.nasa.gov/planetary/apod?api_key=$apiKey&date=$dateFormat'));

    print('Result ------------------------------------------------------------');

    print('Status code: ${response.statusCode}');

    if(response.statusCode != 200){
      throw Exception('Connection Error');
    }

    final data = Apod.fromMap(jsonDecode(response.body));

    print('Media Type: ${data.mediaType}');

    return Apod.fromMap(jsonDecode(response.body));
  }
}
