class LinkInfo {
  final String href;

  LinkInfo({required this.href});

  factory LinkInfo.fromMap(Map<String, dynamic> map){
    return LinkInfo(
      href: map["href"] ?? '',
    );
  }
}
