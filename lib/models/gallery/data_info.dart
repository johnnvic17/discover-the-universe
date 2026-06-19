class DataInfo {
  final String dateCreated;
  final String description;
  final List<String> keywords;
  final String location;
  final String photographer;
  final String title;

  DataInfo({
    required this.dateCreated,
    required this.description,
    required this.keywords,
    required this.location,
    required this.photographer,
    required this.title,
  });

  factory DataInfo.fromMap(Map<String, dynamic> map){
    return DataInfo(
      dateCreated: map["date_created"] ?? '',
      description: map["description"] ?? '',
      keywords: List<String>.from(map["keywords"] ?? <String>[]),
      location: map["location"] ?? 'Not found',
      photographer: map["photographer"] ?? 'Not found',
      title: map["title"] ?? '',
    );
  }
}