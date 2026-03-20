import 'package:flutter/material.dart';
import 'package:personal_portfolio/constants/app_colors.dart';

class Avatar extends StatelessWidget {
  double? size = 125;
  String photo;
  Avatar({super.key, this.size, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [AppColors.accent, AppColors.accent2],
          begin: Alignment.topLeft,
          end: Alignment.topRight,
        ),
      ),
      child: CircleAvatar(
        backgroundImage: NetworkImage(
          photo,
        ),
      ),
    );
  }
}
