class User {
  final String id;
  String name;
  String email;
  int loyaltyPoints;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.loyaltyPoints = 0,
  });

  void updateName(String newName) {
    name = newName;
  }

  void updateEmail(String newEmail) {
    email = newEmail;
  }

  void addLoyaltyPoints(int points) {
    loyaltyPoints += points;
  }
}