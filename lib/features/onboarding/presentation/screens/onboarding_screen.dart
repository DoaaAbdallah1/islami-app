import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_routes.dart';
import 'package:islami/core/constants/app_strings.dart';
import 'package:material_ui/material_ui.dart' as material;

import '../../../../core/constants/app_text_style.dart';
import '../../../../core/extensions/context_extension.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final introKey = GlobalKey<IntroductionScreenState>();

  void _onIntroEnd() {
    if (!mounted) return;

    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
  }

  Widget _buildImage(String image) {
    return Image.asset(
      image,
      fit: BoxFit.contain,
      width: context.width * 0.72,
      height: 280,
    );
  }

  @override
  Widget build(BuildContext context) {
    const pageDecoration = PageDecoration(
      titleTextStyle: AppTextStyle.bold24Primary,
      bodyTextStyle: AppTextStyle.bold20Primary,
      bodyPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      pageColor: AppColors.blackColor,
      imagePadding: EdgeInsets.zero,
      imageFlex: 8,
      bodyFlex: 5,
    );

    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isCompact = constraints.maxWidth < 350;

              final dotSize = isCompact ? 5.0 : 7.0;
              final activeDotWidth = isCompact ? 14.0 : 18.0;
              final logoSize = math.min(context.width * 0.6, 220.0);
              print('logoSize: $logoSize, context.width: ${context.width}');

              final introHeight = math.max(
                520.0,
                constraints.maxHeight - logoSize - 30,
              );

              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 30,
                    children: [
                      Image.asset(
                        AppAssets.welcomeLogo,
                        width: logoSize,
                        height: logoSize,
                      ),

                      SizedBox(
                        height: introHeight,
                        child: IntroductionScreen(
                          key: introKey,
                          globalBackgroundColor: AppColors.blackColor,
                          allowImplicitScrolling: true,

                          pages: [
                            PageViewModel(
                              title: AppStrings.onboardingWelcomeToIslamiApp0,
                              body: '',
                              image: _buildImage(AppAssets.welcomeStart),
                              decoration: pageDecoration,
                            ),
                            PageViewModel(
                              title: AppStrings.onboardingWelcomeToIslami1,
                              body: AppStrings.onboardingCommunityWelcome1,
                              image: _buildImage(AppAssets.kabba),
                              decoration: pageDecoration,
                            ),
                            PageViewModel(
                              title: AppStrings.onboardingReadingTheQuran2,
                              body: AppStrings.onboardingReadAndYourLord2,
                              image: _buildImage(AppAssets.welcomeReading),
                              decoration: pageDecoration,
                            ),
                            PageViewModel(
                              title: AppStrings.onboardingBearish3,
                              body: AppStrings.onboardingPraiseTheName3,
                              image: _buildImage(AppAssets.bearish),
                              decoration: pageDecoration,
                            ),
                            PageViewModel(
                              title: AppStrings.onboardingHolyQuranRadio4,
                              body: AppStrings.onboardingRadioDescription4,
                              image: _buildImage(AppAssets.radio),
                              decoration: pageDecoration,
                            ),
                          ],

                          onDone: _onIntroEnd,

                          showBackButton: true,
                          showSkipButton: false,

                          backStyle: material.TextButton.styleFrom(
                            alignment: .centerStart,
                          ),
                          nextStyle: material.TextButton.styleFrom(
                            alignment: .centerEnd,
                          ),
                          doneStyle: material.TextButton.styleFrom(
                            alignment: .centerEnd,
                          ),

                          back: Text(
                            AppStrings.onboardingBack,
                            style: AppTextStyle.bold16Primary,
                          ),
                          next: Text(
                            AppStrings.onboardingNext,
                            style: AppTextStyle.bold16Primary,
                          ),
                          done: Text(
                            AppStrings.onboardingFinish,
                            style: AppTextStyle.bold16Primary,
                          ),

                          curve: Curves.fastLinearToSlowEaseIn,
                          controlsMargin: const EdgeInsets.all(0),

                          dotsDecorator: DotsDecorator(
                            size: Size(dotSize, dotSize),
                            color: AppColors.grayColor,
                            activeSize: Size(activeDotWidth, dotSize),
                            activeColor: AppColors.goldColor,
                            spacing: EdgeInsets.symmetric(
                              horizontal: isCompact ? 2 : 4,
                            ),
                            activeShape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(27),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
