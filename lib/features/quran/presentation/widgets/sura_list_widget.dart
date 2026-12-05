import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_routes.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/quran/data/models/sura_model.dart';

import '../../../../core/constants/app_text_style.dart';
import 'item_sura.dart';

class SuraListWidget extends StatelessWidget {
  final List<SuraModel> suras;

  const SuraListWidget({super.key, required this.suras});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      spacing: context.height * 0.01,
      children: [
        Text("Suras List", style: AppTextStyle.bold16white),

        ListView.separated(
          itemCount: suras.length,
          separatorBuilder: (context, index) => Divider(
            color: AppColors.whiteColor,
            height: 1,
            endIndent: context.width * 0.07,
            indent: context.width * 0.07,
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.souraDetails ,arguments: suras[index]);
              },
              child: ItemSura(sura: suras[index]),
            );
          },
        ),
      ],
    );
  }
}
