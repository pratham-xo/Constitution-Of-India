import 'dart:convert';

import 'package:constitution_of_india/model/preamble_model.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class PreambleController extends GetxController {
  var preambleList = <Preamble>[].obs;
  final dio = Dio();

  void fetchPreamble() async {
    var response = await dio.get(
      'https://mapi.trycatchtech.com/v3/constitution_of_india/constitution_of_india_preamble',
    );
    try {
      if (response.data != null) {
        preambleList.value = Preamble.ofGetPreamble(jsonDecode(response.data));
      }
    } catch (e) {
      throw Exception('Failed to load');
    }
  }
}
