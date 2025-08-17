import 'package:constitution_of_india/controller/schedule.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class Favorites extends StatelessWidget {
  const Favorites({super.key});

  @override
  Widget build(BuildContext context) {
    final cntrl2 = Get.find<ScheduleController>();
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
         
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: double.infinity,
            child: Image.asset(
              'assets/images/background@2x.png',
              fit: BoxFit.fill,
            ),
          ),
          Obx(() {
            if (cntrl2.bookmarks.isEmpty) {
              return Center(child: Text("No BookMarks added Yet",style: TextStyle(fontSize: 16),));
            }
            return ListView.builder(
              itemCount: cntrl2.bookmarks.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    elevation: 2,
                    child: ListTile(
                      title: Text(cntrl2.bookmarks[index].title ?? ''),
                      subtitle: Text(
                        cntrl2.bookmarks[index].smallDescription ?? '',
                        maxLines: 3,
                      ),
                    ),
                  ),
                );
              },
            );
          }),
           Positioned(
            top: height * 0.07,
            left: 4,
            child: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Icon(Icons.arrow_back, size: 30, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
