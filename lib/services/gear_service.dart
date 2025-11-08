import '../models/gear.dart';

class GearService {
  final List<Gear> _gears = [];
  List<Gear> get allGears => List.unmodifiable(_gears);
  List<Gear> get availableGears => _gears.where((g) => !g.isRented).toList();
  List<Gear> get rentedGears => _gears.where((g) => g.isRented).toList();

  void addGear(String title, {String? description}) {
    final newGear = Gear(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: description,
    );
    _gears.add(newGear);
  }

  void rentGear(String id) {
    final index = _gears.indexWhere((g) => g.id == id);
    if (index != -1) {
      final gear = _gears[index];
      _gears[index] = gear.copyWith(isRented: true);
    }
  }

  void returnGear(String id) {
    final index = _gears.indexWhere((g) => g.id == id);
    if (index != -1) {
      final gear = _gears[index];
      _gears[index] = gear.copyWith(isRented: false);
    }
  }

  void deleteGear(String id) {
    _gears.removeWhere((g) => g.id == id);
  }
}