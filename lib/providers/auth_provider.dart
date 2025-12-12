import 'package:flutter/foundation.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _currentUser;
  String _email = '';
  String _password = '';
  String _name = '';
  bool _rememberMe = false;
  bool _agreedToTerms = false;

  User? get currentUser => _currentUser;
  String get email => _email;
  String get password => _password;
  String get name => _name;
  bool get rememberMe => _rememberMe;
  bool get agreedToTerms => _agreedToTerms;
  bool get isLoggedIn => _currentUser != null;

  set email(String value) {
    _email = value;
    notifyListeners();
  }

  set password(String value) {
    _password = value;
    notifyListeners();
  }

  set name(String value) {
    _name = value;
    notifyListeners();
  }

  void toggleRememberMe() {
    _rememberMe = !_rememberMe;
    notifyListeners();
  }

  void toggleAgreedToTerms() {
    _agreedToTerms = !_agreedToTerms;
    notifyListeners();
  }

  bool login() {
    if (_email.isEmpty || _password.isEmpty) {
      return false;
    }

    // Здесь должна быть реальная логика аутентификации
    _currentUser = User(
      id: '1',
      name: _name.isNotEmpty ? _name : 'Пользователь',
      email: _email,
      joinDate: DateTime.now(),
      totalOrders: 12,
      rating: 4.8,
    );

    notifyListeners();
    return true;
  }

  bool register() {
    if (_name.isEmpty || _email.isEmpty || _password.isEmpty || !_agreedToTerms) {
      return false;
    }

    _currentUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _name,
      email: _email,
      joinDate: DateTime.now(),
    );

    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    _email = '';
    _password = '';
    notifyListeners();
  }
}