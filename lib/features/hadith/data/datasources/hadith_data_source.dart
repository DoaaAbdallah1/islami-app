
import 'package:flutter/services.dart';

import '../models/hadith_model.dart';

class HadithDataSource {
  Future<List<HadithModel>> loadHadiths() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);

    final files = manifest.listAssets()
        .where((path) =>
            path.startsWith('assets/Hadeeth/') &&
            RegExp(r'h\d+\.txt$').hasMatch(path))
        .toList();

    files.sort((a, b) {
      final idA = int.parse(
        RegExp(r'h(\d+)\.txt$').firstMatch(a)!.group(1)!,
      );

      final idB = int.parse(
        RegExp(r'h(\d+)\.txt$').firstMatch(b)!.group(1)!,
      );

      return idA.compareTo(idB);
    });

    final List<HadithModel> hadiths = [];

    for (final file in files) {
      final id = int.parse(
        RegExp(r'h(\d+)\.txt$').firstMatch(file)!.group(1)!,
      );

      final text = await rootBundle.loadString(file);

      final lines = text.trim().split('\n');

      hadiths.add(
        HadithModel(
          id: id,
          title: lines.first.trim(),
          content: lines.skip(1).join('\n').trim(),
        ),
      );
    }

    return hadiths;
  }
}
