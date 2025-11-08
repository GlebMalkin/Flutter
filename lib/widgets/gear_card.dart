import 'package:flutter/material.dart';
import '../models/gear.dart';
class GearCard extends StatelessWidget {
  final Gear gear;
  final ValueChanged<String> onRent;
  final ValueChanged<String> onDelete;
  const GearCard({
    super.key,
    required this.gear,
    required this.onRent,
    required this.onDelete,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  gear.isRented ? Icons.assignment : Icons.inventory_2,
                  color: gear.isRented ? Colors.orange : Colors.green,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    gear.title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      decoration: gear.isRented ? TextDecoration.lineThrough : null,
                      color: gear.isRented ? Colors.grey : null,
                    ),
                  ),
                ),
              ],
            ),
            if (gear.description != null) ...[
              const SizedBox(height: 8),
              Text(
                gear.description!,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                if (!gear.isRented) ...[
                  ElevatedButton(
                    onPressed: () => onRent(gear.id),
                    child: const Text('Арендовать'),
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  gear.isRented ? 'Арендовано' : 'Доступно',
                  style: TextStyle(
                    color: gear.isRented ? Colors.orange : Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => onDelete(gear.id),
                  tooltip: 'Удалить',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}