import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Slide1Screen(),
    );
  }
}

class Slide1Screen extends StatelessWidget {
  const Slide1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    // Figma frame: 1920 x 1080
    // We scale everything proportionally to the device screen
    final screenW = MediaQuery.of(context).size.width;
    final screenH = MediaQuery.of(context).size.height;

    const figmaW = 1920.0;
    const figmaH = 1080.0;

    // Scale factors
    final scaleX = screenW / figmaW;
    final scaleY = screenH / figmaH;

    // Helper to scale values
    double sx(double val) => val * scaleX;
    double sy(double val) => val * scaleY;

    return SizedBox(
      width: screenW,
      height: screenH,
      child: Stack(
        children: [

          // ── Window / Arch (left, partially off screen) ──
          Positioned(
            top: sy(332),
            left: sx(-191),
            child: SvgPicture.asset(
              'assets/slide1/Window.svg',
              width: sx(326.47),
              height: sy(404.79),
              fit: BoxFit.contain,
            ),
          ),

          // ── TV (bottom left, on floor) ──
          Positioned(
            top: sy(557),
            left: sx(-44),
            child: SvgPicture.asset(
              'assets/slide1/Tv.svg',
              width: sx(487.79),
              height: sy(271.45),
              fit: BoxFit.contain,
            ),
          ),

          // ── Lamp (top center) ──
          Positioned(
            top: sy(-385),
            left: sx(811),
            child: SvgPicture.asset(
              'assets/slide1/Lamp.svg',
              width: sx(122),
              height: sy(778.78),
              fit: BoxFit.contain,
            ),
          ),

          // ── Clock (top right) ──
          Positioned(
            top: sy(133),
            left: sx(1598),
            child: SvgPicture.asset(
              'assets/slide1/Clock.svg',
              width: sx(138.04),
              height: sy(126.23),
              fit: BoxFit.contain,
            ),
          ),

          // ── Shelf / Books (right area) ──
          Positioned(
            top: sy(276),
            left: sx(1374),
            child: SvgPicture.asset(
              'assets/slide1/Shelf.svg',
              width: sx(130.05),
              height: sy(106.66),
              fit: BoxFit.contain,
            ),
          ),

          // ── Plant (far right, on floor) ──
          Positioned(
            top: sy(649),
            left: sx(1736),
            child: SvgPicture.asset(
              'assets/slide1/Plant.svg',
              width: sx(87.75),
              height: sy(182.91),
              fit: BoxFit.contain,
            ),
          ),

          // ── Horizontal Floor Line ──
          Positioned(
            top: sy(831),
            left: 0,
            right: 0,
            child: Container(
              height: 1.3,
              color: Colors.black.withOpacity(0.15),
            ),
          ),

          // ── Headline "let's Get Started" ──
          Positioned(
            top: sy(452),
            left: sx(465),
            child: SvgPicture.asset(
              'assets/slide1/Lets.svg',
              width: sx(1107),
              height: sy(157),
              fit: BoxFit.contain,
            ),
          ),

          // ── Subtitle "Press and hold..." ──
          Positioned(
            top: sy(599),
            left: sx(470),
            child: SvgPicture.asset(
              'assets/slide1/Press.svg',
              width: sx(1032),
              height: sy(29),
              fit: BoxFit.contain,
            ),
          ),

          // ── Cat + Shadow (bottom center-right) ──
          Positioned(
            top: sy(941),
            left: sx(955),
            child: SvgPicture.asset(
              'assets/slide1/Cat.svg',
              width: sx(861.09),
              height: sy(97.85),
              fit: BoxFit.contain,
            ),
          ),

        ],
      ),
    );
  }
}