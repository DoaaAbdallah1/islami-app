import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';

class CardItemTime extends StatelessWidget {
  final String title;
  final String time;
  final bool isPM;
  const CardItemTime({super.key, required this.title, required this.time, required this.isPM});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.width * 0.03,
        vertical: context.width * 0.04,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [AppColors.blackColor, AppColors.brown3Color],
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: AppTextStyle.bold16white),
            Text(time, style: AppTextStyle.bold30White),
            Text(isPM ?"PM":"AM", style: AppTextStyle.bold16white),
          ],
        ),
      ),
    );
  }
}
