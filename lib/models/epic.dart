class Epic{
  final String caption;
  final String image;
  final Map<String, dynamic> centroidCoordinates;
  final String date;

  Epic({
    required this.caption,
    required this.image,
    required this.centroidCoordinates,
    required this.date,
  });

  factory Epic.fromMap(Map<String, dynamic> map){
    return Epic(
      caption: map["caption"] ?? '',
      image: map["image"] ?? '',
      centroidCoordinates: map["centroid_coordinates"] ?? <String, dynamic>{},
      date: map["date"] ?? '',
    );
  }
}