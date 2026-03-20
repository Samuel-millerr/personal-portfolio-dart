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
      alignment: AlignmentGeometry.center,
      padding: EdgeInsetsGeometry.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        color: AppColors.card,
        border: BoxBorder.all(
          color: AppColors.border,
          width: 2,
          style: BorderStyle.solid,
        ),
      ),
      height: 85,
      width: 120,
      child: Column(
        children: [
          Text(
            number,
            style: GoogleFonts.syne(
              fontSize: 23,
              fontWeight: FontWeight.w800,
              color: AppColors.accent,
            ),
          ),
          SizedBox(height: 2),
          Text(
            text,
            style: GoogleFonts.spaceMono(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}
