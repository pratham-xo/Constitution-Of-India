import 'dart:convert';

import 'package:constitution_of_india/model/schedule_model.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/adapters.dart';

class ScheduleController extends GetxController {
  var scheduleList = <Schedule>[].obs;
  var bookmarks = <Schedule>[].obs;
  final dio = Dio();

  @override
  void onInit() {
    super.onInit();
    fetchSchedules();
  }

  void fetchSchedules() async {
    var response = await dio.get(
      'https://mapi.trycatchtech.com/v3/constitution_of_india/constitution_of_india_schedule',
    );
    try {
      if (response.data != null) {
        scheduleList.value = Schedule.ofGetSchedule(jsonDecode(response.data));
      }
    } catch (e) {
      throw Exception('Failed to load error:$e');
    }
  }

  
}
