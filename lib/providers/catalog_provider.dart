import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/rental_item.dart';
class CatalogNotifier extends StateNotifier<List<RentalItem>> {
  CatalogNotifier() : super(_initialItems);
  static final List<RentalItem> _initialItems = [
    RentalItem(
      id: '1',
      name: 'Палатка 4-местная',
      price: 500,
      category: 'Палатки',
      isAvailable: true,
    ),
    RentalItem(
      id: '2',
      name: 'Спальник -5°C',
      price: 300,
      category: 'Спальники',
      isAvailable: true,
    ),
    RentalItem(
      id: '3',
      name: 'Рюкзак 70л',
      price: 250,
      category: 'Рюкзаки',
      isAvailable: false,
    ),
  ];
  void toggleAvailability(String itemId) {
    final index = state.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      final item = state[index];
      final updatedItem = item.copyWith(isAvailable: !item.isAvailable);
      final newList = List<RentalItem>.from(state);
      newList[index] = updatedItem;
      state = newList;
    }
  }
}
final catalogProvider = StateNotifierProvider<CatalogNotifier, List<RentalItem>>(
      (ref) => CatalogNotifier(),
);