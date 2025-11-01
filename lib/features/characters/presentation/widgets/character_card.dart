import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../../data/models/character.dart';

/// Карточка персонажа. Показывает имя/статус/локацию и звезду избранного.
class CharacterCard extends StatelessWidget {
  final Character character;
  // true — персонаж в избранном; влияет на иконку и обводку
  final bool isFavorite;
  // Коллбек переключения избранного (хранится в репозитории через провайдер)
  final VoidCallback onToggleFavorite;

  const CharacterCard({
    super.key,
    required this.character,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AnimatedContainer(
      // Плавная смена обводки/тени при изменении isFavorite
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          width: isFavorite ? 2 : 1,
          color: isFavorite ? scheme.primary : scheme.outline.withOpacity(0.25),
        ),
        boxShadow:
            isFavorite
                ? [
                  // Неоновый "портал" — мягкое свечение для избранных
                  BoxShadow(
                    blurRadius: 24,
                    spreadRadius: 1,
                    color: scheme.primary.withOpacity(0.35),
                  ),
                  BoxShadow(
                    blurRadius: 8,
                    spreadRadius: -2,
                    color: scheme.primary.withOpacity(0.25),
                  ),
                ]
                : [
                  BoxShadow(
                    blurRadius: 10,
                    spreadRadius: -4,
                    color: Colors.black.withOpacity(0.15),
                  ),
                ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Row(
          children: [
            // Картинка персонажа слева (кэшируется через CachedNetworkImage)
            SizedBox(
              width: 110,
              height: 110,
              child: CachedNetworkImage(
                imageUrl: character.image,
                fit: BoxFit.cover,
              ),
            ),

            // Информация: имя, статус/вид, локация + кнопка избранного справа
            Expanded(
              child: ListTile(
                title: Text(
                  character.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(
                    '${character.status} • ${character.species}\n${character.location.name}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                trailing: _FavoriteButton(
                  isFavorite: isFavorite,
                  onPressed: onToggleFavorite,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Кнопка избранного со сбалансированной анимацией:
/// - AnimatedSwitcher даёт fade + scale при переключении звезды
/// - Лёгкий "нажим" при тапе (уменьшение на 8%)
class _FavoriteButton extends StatefulWidget {
  final bool isFavorite;
  final VoidCallback onPressed;
  const _FavoriteButton({required this.isFavorite, required this.onPressed});

  @override
  State<_FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<_FavoriteButton>
    with SingleTickerProviderStateMixin {
  // Анимация "нажима" при тапе (короткая, 120ms)
  late final AnimationController _pressCtrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 120),
    lowerBound: 0.0,
    upperBound: 0.08,
  );

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return GestureDetector(
      // Отслеживаем начало/конец тапа для анимации нажима
      onTapDown: (_) => _pressCtrl.forward(),
      onTapCancel: () => _pressCtrl.reverse(),
      onTapUp: (_) => _pressCtrl.reverse(),
      onTap: widget.onPressed,
      behavior: HitTestBehavior.opaque,
      child: AnimatedBuilder(
        animation: _pressCtrl,
        builder: (context, child) {
          // Лёгкий "нажим": уменьшаем на 8% при тапе
          final scale = 1.0 - _pressCtrl.value;
          return Transform.scale(scale: scale, child: child);
        },
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          switchInCurve: Curves.easeOutBack,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, anim) {
            // Одновременно Fade + Scale для плавного перехода звезда ↔ звезда с заливкой
            return FadeTransition(
              opacity: anim,
              child: ScaleTransition(
                scale: Tween(begin: 0.8, end: 1.0).animate(anim),
                child: child,
              ),
            );
          },
          child: Icon(
            widget.isFavorite ? Icons.star : Icons.star_border,
            // ValueKey обязателен: без него AnimatedSwitcher не поймёт, что иконка изменилась
            key: ValueKey(widget.isFavorite),
            size: 28,
            color:
                widget.isFavorite ? scheme.secondary : scheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
