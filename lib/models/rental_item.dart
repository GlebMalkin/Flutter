class RentalItem {
  final String id;
  final String name;
  final double price;
  final String category;
  final bool isAvailable;

  RentalItem({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    this.isAvailable = true,
  });

  RentalItem copyWith({bool? isAvailable}) {
    return RentalItem(
      id: id,
      name: name,
      price: price,
      category: category,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }
}