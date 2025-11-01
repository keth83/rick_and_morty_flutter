import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'app_theme.dart';
import 'features/settings/theme_notifier.dart';
import 'data/models/location_info.dart';
import 'data/models/character.dart';
import 'features/characters/presentation/characters_screen.dart';
import 'features/favorites/presentation/favorites_screen.dart';

/// Инициализация Hive и запуск приложения.
/// Регистрирует адаптеры моделей и открывает боксы для хранения данных.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(LocationInfoAdapter());
  Hive.registerAdapter(CharacterAdapter());
  await Hive.openBox<Character>('characters_box');
  await Hive.openBox('favorites_box');
  // ProviderScope оборачивает всё приложение для доступа к Riverpod провайдерам
  runApp(const ProviderScope(child: MyApp()));
}

/// Главное приложение с навигацией между экранами.
/// Использует IndexedStack для сохранения состояния экранов при переключении.
class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});
  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  int _index = 0;
  final _screens = const [CharactersScreen(), FavoritesScreen()];

  @override
  Widget build(BuildContext context) {
    // Отслеживаем изменение темы через themeNotifierProvider
    final mode = ref.watch(themeNotifierProvider);
    return MaterialApp(
      title: 'Rick & Morty',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: mode,
      home: Scaffold(
        // IndexedStack сохраняет состояние обоих экранов (список прокрутки и т.д.)
        body: IndexedStack(index: _index, children: _screens),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.people),
              label: 'Characters',
            ),
            NavigationDestination(icon: Icon(Icons.star), label: 'Favorites'),
          ],
        ),
      ),
    );
  }
}
