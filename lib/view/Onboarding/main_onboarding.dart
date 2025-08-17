import 'package:constitution_of_india/view/Onboarding/onboarding_1.dart';
import 'package:constitution_of_india/view/Onboarding/onboarding_2.dart';
import 'package:constitution_of_india/view/Onboarding/onboarding_3.dart';
import 'package:constitution_of_india/view/Ui/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class MainOnboarding extends StatefulWidget {
  const MainOnboarding({super.key});

  @override
  State<MainOnboarding> createState() => _MainOnboardingState();
}

class _MainOnboardingState extends State<MainOnboarding> {
  bool isLastPage = false;

  @override
  Widget build(BuildContext context) {
    PageController cntrl = PageController();
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            onPageChanged: (value) {
              isLastPage = (value == 2);
              setState(() {});
            },
            controller: cntrl,
            children: [Onboarding1(), Onboarding2(), Onboarding3()],
          ),
          Container(
            alignment: Alignment(0, 0.68),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                isLastPage?  TextButton(onPressed: () {
                  
                },child: Text(''),):  TextButton(
                    onPressed: () {
                      cntrl.jumpToPage(2);
                    },
                    child: Text('Skip'),
                  ),
                  SmoothPageIndicator(controller: cntrl, count: 3),
                  isLastPage
                      ? TextButton(
                          onPressed: () {
                            cntrl.nextPage(
                              duration: Duration(milliseconds: 500),
                              curve: Curves.easeIn,
                            );
                          },
                          child: GestureDetector(
                            onTap: () {
                              Get.to(() => Dashboard());
                            },
                            child: Text('Done'),
                          ),
                        )
                      : TextButton(
                          onPressed: () {
                            cntrl.nextPage(
                              duration: Duration(milliseconds: 500),
                              curve: Curves.easeIn,
                            );
                          },
                          child: Text('Next'),
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
