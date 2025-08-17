import 'package:flutter/material.dart';

class Onboarding3 extends StatelessWidget {
  const Onboarding3({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/law-justice-court-proceedings-isometric-composition-civil-code-book-with-defense-lawyer-defendant-mallet.png', width: width / 1.3),
          Center(
            child: Text(
              'Constitution of India',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          SizedBox(height: 8),
          Text(
            textAlign: TextAlign.center,
            "Explore landmark case studies from across India.",
            style: TextStyle(fontWeight: FontWeight.w300, fontSize: 18),
          ),
        ],
      ),
    );
  }
}
