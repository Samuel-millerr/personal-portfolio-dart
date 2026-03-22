import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:personal_portfolio/constants/app_colors.dart';

class ExperienceCard extends StatelessWidget {
  IconData icon;
  String enterpriseName;
  String position;
  String startYear;
  String endYear;
  ExperienceCard({
    super.key,
    required this.icon,
    required this.enterpriseName,
    required this.position,
    required this.startYear,
    required this.endYear,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: AlignmentGeometry.center,
      padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        color: AppColors.card,
        border: BoxBorder.all(
          color: AppColors.border,
          width: 2,
          style: BorderStyle.solid,
        ),
      ),
      height: 75,
      width: MediaQuery.of(context).size.width,
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(6.5),
            decoration: BoxDecoration(
              color: AppColors.muted.withAlpha(70),
              borderRadius: BorderRadiusGeometry.all(Radius.circular(2.5)),
            ),
            child: Icon(icon, color: AppColors.textDetail, size: 40),
          ),
          SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                enterpriseName,
                style: GoogleFonts.syne(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDetail,
                ),
              ),
              Text(
                position,
                style: GoogleFonts.spaceMono(
                  fontSize: 13,
                  color: AppColors.muted,
                ),
              ),
              Row(
                children: [
                  Text(
                    startYear,
                    style: GoogleFonts.spaceMono(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
                  Text(
                    "-",
                    style: GoogleFonts.spaceMono(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
                  Text(
                    endYear,
                    style: GoogleFonts.spaceMono(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
