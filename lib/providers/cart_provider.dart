import 'package:flutter/foundation.dart';
import '../models/gear.dart';

class CartProvider with ChangeNotifier {
  final List<Gear> _items = [];

  List<Gear> get items => _items;
  int get itemCount => _items.length;

  double get totalPrice {
    return _items.fold(0, (sum, item) => sum + item.price);
  }

  void addItem(Gear gear) {
    _items.add(gear);
    notifyListeners();
  }

  void removeItem(Gear gear) {
    _items.remove(gear);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  bool contains(Gear gear) {
    return _items.contains(gear);
  }
}