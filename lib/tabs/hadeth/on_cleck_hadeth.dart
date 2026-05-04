import 'package:flutter/material.dart';
import 'package:islami/shared/app_theme.dart';
import 'package:islami/tabs/hadeth/hadeth.dart';


// ignore: must_be_immutable
class OnCleckHadeth extends StatefulWidget {
  static String routename = '/hadethdetails';

  const OnCleckHadeth({super.key});

  @override
  State<OnCleckHadeth> createState() => _OnCleckHadethState();
}

class _OnCleckHadethState extends State<OnCleckHadeth> {
  @override
  Widget build(BuildContext context) {
    // نحصل على البيانات المرسلة من الشاشة السابقة
    final args = ModalRoute.of(context)?.settings.arguments;

    // التأكد إن البيانات موجودة ونوعها صحيح
    if (args == null || args is! Hadeth) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Text(
            'حدث خطأ أثناء تحميل الحديث',
            style: TextStyle(color: Colors.red, fontSize: 18),
          ),
        ),
      );
    }

    final hadeth = args;

    return Scaffold(
      backgroundColor: AppTheme.black,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: AppTheme.primary,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: AppTheme.black,
        title: Text(
          'Hadeth ${hadeth.num}',
          style: const TextStyle(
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
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset('assets/images/Mask group (2).png'),
                Expanded(
                  child: Text(
                    hadeth.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primary, 
                    ),
                  ),
                ),
                Image.asset('assets/images/Mask group (3).png'),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: ListView.separated(
                physics: BouncingScrollPhysics(),
                itemBuilder: (BuildContext context, int index) => Text(
                  hadeth.content[index],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primary,
                    height: 1.8,
                  ),
                ),
                separatorBuilder: (_, index) => Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 8,
                  ),
                  child: Divider(color: Colors.grey[400], thickness: 1),
                ),
                itemCount: hadeth.content.length,
              ),
            ),
          ),
          Image.asset('assets/images/bottom_sura.png'),
        ],
      ),
    );
  }
}
