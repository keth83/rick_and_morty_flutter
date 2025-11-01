import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppTab { characters, favorites }

final currentTabProvider = StateProvider<AppTab>((ref) => AppTab.characters);

