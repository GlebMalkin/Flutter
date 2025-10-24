import 'package:flutter/material.dart';
import 'equipment_model.dart';

class Fragment1 extends StatefulWidget {
  const Fragment1({super.key});
  @override
  State<Fragment1> createState() => _Fragment1State();
}

class _Fragment1State extends State<Fragment1> {
  List<Equipment> equipment = [
    Equipment(id: '1', name: 'Equipment 1'),
    Equipment(id: '2', name: 'Equipment 2'),
    Equipment(id: '3', name: 'Equipment 3'),
  ];

  void _removeEquipment(Equipment item) => setState(() => equipment.remove(item));
  void _addEquipment() => setState(() => equipment.add(Equipment(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    name: 'Equipment ${equipment.length + 1}',
  )));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('SingleChildScrollView + Column'),
      actions: [IconButton(onPressed: _addEquipment, icon: const Icon(Icons.add))],
    ),
    body: SingleChildScrollView(
      child: Column(
        children: equipment.map((item) => ListTile(
          key: ValueKey(item.id),
          title: Text(item.name),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _removeEquipment(item),
          ),
        )).toList(),
      ),
    ),
  );
}