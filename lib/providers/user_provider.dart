import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user.dart';

class UserNotifier extends StateNotifier<User> {
  UserNotifier() : super(_initialUser);

  static final User _initialUser = User(
    id: 'user_001',
    name: 'Глеб Малкин',
    email: 'malkin@example.com',
    loyaltyPoints: 150,
  );

  void updateName(String newName) {
    state = User(
      id: state.id,
      name: newName,
      email: state.email,
      loyaltyPoints: state.loyaltyPoints,
    );
  }

  void updateEmail(String newEmail) {
    state = User(
      id: state.id,
      name: state.name,
      email: newEmail,
      loyaltyPoints: state.loyaltyPoints,
    );
  }

  void addLoyaltyPoints(int points) {
    state = User(
      id: state.id,
      name: state.name,
      email: state.email,
      loyaltyPoints: state.loyaltyPoints + points,
    );
  }

  String get loyaltyLevel {
    if (state.loyaltyPoints >= 200) return 'Gold';
    if (state.loyaltyPoints >= 100) return 'Silver';
    return 'Bronze';
  }
}

final userProvider = StateNotifierProvider<UserNotifier, User>(
      (ref) => UserNotifier(),
);