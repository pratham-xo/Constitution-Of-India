import 'package:constitution_of_india/controller/amendments.dart';
import 'package:constitution_of_india/view/Ui/Amendments/amendment_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AmendmentsPage extends StatelessWidget {
  const AmendmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller2 = Get.put(AmendmentController());
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            SizedBox(
              height: height,
              width: width,
              child: Image.asset(
                'assets/images/background@3x.png',
                fit: BoxFit.cover,
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                Image.asset(
                  'assets/images/amendmentimage@2x.png',
                  width: width,
                  fit: BoxFit.fitWidth,
                ),

                const SizedBox(height: 12),

               
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'AMENDMENT',
                    style: const TextStyle(
                      fontSize: 25,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

               
                Expanded(
                  child: Obx(() {
                    if (controller2.amendmentsList.isEmpty) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: controller2.amendmentsList.length,
                      itemBuilder: (context, index) {
                        final amendment = controller2.amendmentsList[index];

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
                                      () => AmendmentDetails(
                                        description:
                                            amendment.smallDescription ?? '',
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
                                      vertical: 20.0,
                                    ),
                                    child: Text(
                                      amendment.title ?? '',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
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
