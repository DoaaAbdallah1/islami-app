
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../features/quran/data/models/sura_model.dart';

class RecentlyReadProvider extends ChangeNotifier {
  static const String _storageKey = 'recently_read_surahs';
  static const int _maxItems = 12;

  List<SuraModel> _recentSurahs = [];

  List<SuraModel> get recentSurahs => List.unmodifiable(_recentSurahs);

  bool _isLoading = true;

  bool get isLoading => _isLoading;

  // Load recently read surahs from SharedPreferences.
  Future<void> loadRecentlyRead() async {
    final prefs = await SharedPreferences.getInstance();

    final savedIds = prefs.getStringList(_storageKey) ?? [];

    _recentSurahs = savedIds
        .map((id) => int.tryParse(id))
        .whereType<int>()
        .map((id) => SuraModel.suras.firstWhere(
              (surah) => surah.id == id,
            ))
        .toList();

    _isLoading = false;
    notifyListeners();
  }

  // Add a surah to recently read.
  Future<void> addRecentlyRead(int surahId) async {
    final surah = SuraModel.suras.firstWhere(
      (surah) => surah.id == surahId,
    );

    _recentSurahs.removeWhere((item) => item.id == surahId);

    _recentSurahs.insert(0, surah);

    if (_recentSurahs.length > _maxItems) {
      _recentSurahs = _recentSurahs.sublist(0, _maxItems);
    }

    await _saveRecentlyRead();
    notifyListeners();
  }

  // Save surah IDs locally.
  Future<void> _saveRecentlyRead() async {
    final prefs = await SharedPreferences.getInstance();

    final ids = _recentSurahs
        .map((surah) => surah.id.toString())
        .toList();

    await prefs.setStringList(_storageKey, ids);
  }

  // Clear reading history.
  Future<void> clearRecentlyRead() async {
    _recentSurahs.clear();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);

    notifyListeners();
  }
}
