import 'package:flutter/material.dart';
import 'package:islami/shared/app_theme.dart';
import 'package:islami/shared/selected_nav.dart';
import 'package:islami/shared/unselected_nav.dart';
import 'package:islami/tabs/hadeth/hadeth_tab.dart';
import 'package:islami/tabs/quran/quran_tab.dart';
import 'package:islami/tabs/radio/radio_tab.dart';
import 'package:islami/tabs/sebha/sebha_tab.dart';
import 'package:islami/tabs/time/time_tab.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
 

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

List<Widget> pages = [
  QuranTab(),
  HadethTab(),
  SebhaTab(),
  RadioTab(),
  TimeTab(),
];
int currentindex = 0;
List<String> background = [
  'Background_Quran',
  'Background_hadeth',
  'Background_sebha',
  'Background_Radio',
  'Background_Time',
];

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/${background[currentindex]}.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Image.asset(
                'assets/images/Group 31.png',
                height: MediaQuery.sizeOf(context).height * 0.20,
                fit: BoxFit.fill,
              ),
            ),
            Expanded(child: pages[currentindex]),
          ],
        ),
      ),
      backgroundColor: AppTheme.white,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          if (currentindex == index) return;
          setState(() {
            currentindex = index;
          });
        },
        currentIndex: currentindex,
        items: [
          BottomNavigationBarItem(
            activeIcon: SelectedNav(imagename: 'ic_quran'),
            icon: UnselectedNav(Imagename: 'ic_quran'),
            label: 'Quran',
          ),
          BottomNavigationBarItem(
            activeIcon: SelectedNav(imagename: 'ic_hadeth'),
            icon: UnselectedNav(Imagename: 'ic_hadeth'),
            label: 'Hadeth',
          ),
          BottomNavigationBarItem(
            activeIcon: SelectedNav(imagename: 'ic_sebha'),
            icon: UnselectedNav(Imagename: 'ic_sebha'),
            label: 'Sebha',
          ),
          BottomNavigationBarItem(
            activeIcon: SelectedNav(imagename: 'ic_radio'),
            icon: UnselectedNav(Imagename: 'ic_radio'),
            label: 'Radio',
          ),
          BottomNavigationBarItem(
            activeIcon: SelectedNav(imagename: 'ic_time'),
            icon: UnselectedNav(Imagename: 'ic_time'),
            label: 'Time',
          ),
        ],
      ),
    );
  }
}
