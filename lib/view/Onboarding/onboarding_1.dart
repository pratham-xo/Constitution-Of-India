import 'package:flutter/material.dart';

class Onboarding2 extends StatelessWidget {
  const Onboarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/563-Photoroom.png'),
          SizedBox(height: 12,),
          Center(child: Text('Judgement',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),),
          SizedBox(height: 40,),
          Center(child: Text('Know about all the supreme court judgemnents',textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.w300,fontSize: 18)),)
        ],
      ),
    );
  }
}