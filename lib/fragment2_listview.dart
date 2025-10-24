import 'package:flutter/material.dart';
import 'equipment_model.dart';

class Fragment2 extends StatefulWidget {
  const Fragment2({super.key});
  @override
  State<Fragment2> createState() => _Fragment2State();
}

class _Fragment2State extends State<Fragment2> {
  List<Equipment> equipment = [
    Equipment(id: '1', name: 'Equipment A'),
    Equipment(id: '2', name: 'Equipment B'),
    Equipment(id: '3', name: 'Equipment C'),
  ];

  void _removeEquipment(Equipment item) => setState(() => equipment.remove(item));
  void _addEquipment() => setState(() => equipment.add(Equipment(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    name: 'Equipment ${String.fromCharCode(65 + equipment.length)}',
  )));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('ListView'),
      actions: [IconButton(onPressed: _addEquipment, icon: const Icon(Icons.add))],
    ),
    body: ListView(
      children: equipment.map((item) => ListTile(
        key: ValueKey(item.id),
        title: Text(item.name),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () => _removeEquipment(item),
        ),
      )).toList(),
    ),
  );
}