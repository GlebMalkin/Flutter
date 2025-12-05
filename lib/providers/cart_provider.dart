import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/rental_item.dart';

class CartNotifier extends StateNotifier<List<RentalItem>> {
  CartNotifier() : super([]);

  void addItem(RentalItem item) {
    if (!state.contains(item)) {
      state = [...state, item];
    }
  }
  void removeItem(String itemId) {
    state = state.where((item) => item.id != itemId).toList();
  }
  void clearCart() {
    state = [];
  }
  double get total {
    return state.fold(0, (sum, item) => sum + item.price);
  }
}
final cartProvider = StateNotifierProvider<CartNotifier, List<RentalItem>>(
      (ref) => CartNotifier(),
);