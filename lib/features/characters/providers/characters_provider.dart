import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../../../data/datasources/local_cache.dart';
import '../../../data/datasources/rick_api_service.dart';
import '../../../data/repositories/character_repository.dart';
import '../../../data/models/character.dart';

final repositoryProvider = Provider<CharacterRepository>((ref) {
  final repo = CharacterRepository(
    api: RickApiService(http.Client()),
    cache: LocalCache(),
  );
  return repo;
});

class CharactersState {
  final List<Character> items;
  final int page;
  final bool isLoading;
  final bool hasMore;
  final String? error;
  const CharactersState({
    this.items = const [],
    this.page = 0,
    this.isLoading = false,
    this.hasMore = true,
    this.error,
  });

  CharactersState copyWith({
    List<Character>? items,
    int? page,
    bool? isLoading,
    bool? hasMore,
    String? error,
  }) => CharactersState(
    items: items ?? this.items,
    page: page ?? this.page,
    isLoading: isLoading ?? this.isLoading,
    hasMore: hasMore ?? this.hasMore,
    error: error,
  );
}

class CharactersNotifier extends AutoDisposeNotifier<CharactersState> {
  CharacterRepository get _repo => ref.read(repositoryProvider);

  @override
  CharactersState build() => const CharactersState();

  Future<void> loadNext() async {
    if (state.isLoading || !state.hasMore) return;
    state = state.copyWith(isLoading: true, error: null);
    final nextPage = state.page + 1;
    try {
      final list = await _repo.loadPage(page: nextPage);
      final merged =
          {...state.items, ...list}.toList()
            ..sort((a, b) => a.id.compareTo(b.id));
      final hasMore = nextPage < _repo.totalPages && list.isNotEmpty;
      state = state.copyWith(
        items: merged,
        page: nextPage,
        isLoading: false,
        hasMore: hasMore,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> refresh() async {
    state = const CharactersState();
    await loadNext();
  }
}

final charactersProvider =
    AutoDisposeNotifierProvider<CharactersNotifier, CharactersState>(
      CharactersNotifier.new,
    );
