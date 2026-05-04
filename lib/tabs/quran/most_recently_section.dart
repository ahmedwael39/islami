import 'package:flutter/material.dart';
import 'package:islami/tabs/quran/most_recently_iteme.dart';
import 'package:islami/tabs/quran/quren_service.dart';


class MostRecently extends StatelessWidget {
  const MostRecently({super.key});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    Size size = MediaQuery.sizeOf(context);
    return Visibility(
      visible: QurenService.mostRecently.isNotEmpty,
      child: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Most Recently', style: textTheme.titleMedium),
            SizedBox(height: 20),
            SizedBox(
              height: size.height * 0.16,
              child: ListView.separated(
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) =>
                    MostRecentlyIteme(
                      QurenService.mostRecently.reversed.toList()[index],
                    ),
                separatorBuilder: (BuildContext context, int index) =>
                    SizedBox(width: 16),
                itemCount: QurenService.mostRecently.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
