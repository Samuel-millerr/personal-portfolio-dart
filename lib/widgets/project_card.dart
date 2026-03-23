import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:personal_portfolio/constants/app_colors.dart';
import 'package:personal_portfolio/widgets/custom_chip.dart';
import 'package:personal_portfolio/widgets/like_button.dart';

class ProjectCard extends StatelessWidget {
  Image projectImage;
  CustomChip customChip;
  String projectTitle;
  String projectDescription;
  String? projectLink;
  ProjectCard({
    super.key,
    required this.projectImage,
    required this.customChip,
    required this.projectTitle,
    required this.projectDescription,
    this.projectLink,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadiusGeometry.all(Radius.circular(12.5)),
        border: BoxBorder.all(
          color: AppColors.border,
          width: 3,
          style: BorderStyle.solid,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          projectImage,
          Padding(
            padding: EdgeInsetsGeometry.all(17.5),
            child: Column(
              spacing: 1,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 8.5),
                Text(
                  projectTitle,
                  style: GoogleFonts.syne(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDetail,
                  ),
                ),
                Text(
                  projectDescription,
                  style: GoogleFonts.spaceMono(
                    fontSize: 14,
                    color: AppColors.muted,
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [customChip, LikeButton()],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
