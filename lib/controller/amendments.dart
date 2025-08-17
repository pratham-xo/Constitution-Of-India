import 'dart:convert';

import 'package:constitution_of_india/model/amendment_model.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class AmendmentController extends GetxController {
  var amendmentsList = <Amendment>[].obs;
  var bookmarks2 = <Amendment>[].obs;
  final dio = Dio();

  @override
  void onInit() {
    fetchData();
    // TODO: implement onInit
    super.onInit();
  }

  void fetchData() async {
    final url =
        'https://mapi.trycatchtech.com/v3/constitution_of_india/constitution_of_india_amendments';

    var response = await dio.get(url);

    try {
      if (response.data != null) {
        amendmentsList.value = Amendment.ofGetData(jsonDecode(response.data));
      }
    } catch (e) {
      throw Exception('Failed to load');
    }
  }

  void addBookMark(Amendment item) {
    if (!bookmarks2.any((e) => e.id == item.id)) {
      bookmarks2.add(item);
    }
  }

  void removeBookMark(Amendment item) {
    bookmarks2.removeWhere((e) => e.id == item.id);
  }

  bool isBookMarked(String id) {
    return bookmarks2.any((e) => e.id == id);
  }
}
