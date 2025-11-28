import '../data/models/gear_item.dart';

class GearService {
  final List<GearItem> _gearList = [
    const GearItem(
      id: '1',
      name: 'Палатка 2-х местная',
      description: 'Легкая и прочная палатка для походов',
      pricePerDay: 500.0,
    ),
    const GearItem(
      id: '2',
      name: 'Рюкзак 70л',
      description: 'Вместительный рюкзак для многодневных походов',
      pricePerDay: 300.0,
    ),
    const GearItem(
      id: '3',
      name: 'Спальник -10°C',
      description: 'Теплый спальник для низких температур',
      pricePerDay: 200.0,
    ),
  ];

  List<GearItem> getAvailableGear() {
    return _gearList;
  }
}