
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_text_style.dart';
import '../../../../core/extensions/context_extension.dart';
import '../providers/recently_read_provider.dart';
import 'recently_widgets.dart';

class MostRecentlyWidgets extends StatelessWidget {
  const MostRecentlyWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<RecentlyReadProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (provider.recentSurahs.isEmpty) {
          return const SizedBox.shrink();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: context.height * 0.01,
          children: [
            Text(
              "Most Recently",
              style: AppTextStyle.bold16white,
            ),
            SizedBox(
              height: context.height * 0.18,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: provider.recentSurahs.length,
                separatorBuilder: (_, _) => SizedBox(
                  width: context.width * 0.02,
                ),
                itemBuilder: (context, index) {
                  return RecentlyWidgets(
                    sura: provider.recentSurahs[index],
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
