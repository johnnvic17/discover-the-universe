class Apod{
  final String copyright;
  final String date;
  final String explanation;
  final String hdurl;
  final String mediaType;
  final String title;
  final String url;

  Apod({
    required this.copyright,
    required this.date,
    required this.explanation,
    required this.hdurl,
    required this.mediaType,
    required this.title,
    required this.url
  });

  factory Apod.fromMap(Map<String, dynamic> map){

    return Apod(
      copyright: map["copyright"] ?? 'Copyright not found',
      date: map["date"] ?? '',
      explanation: map["explanation"] ?? '',
      hdurl: map["hdurl"] ?? '',
      mediaType: map["media_type"] ?? '',
      title: map["title"] ?? '',
      url: map["url"] ?? '',
    );
  }
}