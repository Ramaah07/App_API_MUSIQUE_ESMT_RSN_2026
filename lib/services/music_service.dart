import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:appmusique/models/music_model.dart';

class MusicService {
  Future<List<Music>> fetchMusic(String query) async {
    final url =
        'https://api.deezer.com/search?q=$query&output=json';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List musicList = data['data'];

      return musicList
          .map((json) => Music.fromJson(json))
          .toList();
    } else {
      throw Exception('Erreur lors de la recherche');
    }
  }
}
