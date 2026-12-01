import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/character.dart';

class CharacterRepo {
  CharacterRepo({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<CharacterPage> getCharacters({required int page, required String name}) async {
    final uri = Uri.https('rickandmortyapi.com', '/api/character/', {
      'page': '$page',
      'name': name.trim(),
    });
    final response = await _client.get(uri);

    // 404 — по такому имени никого нет.
    if (response.statusCode == 404) return CharacterPage.empty;
    if (response.statusCode != 200) {
      throw Exception('Ошибка сервера: ${response.statusCode}');
    }
    return CharacterPage.fromJson(
      json.decode(response.body) as Map<String, dynamic>,
    );
  }
}
