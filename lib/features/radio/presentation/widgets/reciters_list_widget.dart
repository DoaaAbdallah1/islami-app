import 'package:flutter/material.dart';
import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/constants/app_colors.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/radio/data/models/radio_model.dart';

class RecitersListWidget extends StatelessWidget {
  final List<RadioModel> recitersList;
  final Function(int) onItemTap;
  const RecitersListWidget({
    super.key,
    required this.recitersList,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      itemCount: recitersList.length,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final reciter = recitersList[index];
        return Container(
          margin: EdgeInsets.symmetric(vertical: context.width * 0.02),
          decoration: BoxDecoration(
            color: AppColors.goldColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            children: [
              Positioned(
                bottom: reciter.isPlaying ? -40 : 0,
                left: reciter.isPlaying ? -20 : 0,
                right: reciter.isPlaying ? -20 : 0,
                child: reciter.isPlaying
                    ? Image.asset(
                        AppAssets.bgPlayRadioItem,
                        fit: BoxFit.fill,
                        width: double.infinity,
                      )
                    : Image.asset(
                        AppAssets.imgBottomDecoration,
                        color: AppColors.blackWithOpacity20,
                        fit: BoxFit.fill,
                        width: double.infinity,
                      ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: context.width * 0.02,
                  vertical: context.width * 0.03,
                ),
    
                child: Column(
                  children: [
                    Text(reciter.name, style: AppTextStyle.bold20Black),
                    SizedBox(height: context.width * 0.05),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.stop_rounded,
                            color: Colors.transparent,
                            size: 30,
                          ),
                          onPressed: null,
                        ),
                        IconButton(
                          icon: Icon(
                            reciter.isPlaying
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                            color: AppColors.blackColor,
                            size: 44,
                          ),
                          onPressed: () {
                            // Handle play button press
                            onItemTap(index);
                          },
                        ),
    
                        IconButton(
                          icon: Icon(
                            reciter.isMuted
                                ? Icons.volume_off_rounded
                                : Icons.volume_up_rounded,
                            color: AppColors.blackColor,
                            size: 30,
                          ),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
