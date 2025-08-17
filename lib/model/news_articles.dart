class NewsArticles {
  String? id;
  String? title;
  String? date;
  String? smallDescription;

  NewsArticles({this.id, this.title, this.date, this.smallDescription});

  NewsArticles.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    date = json["date"];
    smallDescription = json["small_description"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["title"] = title;
    _data["date"] = date;
    _data["small_description"] = smallDescription;
    return _data;
  }

  static List<NewsArticles> getArticles(List data) {
    return data.map((e) => NewsArticles.fromJson(e)).toList();
  }
}
