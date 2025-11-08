class Gear {
  final String id;
  final String title;
  final String? description;
  final DateTime createdAt;
  final bool isRented;

  Gear({
    required this.id,
    required this.title,
    this.description,
    DateTime? createdAt,
    this.isRented = false,
  }) : createdAt = createdAt ?? DateTime.now();

  Gear copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? createdAt,
    bool? isRented,
  }) {
    return Gear(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      isRented: isRented ?? this.isRented,
    );
  }
}



