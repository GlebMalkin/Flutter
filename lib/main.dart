import 'package:flutter/material.dart';
import 'ui/widgets/user_state_provider.dart';
import 'ui/screens/home_screen.dart';

void main() {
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