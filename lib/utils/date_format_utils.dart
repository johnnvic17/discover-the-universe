class DateFormatUtils {
  static String epicDateFormatter(String? date) {
    String year = '';
    String mounth = '';
    String day = '';

    if (date != null) {
      for (var i = 0; i < date.length; i++) {
        if (i >= 0 && i <= 3) {
          year += date[i];
        }

        if (i > 4 && i < 7) {
          mounth += date[i];
        }

        if (i > 7 && i < 10) {
          day += date[i];
        }
      }
    }
    return '$year/$mounth/$day';
  }

  static String galleryItemDateFormatter(String date) {
    final dateFormatted = date.replaceAll('T', ' ').replaceAll('Z', '');

    return dateFormatted;
  }

  static String apodDateFormatter(DateTime date) {
    final year = date.year;
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }
}
