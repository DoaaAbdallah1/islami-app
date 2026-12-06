import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/time/presentation/widgets/card_item_time.dart';

class TimeWidgetAll extends StatefulWidget {
  const new({super.key});

  @override
  State<TimeWidgetAll> createState() => _TimeWidgetAllState();
}

class _TimeWidgetAllState extends State<TimeWidgetAll> {
  late final PageController _pageController;

  int selectedIndex = 2;

  final List<Map<String, String>> prayerTimes = [
    {'title': 'FAJR', 'time': '05:04', 'period': 'AM'},
    {'title': 'DHUHR', 'time': '01:01', 'period': 'PM'},
    {'title': 'ASR', 'time': '04:38', 'period': 'PM'},
    {'title': 'MAGHRIB', 'time': '07:57', 'period': 'PM'},
    {'title': 'ISHA', 'time': '09:15', 'period': 'PM'},
  ];

  @override
  void initState() {
    super.initState();

    _pageController = PageController(
      initialPage: selectedIndex,
      viewportFraction: 0.31,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.brown2Color,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        
        children: [
          // Header
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.width * 0.04,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: .end,
              children: [
                Flexible(
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Positioned(
                        bottom: 0,
                        child: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: AppColors.goldColor,
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: AppColors.brown2Color,
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(50),
                          ),
                        ),
                      ),
                      Text(
                        "16 Jul, 2024\n",
                        style: AppTextStyle.bold16white,
                        textAlign: .left,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.width * 0.12,
                    vertical: context.height * 0.025,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.goldColor,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Pray Time',
                        style: AppTextStyle.bold20Primary.copyWith(
                          color: AppColors.blackWithOpacity70,
                        ),
                      ),
                      Text('Tuesday', style: AppTextStyle.bold20Black),
                    ],
                  ),
                ),
                Flexible(
                  child: Stack(
                    alignment: Alignment.bottomLeft,
                    children: [
                      Positioned(
                        bottom: 0,
                        child: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: AppColors.goldColor,
                          ),
                        ),
                      ),
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: AppColors.brown2Color,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(50),
                          ),
                        ),
                      ),
                      Text(
                        "16 Jul, 2024\n",
                        style: AppTextStyle.bold16white,
                        textAlign: .right,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        
          // Prayer Times
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: context.height * 0.005,
            ),
            decoration: BoxDecoration(
              color: AppColors.goldColor,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: context.height * 0.20,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: prayerTimes.length,
                    physics: const BouncingScrollPhysics(),
                    onPageChanged: (index) {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      final prayer = prayerTimes[index];
        
                      return Center(
                        child: AnimatedScale(
                          scale: selectedIndex == index ? 1.0 : 0.80,
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeInOut,
                          child: CardItemTime(
                            title: prayer['title']!,
                            time: prayer['time']!,
                            isPM: prayer['period'] == 'PM',
                          ),
                        ),
                      );
                    },
                  ),
                ),
        
                SizedBox(height: context.height * 0.01),
        
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Icon(
                      Icons.volume_off_rounded,
                      color: Colors.transparent,
                    ),
                    RichText(
                      text: TextSpan(
                        text: 'Next Pray ',
                        style: AppTextStyle.bold16Primary.copyWith(
                          color: AppColors.blackWithOpacity70,
                        ),
                        children: [
                          TextSpan(
                            text: '- 02:32',
                            style: AppTextStyle.bold16Black,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.volume_off_rounded,
                      color: AppColors.blackColor,
                    ),
                  ],
                ),
                SizedBox(height: context.height * 0.01),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
