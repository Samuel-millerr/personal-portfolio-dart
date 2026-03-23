import 'package:flutter/material.dart';
import 'package:personal_portfolio/constants/app_colors.dart';

class LikeButton extends StatefulWidget {
  final bool isLiked;

  const LikeButton({super.key, this.isLiked = false});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  late bool isLiked = widget.isLiked;

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: toggleLike,
      icon: Icon(
        isLiked ? Icons.favorite : Icons.favorite_border,
        size: 36,
        color: AppColors.danger,
      ),
    );
  }
}
