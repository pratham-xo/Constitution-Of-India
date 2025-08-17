import 'dart:convert';

import 'package:constitution_of_india/model/case_studies_model.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';

class CaseStudiesController extends GetxController {
  var caseStudiesList = <Casestudies>[].obs;
  final dio = Dio();

  @override
  void onInit() {
    fetchCaseStudies();
    // TODO: implement onInit
    super.onInit();
  }

  void fetchCaseStudies() async {
    final url =
        'https://mapi.trycatchtech.com/v3/constitution_of_india/constitution_of_india_case_study';
    var response = await dio.get(url);
    try {
      if (response.data != null) {
        caseStudiesList.value = Casestudies.getStudiesData(
          jsonDecode(response.data),
        );
      }
    } catch (e) {
      throw Exception('Error:$e');
    }
  }
}
