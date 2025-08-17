import 'package:constitution_of_india/controller/news_articles.dart';
import 'package:constitution_of_india/view/Ui/News%20Articles/news_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class NewsArticleslist extends StatelessWidget {
  const NewsArticleslist({super.key});

  @override
  Widget build(BuildContext context) {
    final controller3 = Get.put(NewsArticlesController());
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
                  'assets/images/newspaperimage@2x.png',
                  width: width,
                  fit: BoxFit.fitWidth,
                ),

                const SizedBox(height: 12),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    'NEWS ARTICLES',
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
                    if (controller3.articlesList.isEmpty) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: controller3.articlesList.length,
                      itemBuilder: (context, index) {
                        final article = controller3.articlesList[index];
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
                                      () => NewsDetails(
                                        description:
                                            article.smallDescription ?? '',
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
                                      vertical: 16.0,
                                    ),
                                    child: GestureDetector(
                                      onTap: () {
                                        Get.to(
                                          () => NewsDetails(
                                            description:
                                                controller3
                                                    .articlesList[index]
                                                    .smallDescription ??
                                                '',
                                            index: index,
                                          ),
                                        );
                                      },
                                      child: Text(
                                        article.title ?? '',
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
