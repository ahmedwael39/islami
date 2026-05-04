// ignore: file_names

import 'package:flutter/material.dart';
import 'package:islami/home_screen.dart';
import 'package:islami/shared/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// ignore: camel_case_types
class onbordingex {
  final String title;
  final String image1;
  final String body;

  onbordingex({
    required this.title,
    required this.image1,
    required this.body,
  });
}

class Onbording extends StatefulWidget {
  const Onbording({super.key});

  @override
  State<Onbording> createState() => _OnbordingState();
}

class _OnbordingState extends State<Onbording> {
  List<onbordingex> bording = [
    onbordingex(
      image1: 'assets/images/Group.png',
      title: 'Welcome To Islmi App',
      body: '',
    ),
    onbordingex(
      image1: 'assets/images/Frame 3.png',
      title: 'Welcome To Islami',
      body: 'We Are Very Excited To Have You In Our Community',
    ),
    onbordingex(
      image1: 'assets/images/Frame 3 (1).png',
      title: 'Reading the Quran',
      body: 'Read, and your Lord is the Most Generous',
    ),
    onbordingex(
      image1: 'assets/images/Frame 3 (2).png',
      title: 'Bearish',
      body: 'Praise the name of your Lord, the Most High',
    ),
    onbordingex(
      image1: 'assets/images/Frame 3 (3).png',
      title: 'Holy Quran Radio',
      body:
          'You can listen to the Holy Quran Radio through the application for free and easily',
    ),
  ];

  var controller = PageController();

  bool isLast = false;
  int currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.black,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              itemBuilder: (context, index) =>
                  onbording(bording[index]),
              controller: controller,
              itemCount: bording.length,
              physics: BouncingScrollPhysics(),
              onPageChanged: (int index) {
                setState(() {
                  currentPageIndex = index;
                  isLast = index == bording.length - 1;
                });
              },
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: currentPageIndex > 0
                      ? () => controller.previousPage(
                            duration:
                                const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          )
                      : null,
                  child: Text(
                    'Back',
                    style: TextStyle(
                      color: currentPageIndex > 0
                          ? const Color(0xFFE2BE7F)
                          : Colors.grey,
                    ),
                  ),
                ),
                SmoothPageIndicator(
                  controller: controller,
                  count: bording.length,
                  effect: JumpingDotEffect(
                    activeDotColor: Color(0xFFE2BE7F),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    if (isLast) {
                      final prefs =
                          await SharedPreferences.getInstance();
                      await prefs.setBool(
                          'onboarding_done', true);
                      // ignore: use_build_context_synchronously
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) =>
                              const HomeScreen(),
                        ),
                      );
                    } else {
                      controller.nextPage(
                        duration:
                            const Duration(milliseconds: 500),
                        curve:
                            Curves.fastEaseInToSlowEaseOut,
                      );
                    }
                  },
                  child: const Text(
                    'Next',
                    style:
                        TextStyle(color: Color(0xFFE2BE7F)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget onbording(onbordingex model) => SafeArea(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding:
                  const EdgeInsets.only(top: 10.0),
              child: Image.asset(
                'assets/images/Group 31.png',
                height: 171,
                width: 291,
                fit: BoxFit.contain,
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.only(bottom: 20.0),
              child: Image.asset(
                model.image1,
                height: 300,
                width: 300,
                fit: BoxFit.contain,
              ),
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      bottom: 40.0),
                  child: Text(
                    model.title,
                    style: TextStyle(
                      fontSize: 24,
                      color: Color(0xFFE2BE7F),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Padding(
                  padding:
                      const EdgeInsets.all(20),
                  child: Text(
                    model.body,
                    style: TextStyle(
                      fontSize: 17,
                      color: Color(0x00ffe27f),
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
}
