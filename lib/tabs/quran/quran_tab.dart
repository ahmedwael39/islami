import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami/shared/app_theme.dart';
import 'package:islami/tabs/quran/most_recently_section.dart';
import 'package:islami/tabs/quran/quren_details.dart';
import 'package:islami/tabs/quran/quren_service.dart';
import 'package:islami/tabs/quran/sura.dart';
import 'package:islami/tabs/quran/sura_item.dart';


class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: TextField(
            style: Theme.of(context).textTheme.titleMedium,
            decoration: InputDecoration(
              filled: true,
              fillColor: AppTheme.black.withValues(alpha: 0.7),

              hintStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppTheme.white.withValues(alpha: 0.7),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(width: 1, color: AppTheme.primary),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(width: 1, color: AppTheme.primary),
              ),
              hintText: 'Sura Name',
              prefixIcon: SvgPicture.asset(
                'assets/images/quran-svgrepo-com 1.svg',
                colorFilter: ColorFilter.mode(
                  AppTheme.primary,
                  BlendMode.srcIn,
                ),
                height: 20,
                width: 20,
                fit: BoxFit.scaleDown,
              ),
            ),
            onChanged: (qurey) {
              QurenService.Surasearch(qurey);
              setState(() {});
            },
          ),
        ),
        SizedBox(height: 20),
        MostRecently(),
        SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: Text(
            'Suras List',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        // SizedBox(height: 20),
        Expanded(
          child: ListView.separated(
            physics: BouncingScrollPhysics(),
            itemBuilder: (_, index) {
              Sura sura = QurenService.surasearchrueaslt[index];
              return InkWell(
                onTap: () async {
                  QurenService.addsuratomostrecently(sura);
                  await Navigator.of(
                    context,
                  ).pushNamed(QurenDetails.routename, arguments: sura);
                  setState(() {});
                },
                child: SuraItem(sura: sura),
              );
            },
            separatorBuilder: (context, index) => Padding(
              padding: EdgeInsetsDirectional.only(start: 64, end: 64),
              child: Container(
                width: double.infinity,
                height: 1,
                color: Colors.grey[300],
              ),
            ),
            itemCount: QurenService.surasearchrueaslt.length,
          ),
        ),
      ],
    );
  }
}
