import 'package:flutter/foundation.dart';
import '../models/gear.dart';

class CatalogProvider with ChangeNotifier {
  final List<Gear> _gearList = [
    Gear(
      id: 1,
      name: 'Палатка 4-местная',
      category: 'tents',
      description: 'Водонепроницаемая палатка для 4 человек с тамбуром',
      price: 500,
      image: 'tent.jpg',
      weight: 5.2,
      material: 'Полиэстер 190T',
      capacity: '4 человека',
      temperature: 'от 0°C до +30°C',
    ),
    Gear(
      id: 2,
      name: 'Рюкзак 70л',
      category: 'backpacks',
      description: 'Трекинговый рюкзак с системой вентиляции спины',
      price: 300,
      image: 'backpack.jpg',
      weight: 2.1,
      material: 'Нейлон Ripstop',
      capacity: '70 литров',
    ),
    Gear(
      id: 3,
      name: 'Спальник -5°C',
      category: 'sleeping',
      description: 'Спальный мешок для температур до -5°C',
      price: 200,
      image: 'sleeping_bag.jpg',
      weight: 1.8,
      material: 'Синтепон',
      temperature: 'комфортная до -5°C',
    ),
    Gear(
      id: 4,
      name: 'Туристическая горелка',
      category: 'cooking',
      description: 'Компактная газовая горелка с регулировкой пламени',
      price: 150,
      image: 'stove.jpg',
      weight: 0.3,
    ),
    Gear(
      id: 5,
      name: 'Палатка 2-местная',
      category: 'tents',
      description: 'Лёгкая палатка для двоих',
      price: 350,
      image: 'tent2.jpg',
      weight: 3.5,
      material: 'Нейлон',
      capacity: '2 человека',
    ),
    Gear(
      id: 6,
      name: 'Термос 1л',
      category: 'cooking',
      description: 'Сохранение температуры до 24 часов',
      price: 100,
      image: 'thermos.jpg',
      weight: 0.7,
    ),
  ];

  final List<String> _categories = [
    'all',
    'tents',
    'backpacks',
    'sleeping',
    'cooking',
  ];

  String _selectedCategory = 'all';

  List<Gear> get gearList => _gearList;
  List<String> get categories => _categories;
  String get selectedCategory => _selectedCategory;

  List<Gear> get filteredGear {
    if (_selectedCategory == 'all') {
      return _gearList;
    }
    return _gearList.where((gear) => gear.category == _selectedCategory).toList();
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
}