class Gear {
  final int id;
  final String name;
  final String category;
  final String description;
  final double price;
  final String image;
  final double weight;
  final String material;
  final String capacity;
  final String temperature;

  Gear({
    required this.id,
    required this.name,
    this.category = 'tents',
    this.description = 'Качественное туристическое снаряжение',
    required this.price,
    required this.image,
    this.weight = 2.5,
    this.material = 'Полиэстер',
    this.capacity = '4 человека',
    this.temperature = 'от -5°C до +25°C',
  });
}