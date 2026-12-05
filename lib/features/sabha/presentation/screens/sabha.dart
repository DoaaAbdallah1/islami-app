
import 'package:flutter/material.dart';

import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/extensions/context_extension.dart';

class SabhaScreen extends StatelessWidget {
  const SabhaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          margin:  EdgeInsets.all(context.width * 0.05),
          width: constraints.maxWidth,
          height: constraints.maxHeight,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              
              Image.asset(
                AppAssets.sebhaHead,
                width: constraints.maxWidth * 0.4,
                height:100,
                fit: BoxFit.contain,
              ),
              Positioned(
                top: 90,
                left: 0,
                right: 0,
                child: Image.asset(
                  AppAssets.sebhaBody,
                  fit: BoxFit.contain,
                ),
              ),

            ],
          ),
        );
      },
    );
  }
}
