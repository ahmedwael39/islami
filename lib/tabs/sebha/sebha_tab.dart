import 'package:flutter/material.dart';
import 'package:islami/shared/app_theme.dart';


class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int count = 0;
  double angle = 0;
  int index = 0;

  List<String> azkar = [
    'سبحان الله',
    'الحمد لله',
    'لا اله الا الله',
    'الله اكبر',
  ];

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return Column(
      children: [
        Text(
          'سَبِّحِ اسْمَ رَبِّكَ الأعلى ',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: AppTheme.white,
          ),
        ),
        SizedBox(height: size.height * 0.05),
        Center(child: Image.asset('assets/images/head_sebha1.png')),
        Stack(
          alignment: Alignment.center,
          children: [
            InkWell(
              onTap: () {
                onclicked();
              },
              child: Transform.rotate(
                angle: angle,
                child: Image.asset(
                  'assets/images/SebhaBody.png',
                  height: size.height * 0.42,
                ),
              ),
            ),
            Column(
              children: [
                Text(
                  azkar[index],
                  style: TextStyle(
                    color: AppTheme.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  '$count',
                  style: TextStyle(
                    color: AppTheme.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  void onclicked() {
    angle += 20;
    count++;
    if (count % 33 == 0) {
      index++;
    }
    if (index == azkar.length) {
      index = 0;
      count = 0;
    }
    setState(() {});
  }
}
