import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:islami/shared/app_theme.dart';


// ignore: must_be_immutable
class SelectedNav extends StatelessWidget {
  // ignore: non_constant_identifier_names
  String imagename;
  // ignore: non_constant_identifier_names
  SelectedNav({super.key, required this.imagename});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 19, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(66),
      ),
      child: SvgPicture.asset(
        'assets/Icons/$imagename.svg',
        height: 22,
        width: 22,
        fit: BoxFit.fill,
        colorFilter: ColorFilter.mode(AppTheme.white, BlendMode.srcIn),
      ),
    );
  }
}
