import 'package:flutter/material.dart';
import 'fragment1_column.dart';
import 'fragment2_listview.dart';
import 'fragment3_separated.dart';
import 'fragment4_builder.dart';
import 'fragment5_custom.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    home: const MainScreen(),
  );
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<Widget> _fragments = [
    const Fragment1(), const Fragment2(), const Fragment3(),
    const Fragment4(), const Fragment5(),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: _fragments[_currentIndex],
    bottomNavigationBar: BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) => setState(() => _currentIndex = index),
      selectedItemColor: Colors.blueAccent,
      unselectedItemColor: Colors.black,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.view_column), label: 'Column'),
        BottomNavigationBarItem(icon: Icon(Icons.list), label: 'ListView'),
        BottomNavigationBarItem(icon: Icon(Icons.grid_on), label: 'Separated'),
        BottomNavigationBarItem(icon: Icon(Icons.build), label: 'Builder'),
        BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Custom'),
      ],
    ),
  );
}