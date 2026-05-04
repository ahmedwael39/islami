import 'package:flutter/material.dart';
import 'package:islami/tabs/quran/sura.dart';


// ignore: must_be_immutable
class SuraItem extends StatelessWidget {
  Sura sura;

  SuraItem({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Container(
            alignment: Alignment.center,
            height: 52,
            width: 52,
            margin: EdgeInsets.only(right: 24),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Vector (1).png'),
              ),
            ),
            child: Text(
              '${sura.num}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                sura.englishQuranSurahs,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 10),
              Text(
                '${sura.ayaNumber} Verses  ',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ],
          ),
          Spacer(),
          Text(
            sura.arabicAuranSuras,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}
