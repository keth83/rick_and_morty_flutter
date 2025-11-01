import 'package:collection/collection.dart';
import '../datasources/local_cache.dart';
import '../datasources/rick_api_service.dart';
import '../models/character.dart';

enum FavoritesSort { nameAsc, statusAsc }

class CharacterRepository {
  final RickApiService api;
  final LocalCache cache;
  int _totalPages = 1;
  int get totalPages => _totalPages;

  CharacterRepository({required this.api, required this.cache});

  Future<List<Character>> loadPage({
    required int page,
    bool refresh = false,
  }) async {
    try {
      final (list, pages) = await api.fetchCharactersPage(page);
      _totalPages = pages;
      await cache.saveCharacters(list);
      return list;
    } catch (_) {
      // offline fallback: return whatever in cache
      final all = cache.getAllCharacters();
      // rough slice by id to emulate pages
      final sorted = all.sortedBy((c) => c.id);
      final chunk = 20; // API default page size
      final start = (page - 1) * chunk;
      if (start >= sorted.length) return <Character>[];
      final end = (start + chunk).clamp(0, sorted.length);
      return sorted.sublist(start, end);
    }
  }

  List<Character> getCachedAll() => cache.getAllCharacters();

  Set<int> getFavoriteIds() => cache.getFavoriteIds();

  Future<void> toggleFavorite(int id) async {
    final ids = cache.getFavoriteIds();
    if (ids.contains(id)) {
      ids.remove(id);
    } else {
      ids.add(id);
    }
    await cache.saveFavoriteIds(ids);
  }

  List<Character> getFavoritesSorted({required FavoritesSort sort}) {
    final ids = getFavoriteIds();
    final all = getCachedAll().where((c) => ids.contains(c.id)).toList();
    switch (sort) {
      case FavoritesSort.nameAsc:
        all.sort((a, b) => a.name.compareTo(b.name));
        break;
      case FavoritesSort.statusAsc:
        all.sort((a, b) => a.status.compareTo(b.status));
        break;
    }
    return all;
  }
}
