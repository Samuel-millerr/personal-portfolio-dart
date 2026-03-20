import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomChip extends StatelessWidget {
  Color chipColor;
  String chipText;
  CustomChip({super.key, required this.chipColor, required this.chipText});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: chipColor, width: 1.5),
        borderRadius: BorderRadius.circular(14),
        color: chipColor.withAlpha(25),
      ),
      child: Text(
        chipText,
        style: GoogleFonts.spaceMono(fontSize: 13, color: chipColor),
      ),
    );
  }
}
