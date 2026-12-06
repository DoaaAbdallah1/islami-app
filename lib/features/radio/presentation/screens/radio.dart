import 'package:flutter/material.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/radio/data/models/radio_model.dart';

import '../widgets/radio_list_widgets.dart';
import '../widgets/reciters_list_widget.dart';
import '../widgets/tab_widget.dart';

class RadioScreen extends StatefulWidget {
  const RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen> {
  int selectedIndex = 0;
  List<RadioModel> radioList = [
    RadioModel(
      id: 0,
      name: 'Radio 1',
      url: 'https://example.com/radio1',
      isMuted: false,
      isPlaying: false,
    ),
    RadioModel(
      id: 1,
      name: 'Radio 2',
      url: 'https://example.com/radio2',
      isMuted: true,
      isPlaying: true,
    ),
  ];
  List<RadioModel> recitersList = [
    RadioModel(
      id: 0,
      name: 'Reciter 1',
      url: 'https://example.com/reciter1',
      isMuted: false,
      isPlaying: false,
    ),
    RadioModel(
      id: 1,
      name: 'Reciter 2',
      url: 'https://example.com/reciter2',
      isMuted: false,
      isPlaying: true,
    ),
    RadioModel(
      id: 2,
      name: 'Reciter 3',
      url: 'https://example.com/reciter3',
      isMuted: false,
      isPlaying: false,
    ),
    RadioModel(
      id: 3,
      name: 'Reciter 4',
      url: 'https://example.com/reciter4',
      isMuted: false,
      isPlaying: true,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.width * 0.03),
      child: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            spacing: context.height * 0.02,
            children: [
              Row(
                children: [
                  TabWidget(
                    title: 'Radio',
                    isSelected: selectedIndex == 0,
                    onTap: () {
                      if (selectedIndex != 0) {
                        setState(() {
                          selectedIndex = 0;
                        });
                      }
                    },
                  ),
                  TabWidget(
                    title: 'Reciters',
                    isSelected: selectedIndex == 1,
                    onTap: () {
                      if (selectedIndex != 1) {
                        setState(() {
                          selectedIndex = 1;
                        });
                      }
                    },
                  ),
                ],
              ),

              if (selectedIndex == 0)
                Placeholder(
                  color: Colors.transparent,
                  fallbackHeight: context.height,
                  child: RadioListWidget(
                    radioList: radioList,
                    onItemTap: (index) {},
                  ),
                ),
              if (selectedIndex == 1)
                Placeholder(
                  color: Colors.transparent,
                  fallbackHeight: context.height,
                  child: RecitersListWidget(
                    recitersList: recitersList,
                    onItemTap: (index) {},
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
