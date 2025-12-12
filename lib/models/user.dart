class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final DateTime joinDate;
  final int totalOrders;
  final double rating;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.phone = '+7 (999) 123-45-67',
    required this.joinDate,
    this.totalOrders = 0,
    this.rating = 0.0,
  });
}