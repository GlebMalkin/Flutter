import 'package:flutter/material.dart';

class UserState extends ChangeNotifier {
  String _userName = 'Гость';
  final List<String> _cartItems = [];

  String get userName => _userName;
  List<String> get cartItems => _cartItems;

  void setUserName(String newName) {
    _userName = newName;
    notifyListeners();
  }

  void addToCart(String gearId) {
    _cartItems.add(gearId);
    notifyListeners();
  }

  void removeFromCart(String gearId) {
    _cartItems.remove(gearId);
    notifyListeners();
  }
}