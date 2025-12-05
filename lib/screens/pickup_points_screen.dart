import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/pickup_points_provider.dart';

class PickupPointsScreen extends ConsumerWidget {
  const PickupPointsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final points = ref.watch(pickupPointsProvider);
    final pointsNotifier = ref.read(pickupPointsProvider.notifier);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Выберите пункт выдачи снаряжения',
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
        ),

        Expanded(
          child: ListView.builder(
            itemCount: points.length,
            itemBuilder: (context, index) {
              final point = points[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: point.isSelected ? Colors.blue[50] : null,
                child: ListTile(
                  leading: Icon(
                    Icons.location_on,
                    color: point.isSelected ? Colors.blue : Colors.grey,
                  ),
                  title: Text(
                    point.name,
                    style: TextStyle(
                      fontWeight: point.isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(point.address),
                      const SizedBox(height: 4),
                      Text('Телефон: ${point.phone}'),
                      Text('Часы работы: ${point.hours}'),
                    ],
                  ),
                  trailing: Checkbox(
                    value: point.isSelected,
                    onChanged: (value) {
                      if (value == true) {
                        pointsNotifier.selectOnlyOne(point.id);
                      }
                    },
                  ),
                  onTap: () {
                    pointsNotifier.selectOnlyOne(point.id);
                  },
                ),
              );
            },
          ),
        ),

        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.grey[100],
          child: Column(
            children: [
              const Text(
                'Демонстрация выбора пункта выдачи:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Нажмите на пункт или чекбокс для выбора. Можно выбрать только один пункт.',
                style: TextStyle(color: Colors.grey, fontSize: 12),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  final selectedPoint = points.firstWhere((p) => p.isSelected);
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Пункт выдачи выбран'),
                      content: Text(
                        'Вы выбрали: ${selectedPoint.name}\n\n'
                            'Адрес: ${selectedPoint.address}\n'
                            'Телефон: ${selectedPoint.phone}\n'
                            'Часы работы: ${selectedPoint.hours}',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text('Подтвердить выбор'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}