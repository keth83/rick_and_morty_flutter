import 'package:hive/hive.dart';
import '../../data/models/character.dart';

class LocalCache {
  final Box<Character> charactersBox = Hive.box<Character>('characters_box');
  final Box favoritesBox = Hive.box('favorites_box');
  static const _favKey = 'fav_ids';

  Future<void> saveCharacters(List<Character> list) async {
    await charactersBox.putAll({for (final c in list) c.id: c});
  }

  List<Character> getAllCharacters() => charactersBox.values.toList();

  Character? getCharacter(int id) => charactersBox.get(id);

  Set<int> getFavoriteIds() {
    final raw = favoritesBox.get(_favKey, defaultValue: <int>[]);
    return {...(raw as List).cast<int>()};
  }

  Future<void> saveFavoriteIds(Set<int> ids) async {
    await favoritesBox.put(_favKey, ids.toList());
  }
}




