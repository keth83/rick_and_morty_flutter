import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/exceptions.dart';
import '../models/character.dart';

class RickApiService {
  final http.Client client;
  RickApiService(this.client);

  Future<(List<Character>, int)> fetchCharactersPage(int page) async {
    final uri = Uri.parse(
      'https://rickandmortyapi.com/api/character?page=$page',
    );
    final res = await client.get(uri);
    if (res.statusCode != 200) {
      throw ServerException('HTTP ${res.statusCode}');
    }
    final json = jsonDecode(res.body) as Map<String, dynamic>;
    final results = (json['results'] as List).cast<Map<String, dynamic>>();
    final characters = results.map(Character.fromJson).toList();
    final info = json['info'] as Map<String, dynamic>;
    final totalPages = (info['pages'] as num).toInt();
    return (characters, totalPages);
  }
}




