import 'package:flutter/material.dart';
import 'equipment_model.dart';

class Fragment3 extends StatefulWidget {
  const Fragment3({super.key});
  @override
  State<Fragment3> createState() => _Fragment3State();
}

class _Fragment3State extends State<Fragment3> {
  List<Equipment> equipment = [
    Equipment(id: '1', name: 'Equipment 1'),
    Equipment(id: '2', name: 'Equipment 2'),
    Equipment(id: '3', name: 'Equipment 3'),
  ];

  void _removeEquipment(int index) => setState(() => equipment.removeAt(index));
  void _addEquipment() => setState(() => equipment.add(Equipment(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    name: 'Equipment ${equipment.length + 1}',
  )));

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('ListView.separated'),
      actions: [IconButton(onPressed: _addEquipment, icon: const Icon(Icons.add))],
    ),
    body: ListView.separated(
      itemCount: equipment.length,
      itemBuilder: (context, index) => ListTile(
        key: ValueKey(equipment[index].id),
        title: Text(equipment[index].name),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () => _removeEquipment(index),
        ),
      ),
      separatorBuilder: (context, index) => const Divider(),
    ),
  );
}