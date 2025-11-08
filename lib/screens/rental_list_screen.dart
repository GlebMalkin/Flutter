import 'package:flutter/material.dart';
import '../models/gear.dart';
import '../widgets/gear_item.dart';

class RentalListScreen extends StatelessWidget {
  final List<Gear> rentedGears;
  final ValueChanged<String> onReturn;
  const RentalListScreen({
    super.key,
    required this.rentedGears,
    required this.onReturn,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои аренды'),
      ),
      body: rentedGears.isEmpty
          ? const Center(
        child: Text(
          'Нет активных аренд',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      )
          : ListView.builder(
        itemCount: rentedGears.length,
        itemBuilder: (context, index) {
          final gear = rentedGears[index];
          return GearItem(
            gear: gear,
            onReturn: onReturn,
          );
        },
      ),
    );
  }
}