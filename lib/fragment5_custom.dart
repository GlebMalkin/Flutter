import 'package:flutter/material.dart';
import 'equipment_model.dart';

class Fragment5 extends StatefulWidget {
  const Fragment5({super.key});
  @override
  State<Fragment5> createState() => _Fragment5State();
}

class _Fragment5State extends State<Fragment5> {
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
      title: const Text('ListView.custom'),
      actions: [IconButton(onPressed: _addEquipment, icon: const Icon(Icons.add))],
    ),
    body: ListView.custom(
      childrenDelegate: SliverChildBuilderDelegate(
            (context, index) => ListTile(
          key: ValueKey(equipment[index].id),
          title: Text(equipment[index].name),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _removeEquipment(index),
          ),
        ),
        childCount: equipment.length,
      ),
    ),
  );
}