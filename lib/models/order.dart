class Order {
  final String id;
  final DateTime date;
  final double total;
  final String status;
  final List<String> items;
  final String deliveryAddress;
  final String paymentMethod;

  Order({
    required this.id,
    required this.date,
    required this.total,
    required this.status,
    required this.items,
    this.deliveryAddress = 'ул. Примерная, д. 1',
    this.paymentMethod = 'Карта',
  });
}