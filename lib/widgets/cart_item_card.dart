import 'package:flutter/material.dart';
import '../models/gear.dart';

class CartItemCard extends StatelessWidget {
  final Gear gear;
  final VoidCallback onRemove;

  const CartItemCard({
    super.key,
    required this.gear,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.green[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getCategoryIcon(gear.category),
                size: 40,
                color: const Color(0xFF2E7D32),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    gear.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${gear.price} ₽/сутки',
                    style: const TextStyle(
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onRemove,
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'tents':
        return Icons.home_work;
      case 'backpacks':
        return Icons.backpack;
      case 'sleeping':
        return Icons.bed;
      case 'cooking':
        return Icons.restaurant;
      default:
        return Icons.help;
    }
  }
}