class PickupPoint {
  final String id;
  final String name;
  final String address;
  final String phone;
  final String hours;
  bool isSelected;

  PickupPoint({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.hours,
    this.isSelected = false,
  });

  void toggleSelection() {
    isSelected = !isSelected;
  }

  PickupPoint copyWith({bool? isSelected}) {
    return PickupPoint(
      id: id,
      name: name,
      address: address,
      phone: phone,
      hours: hours,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}