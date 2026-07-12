import 'package:flutter/material.dart';
import 'screens/slide1.dart';
import 'screens/slide2.dart';
import 'screens/slide3.dart';
import 'screens/slide4.dart';
import 'screens/slide5.dart';
import 'screens/slide6.dart';
import 'screens/slide7.dart';
import 'screens/slide8.dart';
import 'screens/slide9.dart';
import 'screens/slide10.dart';
import 'screens/slide11.dart';
import 'screens/slide12.dart';
import 'screens/slide13.dart';
import 'screens/slide14.dart';
import 'screens/slide15.dart';
import 'screens/slide16.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView(
        children: [
          Slide1Screen(),
          Slide2Screen(),
          Slide3Screen(),
          Slide4Screen(),
          Slide5Screen(),
          Slide6Screen(),
          Slide7Screen(),
          Slide8Screen(),
          Slide9Screen(),
          Slide10Screen(),
          Slide11Screen(),
          Slide12Screen(),
          Slide13Screen(),
          Slide14Screen(),
          Slide15Screen(),
          Slide16Screen(),
        ],
      ),
    );
  }
}