import 'dart:async';

import 'package:constitution_of_india/view/Onboarding/main_onboarding.dart';
import 'package:constitution_of_india/view/Ui/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(Duration(seconds: 2), () {
      Get.to(() => MainOnboarding());
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(''),
          Align(
            alignment: Alignment.center,
            child: LottieBuilder.asset('assets/animation/India (1).json')),
        ],
      ),
    );
  }
}
