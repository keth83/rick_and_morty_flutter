import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/character_repository.dart';
import '../../characters/providers/characters_provider.dart';
import '../../../data/models/character.dart';

final favoritesSortProvider = StateProvider<FavoritesSort>(
  (_) => FavoritesSort.nameAsc,
);

final favoritesListProvider = Provider<List<Character>>((ref) {
  final repo = ref.watch(repositoryProvider);
  final sort = ref.watch(favoritesSortProvider);
  return repo.getFavoritesSorted(sort: sort);
});

final toggleFavoriteProvider = Provider((ref) {
  final repo = ref.watch(repositoryProvider);
  return (int id) async {
    await repo.toggleFavorite(id);
    ref.invalidate(favoritesListProvider);
  };
});
