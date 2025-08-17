class Casestudies {
  String? id;
  String? title;
  String? smallDescription;

  Casestudies({this.id, this.title, this.smallDescription});

  Casestudies.fromJson(Map<String, dynamic> json) {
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

  static List<Casestudies> getStudiesData(List data) {
    return data.map((e) => Casestudies.fromJson(e)).toList();
  }
}
