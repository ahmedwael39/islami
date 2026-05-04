import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/shared/app_theme.dart';
import 'package:islami/shared/loading_p.dart';
import 'package:islami/tabs/hadeth/hadeth.dart';
import 'package:islami/tabs/hadeth/on_cleck_hadeth.dart';


// ignore: must_be_immutable
class HadethCarousl extends StatefulWidget {
  int index;

  HadethCarousl({super.key, required this.index});

  @override
  State<HadethCarousl> createState() => _HadethCarouslState();
}

class _HadethCarouslState extends State<HadethCarousl> {
  Hadeth? hadeth;
  @override
  Widget build(BuildContext context) {
    if (hadeth == null) {
      gethadeth();
    }
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          OnCleckHadeth.routename,
          arguments: hadeth,
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.only(top: 12, left: 8, right: 8),
        decoration: BoxDecoration(
          color: AppTheme.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  'assets/images/left_corner.png',
                  color: AppTheme.black,
                  fit: BoxFit.fill,
                ),

                // SizedBox(width: 50),
                if (hadeth != null)
                  Expanded(
                    child: Text(
                      hadeth!.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.black,
                      ),
                    ),
                  ),

                Image.asset(
                  'assets/images/right_corner.png',
                  color: AppTheme.black,
                  fit: BoxFit.fill,
                ),
              ],
            ),
            Expanded(
              child: Container(
                height: double.infinity,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/HadithCardBackGround 1.png',
                    ),
                  ),
                ),
                child: hadetx.isEmpty
                    ? LoadingP()
                    : ListView.separated(
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (BuildContext context, int index) => Text(
                          hadeth!.content[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.black,
                            height: 1.8,
                          ),
                        ),
                        separatorBuilder: (_, index) => Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 8,
                          ),
                          child: Divider(color: Colors.grey[400], thickness: 1),
                        ),

                        itemCount: hadeth!.content.length,
                      ),
              ),
            ),
            Image.asset(
              'assets/images/Mosque-02 2 (1).png',
              color: AppTheme.black,
              fit: BoxFit.fill,
            ),
          ],
        ),
      ),
    );
  }

  List<String> hadetx = [];

  Future<void> gethadeth() async {
    String gethadethtext = await rootBundle.loadString(
      'assets/text/h${widget.index + 1}.txt',
    );
    hadetx = gethadethtext.split('\n');
    String title = hadetx[0];
    hadetx.removeAt(0);
    List<String> content = hadetx;
    hadeth = Hadeth(content: content, title: title, num: widget.index + 1);

    setState(() {});
  }
}
