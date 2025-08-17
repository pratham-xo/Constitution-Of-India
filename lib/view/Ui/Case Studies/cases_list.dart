import 'package:constitution_of_india/controller/case_studies.dart';
import 'package:constitution_of_india/view/Ui/Case%20Studies/case_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class CasesList extends StatelessWidget {
  const CasesList({super.key});

  @override
  Widget build(BuildContext context) {
    final controller4 = Get.put(CaseStudiesController());
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Background image
            SizedBox(
              height: height,
              width: width,
              child: Image.asset(
                'assets/images/background@3x.png',
                fit: BoxFit.cover,
              ),
            ),

            // Foreground layout
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header image
                Image.asset(
                  'assets/images/case studies@2x.png',
                  width: width,
                  fit: BoxFit.fitWidth,
                ),

                const SizedBox(height: 12),

                // Main title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'CASE STUDIES',
                    style: const TextStyle(
                      fontSize: 25,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Subtitle
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'Some Important Case Studies',
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // List of case studies
                Expanded(
                  child: Obx(() {
                    if (controller4.caseStudiesList.isEmpty) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: controller4.caseStudiesList.length,
                      itemBuilder: (context, index) {
                        final caseItem = controller4.caseStudiesList[index];
                        return Center(
                          child: Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12.0,
                                ),
                                child: GestureDetector(
                                  onTap: () {
                                    Get.to(
                                      () => CaseDetails(
                                        description:
                                            caseItem.smallDescription ?? '',
                                        index: index,
                                      ),
                                    );
                                  },
                                  child: Image.asset(
                                    'assets/images/amendment1_inputbox.png',
                                  ),
                                ),
                              ),
                              Positioned.fill(
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 17.0,
                                    ),
                                    child: GestureDetector(
                                      onTap: () {
                                        Get.to(
                                          () => CaseDetails(
                                            description:
                                                caseItem.smallDescription ?? '',
                                            index: index,
                                          ),
                                        );
                                      },
                                      child: Text(
                                        caseItem.title ?? '',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }),
                ),
              ],
            ),

            // Global back button
            Positioned(
              top: 10,
              left: 10,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: const Icon(
                  Icons.arrow_back,
                  size: 30,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
