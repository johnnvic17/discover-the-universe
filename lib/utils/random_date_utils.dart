import 'dart:math';

class RandomDateUtils {

  static DateTime getRandomDate() {    
    final startDate = DateTime(2010, 01, 01);
    final endDate = DateTime.now();

    final difference = endDate.difference(startDate).inDays;

    final randomDay = Random().nextInt(difference);

    return startDate.add(Duration(days: randomDay));
  }
}