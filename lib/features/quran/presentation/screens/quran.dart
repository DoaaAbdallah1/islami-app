import 'package:flutter/material.dart';
import 'package:islami/core/extensions/context_extension.dart';

import '../../data/models/sura_model.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/most_recently_widgets.dart';
import '../widgets/sura_list_widget.dart';

class QuranScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  List<SuraModel> filteredSuras = SuraModel.suras;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.width * 0.04),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .stretch,
          spacing: context.height * 0.02,
          children: [
            CustomTextField(onChanged: onChanged),
            const MostRecentlyWidgets(),
            SuraListWidget(suras: filteredSuras),
          ],
        ),
      ),
    );
  }

  void onChanged(String value) {
    filteredSuras = SuraModel.suras
        .where((sura) => sura.name.toLowerCase().contains(value.toLowerCase()))
        .toList();
    setState(() {});
  }
}
