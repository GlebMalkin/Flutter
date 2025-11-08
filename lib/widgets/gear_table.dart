import 'package:flutter/material.dart';
import '../models/gear.dart';
import 'gear_card.dart';

class GearTable extends StatelessWidget {
  final List<Gear> gears;
  final ValueChanged<String> onRent;
  final ValueChanged<String> onDelete;
  final ValueChanged<Gear>? onGearTap;
  const GearTable({
    super.key,
    required this.gears,
    required this.onRent,
    required this.onDelete,
    this.onGearTap,
  });
  @override
  Widget build(BuildContext context) {
    if (gears.isEmpty) {
      return const Center(
        child: Text(
          'Список снаряжения пуст',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }
    return ListView.separated(
      itemCount: gears.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final gear = gears[index];
        return GearCard(
          key: ValueKey(gear.id),
          gear: gear,
          onRent: onRent,
          onDelete: onDelete,
        );
      },
    );
  }
}