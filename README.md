Мобильное приложение на Flutter, которое загружает персонажей из публичного Rick and Morty API, позволяет добавлять их в избранное и работать офлайн за счёт локального кэша.

Репозиторий: https://github.com/keth83/rick_and_morty_flutter/tree/main

Краткое описание

Список персонажей с карточками: изображение, имя, статус/вид, локация.

Пагинация при прокрутке.

Экран «Избранное» с сортировкой и удалением.

Оффлайн-доступ: данные кэшируются локально (Hive).

Тёмная тема с переключателем.

Кастомные анимации (иконка «избранное» и неоновая рамка карточки).

Инструкция по сборке и запуску
Требования окружения

Flutter: 3.29.3 (channel stable)

Dart: 3.7.2

(опционально) DevTools: 2.42.3

Проверьте окружение:

flutter doctor

Клонирование и установка зависимостей
git clone https://github.com/keth83/rick_and_morty_flutter.git
cd rick_and_morty_flutter

flutter pub get

Генерация кода (Hive адаптеры)
flutter packages pub run build_runner build --delete-conflicting-outputs

Запуск (development)
# Android / iOS
flutter run

# Web (Chrome)
flutter run -d chrome

Сборка (release)
# Android
flutter build apk

# iOS
flutter build ios

# Web
flutter build web

Версии зависимостей

Ниже указаны основные пакеты, используемые проектом. Актуальные значения берутся из pubspec.yaml текущей ветки:

Пакет	Версия
flutter_riverpod	2.6.1
http	1.2.2
hive	2.2.3
hive_flutter	1.1.0
hive_generator (dev)	2.0.1
build_runner (dev)	2.5.4
cached_network_image	3.4.1
shared_preferences	2.2.3

Примечание: во время flutter pub get инструмент может сообщать о доступных более новых версиях. Для стабильности используйте версии, зафиксированные в вашем pubspec.yaml.

Структура проекта (кратко)
lib/
  main.dart
  app_theme.dart
  data/
    models/            # Character, LocationInfo (Hive)
    datasources/       # RickApiService (REST), LocalCache (Hive)
    repositories/      # CharacterRepository (онлайн/офлайн, избранное)
  features/
    characters/        # экран списка, провайдеры, карточка
    favorites/         # экран избранного, провайдеры
    settings/          # ThemeNotifier (переключение тем)

API

Документация: https://rickandmortyapi.com/documentation

Базовый эндпоинт персонажей: https://rickandmortyapi.com/api/character?page=1

Примечания

Для Android добавьте разрешение интернета в android/app/src/main/AndroidManifest.xml:

<uses-permission android:name="android.permission.INTERNET"/>


Избранное сохраняется локально (по id), оффлайн-режим использует кэш персонажей (Hive).
