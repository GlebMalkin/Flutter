import 'package:flutter/material.dart';
import 'gear_container.dart';
import 'screens/gear_demo_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Аренда туристического снаряжения',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: GearDemoScreen(),
    );
  }
}