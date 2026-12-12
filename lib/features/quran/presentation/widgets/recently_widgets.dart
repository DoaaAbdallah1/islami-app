
import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../core/constants/app_text_style.dart';
import '../../../../core/extensions/context_extension.dart';
import '../../../quran/data/models/sura_model.dart';

class RecentlyWidgets extends StatelessWidget {
  final SuraModel sura;

  const RecentlyWidgets({
    super.key,
    required this.sura,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.souraDetails,
          arguments: sura,
        );
      },
      child: Container(
        width: context.width * 0.75,
        padding: EdgeInsets.all(context.width * 0.03),
        decoration: BoxDecoration(
          color: AppColors.goldColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    sura.englishName,
                    style: AppTextStyle.bold24black,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    sura.name,
                    style: AppTextStyle.bold24black,
                  ),
                  Text(
                    '${sura.numberOfAyahs} Verses',
                    style: AppTextStyle.bold14black,
                  ),
                ],
              ),
            ),
            Image.asset(
              AppAssets.imgMostRecent,
              width: context.width * 0.25,
              height: context.width * 0.25,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
