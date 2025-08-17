class Preamble {
  String? id;
  String? title;
  String? image;
  String? description;

  Preamble({this.id, this.title, this.image, this.description});

  Preamble.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    image = json["image"];
    description = json["description"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["title"] = title;
    _data["image"] = image;
    _data["description"] = description;
    return _data;
  }

  static List<Preamble> ofGetPreamble(List data) {
    return data.map((e) => Preamble.fromJson(e)).toList();
  }
}
