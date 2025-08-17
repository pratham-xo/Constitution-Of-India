import 'package:constitution_of_india/controller/schedule.dart';
import 'package:constitution_of_india/view/Ui/schedules/schedule_1.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';

class SchedulesPage extends StatefulWidget {
  const SchedulesPage({super.key});

  @override
  State<SchedulesPage> createState() => _SchedulesPageState();
}

class _SchedulesPageState extends State<SchedulesPage> {
  final controller = Get.find<ScheduleController>();

  @override
  Widget build(BuildContext context) {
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
                  'assets/images/schedule image@2x.png',
                  width: width,
                  fit: BoxFit.fitWidth,
                ),

                const SizedBox(height: 12),

              
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'Schedule',
                    style: const TextStyle(
                      fontSize: 25,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Schedule List with expanded because inside column
                Expanded(
                  child: Obx(() {
                    if (controller.scheduleList.isEmpty) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: controller.scheduleList.length,
                      itemBuilder: (context, index) {
                        return Center(
                          child: Stack(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12.0),
                                child: GestureDetector(
                                  onTap: () {
                                    Get.to(() => ScheduleDetails(
                                          description: controller.scheduleList[index].smallDescription ?? '',
                                          index: index,
                                        ));
                                  },
                                  child: Image.asset('assets/images/amendment1_inputbox.png'),
                                ),
                              ),
                              Positioned.fill(
                                child: Align(
                                  alignment: Alignment.center,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                                    child: Text(
                                      controller.scheduleList[index].title ?? '',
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
                child: const Icon(Icons.arrow_back, size: 30, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
