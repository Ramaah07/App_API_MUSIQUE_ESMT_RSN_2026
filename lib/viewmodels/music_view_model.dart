import 'package:flutter/material.dart';
import 'package:appmusique/models/music_model.dart';
import 'package:appmusique/services/music_service.dart';

class MusicViewModel extends ChangeNotifier {
  final MusicService _musicService = MusicService();

  List<Music> musics = [];
  bool isLoading = false;
  String currentQuery = "queen";

  Future<void> searchMusic(String query) async {
    if (query.isEmpty) return;

    currentQuery = query;
    isLoading = true;
    notifyListeners();

    try {
      musics = await _musicService.fetchMusic(query);
    } catch (e) {
      debugPrint(e.toString());
    }

    isLoading = false;
    notifyListeners();
  }

  // Chargement initial
  void loadInitialMusic() {
    searchMusic(currentQuery);
  }
}
