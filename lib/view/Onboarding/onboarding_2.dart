import 'package:flutter/material.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/indian_constitute.png',width: width/1,),
          SizedBox(height: 6),
          Center(
            child: Text(
              'Constitution of India',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          SizedBox(height: 35),
          Center(
            child: Text(
              'Explore the constitution that shapes our nation.',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w300, fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
