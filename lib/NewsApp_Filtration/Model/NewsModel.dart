class Newsmodel {
  String status;
  int totalResults;
  List<dynamic> articles;

  Newsmodel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });
  factory Newsmodel.fromJson(Map<String, dynamic> json) {
    return Newsmodel(
      status: json['status'],
      totalResults: json['totalResults'],
      articles: json['articles'],
    );
  }
}
