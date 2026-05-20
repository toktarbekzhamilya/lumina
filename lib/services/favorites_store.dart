import 'package:flutter/foundation.dart';
import 'favorites_service.dart';

class FavoritesStore {
  FavoritesStore._();

  static final ValueNotifier<Set<String>> ids =
  ValueNotifier<Set<String>>(<String>{});

  static bool isFav(String id) => ids.value.contains(id);

  static Future<void> load() async {
    final favs = await FavoritesService.loadFavorites();
    ids.value = favs.toSet();
  }

  static Future<void> toggle(String id) async {
    final next = {...ids.value};

    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }

    ids.value = next;
    await FavoritesService.saveFavorites(next.toList());
  }

  static Future<void> clear() async {
    ids.value = <String>{};
    await FavoritesService.saveFavorites([]);
  }
}