import 'package:flutter/material.dart';
import 'package:islami/shared/app_theme.dart';
import 'package:islami/tabs/quran/sura.dart';


// ignore: must_be_immutable
class MostRecentlyIteme extends StatelessWidget {
  Sura sura;
  MostRecentlyIteme(this.sura, {super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    Size size = MediaQuery.sizeOf(context);
    return Container(
      padding: EdgeInsets.only(left: 17, right: 0),
      height: double.infinity,
      width: size.width * 0.82,
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                sura.arabicAuranSuras,

                style: textTheme.headlineSmall!.copyWith(color: AppTheme.black),
              ),
              Text(
                sura.englishQuranSurahs,
                style: textTheme.headlineSmall!.copyWith(color: AppTheme.black),
              ),
              Text(
                '${sura.ayaNumber} Verses',

                style: TextStyle(
                  color: AppTheme.black,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Image.asset(
            'assets/images/img_most_recent.png',
            height: size.height * 0.14,
            width: size.width * 0.3,
            fit: BoxFit.fill,
          ),
        ],
      ),
    );
  }
}
