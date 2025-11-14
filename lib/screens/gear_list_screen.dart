import 'package:flutter/material.dart';
import '../models/gear.dart';
import '../widgets/gear_table.dart';
import 'gear_demo_screen.dart';

class GearListScreen extends StatelessWidget {
  final List<Gear> gears;
  final VoidCallback onAdd;
  final ValueChanged<String> onRent;
  final ValueChanged<String> onDelete;

  const GearListScreen({
    super.key,
    required this.gears,
    required this.onAdd,
    required this.onRent,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Каталог снаряжения'),
      ),
      body: GearTable(
        gears: gears,
        onRent: onRent,
        onDelete: onDelete,
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => GearDemoScreen()),
              );
            },
            child: const Icon(Icons.image),
            heroTag: "demo_btn",
          ),
          SizedBox(height: 10), // ← Исправлено: SizedBox с заглавной S
          FloatingActionButton(
            onPressed: onAdd,
            child: const Icon(Icons.add),
            heroTag: "add_btn",
          ),
        ],
      ), // ← Закрывающая скобка для Column
    ); // ← Закрывающая скобка для Scaffold
  }
}