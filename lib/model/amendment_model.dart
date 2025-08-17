class Amendment {
  String? id;
  String? title;
  String? smallDescription;

  Amendment({this.id, this.title, this.smallDescription});

  Amendment.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    smallDescription = json["small_description"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["title"] = title;
    _data["small_description"] = smallDescription;
    return _data;
  }

  static List<Amendment> ofGetData(List data) {
    return data.map((e) => Amendment.fromJson(e)).toList();
  }
}
