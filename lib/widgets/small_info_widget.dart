import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:personal_portfolio/constants/app_colors.dart';

class SmallInfoWidget extends StatelessWidget {
  String number;
  String text;
  SmallInfoWidget({super.key, required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 50,
      color: AppColors.accent,
      child: Column(children: [Text(number), Text(text)]),
    );
  }
}
