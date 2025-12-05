import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritesNotifier extends StateNotifier<List<String>> {
  FavoritesNotifier() : super([]);

  void toggleFavorite(String itemId) {
    if (state.contains(itemId)) {
      state = state.where((id) => id != itemId).toList();
    } else {
      state = [...state, itemId];
    }
  }

  bool isFavorite(String itemId) {
    return state.contains(itemId);
  }
}
final favoritesProvider = StateNotifierProvider<FavoritesNotifier, List<String>>(
      (ref) => FavoritesNotifier(),
);