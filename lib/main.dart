import 'package:flutter/material.dart';
import 'di/locator.dart';
import 'ui/widgets/user_state_provider.dart';
import 'ui/screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocator(); // Инициализируем GetIt ДО запуска приложения
  runApp(const AppWrapper());
}

class AppWrapper extends StatelessWidget {
  const AppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return UserStateProvider(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Аренда туристического снаряжения',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}