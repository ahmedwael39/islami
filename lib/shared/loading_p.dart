import 'package:flutter/material.dart';
import 'package:islami/shared/app_theme.dart';


// ignore: must_be_immutable
class LoadingP extends StatelessWidget {
  Color? color;
  LoadingP({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(color: color ?? AppTheme.primary),
    );
  }
}
