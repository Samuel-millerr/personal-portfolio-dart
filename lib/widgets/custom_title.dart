import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:personal_portfolio/constants/app_colors.dart';

class CustomTitle extends StatelessWidget {
  final String title;
  const CustomTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: GoogleFonts.syne(
        color: AppColors.textDetail,
        fontSize: 26,
        fontWeight: FontWeight.w800,
        height: 1.1,
      ),
    );
  }
}
