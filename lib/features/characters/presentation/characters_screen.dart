import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../favorites/providers/favorites_provider.dart';
import '../providers/characters_provider.dart';
import 'widgets/character_card.dart';
import '../../settings/theme_notifier.dart';

/// Экран со списком персонажей.
/// Загружает первую страницу при старте и дотягивает при прокрутке.
class CharactersScreen extends ConsumerStatefulWidget {
  const CharactersScreen({super.key});
  @override
  ConsumerState<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends ConsumerState<CharactersScreen> {
  final _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    // При первом кадре инициируем refresh(), чтобы не дергать данные в build()
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(charactersProvider.notifier).refresh();
    });
    // Триггерим загрузку следующей страницы за 300px до конца списка
    _controller.addListener(() {
      final st = ref.read(charactersProvider);
      if (_controller.position.pixels >
              _controller.position.maxScrollExtent - 300 &&
          !st.isLoading &&
          st.hasMore) {
        ref.read(charactersProvider.notifier).loadNext();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // ref.watch для реактивного обновления при изменении данных
    final state = ref.watch(charactersProvider);
    final favIds = ref.watch(repositoryProvider).getFavoriteIds();
    final toggleFav = ref.watch(toggleFavoriteProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Characters'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            // ref.read для одноразового действия (не нужна подписка на изменения)
            onPressed: () => ref.read(themeNotifierProvider.notifier).toggle(),
            icon: const Icon(Icons.brightness_6),
          ),
        ],
      ),
      body: RefreshIndicator(
        // Pull-to-refresh: перезагружает первую страницу и очищает список
        onRefresh: () => ref.read(charactersProvider.notifier).refresh(),
        child: ListView.builder(
          controller: _controller,
          // +1 элемент для индикатора загрузки в конце
          itemCount: state.items.length + (state.isLoading ? 1 : 0),
          itemBuilder: (c, i) {
            if (i >= state.items.length) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final ch = state.items[i];
            final isFav = favIds.contains(ch.id);
            return CharacterCard(
              character: ch,
              isFavorite: isFav,
              onToggleFavorite: () async {
                await toggleFav(ch.id);
                // Принудительный rebuild для обновления звездочки
                setState(() {});
              },
            );
          },
        ),
      ),
    );
  }
}
