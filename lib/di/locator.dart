import '../services/gear_service.dart';

class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();
  factory ServiceLocator() => _instance;
  ServiceLocator._internal();

  final GearService gearService = GearService();
}

final serviceLocator = ServiceLocator();