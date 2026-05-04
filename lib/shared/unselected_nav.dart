import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


// ignore: must_be_immutable
class UnselectedNav extends StatelessWidget {
  // ignore: non_constant_identifier_names
  String Imagename;
  // ignore: non_constant_identifier_names
  UnselectedNav({super.key, required this.Imagename});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/Icons/$Imagename.svg',
      height: 22,
      width: 22,
      fit: BoxFit.fill,
    );
  }
}
