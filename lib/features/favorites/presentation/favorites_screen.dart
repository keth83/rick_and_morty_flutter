import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../characters/presentation/widgets/character_card.dart';
import '../../characters/providers/characters_provider.dart';
import '../providers/favorites_provider.dart';

// ВАЖНО: импортируем enum из репозитория
import '../../../data/repositories/character_repository.dart'
    show FavoritesSort;

/// Экран избранных персонажей с сортировкой.
/// Отображает список избранного (через favoritesListProvider) и меню сортировки.
class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // favoritesListProvider автоматически сортирует по favoritesSortProvider
    final items = ref.watch(favoritesListProvider);
    final sort = ref.watch(favoritesSortProvider);
    final toggleFav = ref.watch(toggleFavoriteProvider);
    final ids = ref.watch(repositoryProvider).getFavoriteIds();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        actions: [
          // Меню сортировки: изменение favoritesSortProvider пересортирует список
          PopupMenuButton<FavoritesSort>(
            initialValue: sort,
            onSelected: (FavoritesSort v) {
              ref.read(favoritesSortProvider.notifier).state = v;
            },
            itemBuilder:
                (c) => const <PopupMenuEntry<FavoritesSort>>[
                  PopupMenuItem<FavoritesSort>(
                    value: FavoritesSort.nameAsc,
                    child: Text('By name'),
                  ),
                  PopupMenuItem<FavoritesSort>(
                    value: FavoritesSort.statusAsc,
                    child: Text('By status'),
                  ),
                ],
          ),
        ],
      ),
      body:
          items.isEmpty
              ? const Center(child: Text('No favorites'))
              : ListView.builder(
                itemCount: items.length,
                itemBuilder: (c, i) {
                  final ch = items[i];
                  return CharacterCard(
                    character: ch,
                    isFavorite: ids.contains(ch.id),
                    onToggleFavorite: () async {
                      await toggleFav(ch.id);
                      // Инвалидация провайдера для обновления отсортированного списка
                      ref.invalidate(favoritesListProvider);
                    },
                  );
                },
              ),
    );
  }
}
