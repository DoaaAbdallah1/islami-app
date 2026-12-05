import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:islami/core/constants/app_assets.dart';
import 'package:islami/core/constants/app_text_style.dart';
import 'package:islami/core/extensions/context_extension.dart';
import 'package:islami/features/quran/data/models/sura_model.dart';

import '../widgets/ayah_text_widget.dart';

class SouraDetailsScreen extends StatefulWidget {
  const SouraDetailsScreen({super.key});

  @override
  State<SouraDetailsScreen> createState() => _SouraDetailsScreenState();
}

class _SouraDetailsScreenState extends State<SouraDetailsScreen> {
  String suraContent = '';
  List<String> suraLines = [];

  bool isLoading = true;
  String? errorMessage;

  late SuraModel sura;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    sura = ModalRoute.of(context)!.settings.arguments as SuraModel;

    readSura(sura.id);
  }

  Future<void> readSura(int suraId) async {
    try {
      final content = await rootBundle.loadString(
        'assets/Suras/${suraId + 1}.txt',
      );

      if (!mounted) return;

      setState(() {
        suraLines = content
            .split('\n')
            .map((line) => line.trim())
            .where((line) => line.isNotEmpty)
            .toList();

        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Failed to load Sura';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(sura.englishName)),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Image.asset(
                AppAssets.imgBottomDecoration,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.width * 0.025,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            AppAssets.imgLeftCorner,
                            width: context.width * 0.18,
                          ),
                          Image.asset(
                            AppAssets.imgRightCorner,
                            width: context.width * 0.18,
                          ),
                        ],
                      ),
                    ),
                    Text(sura.name, style: AppTextStyle.bold24Primary.copyWith(fontFamily: 'Amiri')),
                  ],
                ),
                Expanded(
                  child: isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : SingleChildScrollView(
                          child: AyahTextWidget(ayahs: suraLines),
                        ),
                ),
              ],
            ),
          ],
          
        ),
      ),
    );
  }
}
