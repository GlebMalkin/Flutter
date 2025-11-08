import 'package:flutter/material.dart';
import '../models/gear.dart';

class GearItem extends StatelessWidget {
  final Gear gear;
  final ValueChanged<String> onReturn;

  const GearItem({
    super.key,
    required this.gear,
    required this.onReturn,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.assignment, color: Colors.orange),
        title: Text(gear.title),
        subtitle: gear.description != null ? Text(gear.description!) : null,
        trailing: IconButton(
          icon: const Icon(Icons.keyboard_return, color: Colors.green),
          onPressed: () => onReturn(gear.id),
          tooltip: 'Вернуть снаряжение',
        ),
      ),
    );
  }
}