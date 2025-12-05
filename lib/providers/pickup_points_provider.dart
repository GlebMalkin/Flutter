import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/pickup_point.dart';
class PickupPointsNotifier extends StateNotifier<List<PickupPoint>> {
  PickupPointsNotifier() : super(_initialPoints);
  static final List<PickupPoint> _initialPoints = [
    PickupPoint(
      id: '1',
      name: 'Центральный пункт',
      address: 'ул. Ленина, 10',
      phone: '+7 (999) 123-45-67',
      hours: '09:00-21:00',
      isSelected: true,
    ),
    PickupPoint(
      id: '2',
      name: 'Северный филиал',
      address: 'пр. Мира, 25',
      phone: '+7 (999) 765-43-21',
      hours: '10:00-20:00',
    ),
    PickupPoint(
      id: '3',
      name: 'Южный склад',
      address: 'ул. Южная, 5',
      phone: '+7 (999) 555-55-55',
      hours: '08:00-22:00',
    ),
  ];
  void toggleSelection(String pointId) {
    final index = state.indexWhere((point) => point.id == pointId);
    if (index != -1) {
      final updatedList = List<PickupPoint>.from(state);
      updatedList[index] = updatedList[index].copyWith(
        isSelected: !updatedList[index].isSelected,
      );
      state = updatedList;
    }
  }
  void selectOnlyOne(String pointId) {
    final updatedList = state.map((point) {
      return point.copyWith(isSelected: point.id == pointId);
    }).toList();
    state = updatedList;
  }
}
final pickupPointsProvider = StateNotifierProvider<PickupPointsNotifier, List<PickupPoint>>(
      (ref) => PickupPointsNotifier(),
);