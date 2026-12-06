import 'package:islami/core/constants/app_assets.dart';

class AzkarModel {
  final String title;
  final String imgPath;
  AzkarModel({required this.title, required this.imgPath});

  static List<AzkarModel> azkarList = [
    AzkarModel(title: "Evening Azkar", imgPath: AppAssets.azkarSabah),
    AzkarModel(title: "Morning Azkar", imgPath: AppAssets.azkarMasan),
    AzkarModel(title: "Night Azkar", imgPath: AppAssets.azkarMasan),
    AzkarModel(title: "Morning Azkar", imgPath: AppAssets.azkarMasan),
  ];
}
