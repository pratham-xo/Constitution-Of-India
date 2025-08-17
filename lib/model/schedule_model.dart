
import 'package:hive_flutter/adapters.dart';
part 'schedule_model.g.dart'; 
@HiveType(typeId: 1)
class Schedule extends HiveObject{
  @HiveField(0)
  String? id;
  @HiveField(1)
  String? title;
  @HiveField(2)
  String? smallDescription;

  Schedule({this.id, this.title, this.smallDescription});

  Schedule.fromJson(Map<String, dynamic> json) {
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

  static List<Schedule> ofGetSchedule(List data) {
    return data.map((e) => Schedule.fromJson(e)).toList();
  }
}
