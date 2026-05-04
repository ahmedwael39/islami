import 'package:flutter/material.dart';
import 'package:islami/shared/app_theme.dart';
import 'package:islami/shared/loading_p.dart';
import 'package:islami/tabs/quran/quren_service.dart';
import 'package:islami/tabs/quran/sura.dart';


class QurenDetails extends StatefulWidget {
  static String routename = '/qurendetails';

  const QurenDetails({super.key});

  @override
  State<QurenDetails> createState() => _QurenDetailsState();
}

class _QurenDetailsState extends State<QurenDetails> {
  late Sura sura;
  List<String> ayat = [];

  @override
  Widget build(BuildContext context) {

    sura = ModalRoute.of(context)!.settings.arguments as Sura;


    if (ayat.isEmpty) {
      txtsura();
    }

    return Scaffold(
      backgroundColor: AppTheme.black,
      appBar: AppBar(
         elevation: 0,
        scrolledUnderElevation: 0,

        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          color: AppTheme.primary,
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: AppTheme.black,


        title: Text(
          sura.englishQuranSurahs,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppTheme.primary,
          ),
        ),
        centerTitle: true,
      ),


      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset('assets/images/Mask group (2).png'),
                Text(
                  sura.arabicAuranSuras,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primary,
                    fontFamily: 'Amiri',
                  ),
                ),
                Image.asset('assets/images/Mask group (3).png'),
              ],
            ),
          ),

          const SizedBox(height: 16),


          if (sura.arabicAuranSuras != "التوبة")
            Text(
              'بِسْمِ اللَّهِ الرَّحْمٰنِ الرَّحِيمِ',
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontFamily: 'Amiri',
                fontWeight: FontWeight.bold,
                color: AppTheme.primary,
              ),
            ),

          const SizedBox(height: 30),


          Expanded(
            child: ayat.isEmpty

                ? LoadingP()
                : ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 20,
                    ),


                    itemBuilder: (_, index) {
                      final ayaText = ayat[index].trim();
                      if (ayaText.isEmpty) return const SizedBox();

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Directionality(
                          textDirection:
                              TextDirection.rtl,
                          child: Text.rich(
                            TextSpan(
                              children: [

                                TextSpan(
                                  text: ayaText,
                                  style: TextStyle(
                                    fontSize: 23,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.primary,
                                    height: 1.7,
                                    fontFamily: 'Amiri',
                                  ),
                                ),


                                const WidgetSpan(child: SizedBox(width: 8)),


                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 4),
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        Image.asset(
                                          'assets/images/ayah_divider(2).png',
                                          width: 38,
                                          height: 38,
                                          color: AppTheme.primary,
                                        ),
                                        Text(
                                          '${index + 1}',
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            textAlign:
                                TextAlign.center,
                          ),
                        ),
                      );
                    },


                    // ignore: unnecessary_underscores
                    separatorBuilder: (_, __) => const SizedBox(height: 20),
                    itemCount: ayat.length,
                  ),
          ),


          Image.asset('assets/images/bottom_sura.png'),
        ],
      ),
    );
  }


  Future<void> txtsura() async {

    String suratext = await QurenService.getsurtxt(sura.num);


    ayat = suratext.split('\n');

    
    setState(() {});
  }
}
