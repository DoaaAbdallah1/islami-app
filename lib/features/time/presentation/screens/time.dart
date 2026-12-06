import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/time/data/models/azkar_model.dart';
import 'package:islami/features/time/presentation/widgets/time_widget_all.dart';

class TimeScreen extends StatelessWidget {
  const TimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(

      padding: EdgeInsets.symmetric(horizontal: context.width * 0.04,),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: context.height * 0.02,
          children: [
            TimeWidgetAll(),

            Text("Azkar", style: AppTextStyle.bold16white),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: context.height * 0.02,
                crossAxisSpacing: context.width * 0.02,
                childAspectRatio: 0.9,
              ),
              itemCount: AzkarModel.azkarList.length,
              itemBuilder: (context, index) {
                final azkar = AzkarModel.azkarList[index];

                return Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.width * 0.02,
                    vertical: context.height * 0.02,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.goldColor, width: 2),
                  ),
                  child: Column(
                    spacing: context.height * 0.02,
                    children: [
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.contain,
                          child: Image.asset(azkar.imgPath),
                        ),
                      ),

                      Text(
                        azkar.title,
                        style: AppTextStyle.bold20white,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: context.height * 0.02),
          ],
        ),
      ),
    );
  }
}
