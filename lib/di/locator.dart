import 'package:get_it/get_it.dart';
import '../services/gear_service.dart';

final getIt = GetIt.instance;

void setupLocator() {
  getIt.registerLazySingleton<GearService>(() => GearService());
  }