import 'package:flutter/material.dart';
import 'package:islami/home_screen.dart';
import 'package:islami/shared/app_theme.dart';
import 'package:islami/shared/onbording.dart';
import 'package:islami/tabs/hadeth/on_cleck_hadeth.dart';
import 'package:islami/tabs/quran/quren_details.dart';
import 'package:islami/tabs/quran/quren_service.dart';
import 'package:shared_preferences/shared_preferences.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await QurenService.getsuratomostrecently();

  final prefs = await SharedPreferences.getInstance();
  final seenOnboarding = prefs.getBool('onboarding_done') ?? false;


  runApp(MyApp(seenOnboarding: seenOnboarding));
}

class MyApp extends StatelessWidget {
  final bool seenOnboarding;

  const MyApp({super.key,  required this.seenOnboarding,});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightmode,
      darkTheme: AppTheme.darkmode,
      themeMode: ThemeMode.dark,


      home: seenOnboarding ? const HomeScreen() : const Onbording(),


      routes: {
        QurenDetails.routename: (context) => const QurenDetails(),
        OnCleckHadeth.routename: (context) => const OnCleckHadeth(),
      },
    );
  }
}
