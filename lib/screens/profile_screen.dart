import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/user_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);
    final userNotifier = ref.read(userProvider.notifier);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 40,
                  child: Icon(Icons.person, size: 40),
                ),
                const SizedBox(height: 16),
                Text(
                  user.name,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(user.email),
                const SizedBox(height: 16),
                Chip(
                  label: Text('Уровень: ${userNotifier.loyaltyLevel}'),
                  backgroundColor: Colors.blue[100],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Лояльные баллы',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Текущие баллы:'),
                    Text(
                      '${user.loyaltyPoints}',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Демонстрация изменения состояния:',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ElevatedButton(
                      onPressed: () => userNotifier.addLoyaltyPoints(10),
                      child: const Text('+10 баллов'),
                    ),
                    ElevatedButton(
                      onPressed: () => userNotifier.addLoyaltyPoints(50),
                      child: const Text('+50 баллов'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Изменить имя'),
                            content: TextField(
                              controller: TextEditingController(text: user.name),
                              onSubmitted: (newName) {
                                userNotifier.updateName(newName);
                                Navigator.pop(context);
                              },
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Отмена'),
                              ),
                              TextButton(
                                onPressed: () {
                                  userNotifier.updateName('Новое Имя');
                                  Navigator.pop(context);
                                },
                                child: const Text('Обновить'),
                              ),
                            ],
                          ),
                        );
                      },
                      child: const Text('Изменить имя'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'История аренды',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const Icon(Icons.home_work), // Исправлено с Icons.tent
                  title: const Text('Палатка 4-местная'),
                  subtitle: const Text('15-20 мая 2024'),
                  trailing: Chip(label: Text('+${10} баллов')),
                ),
                ListTile(
                  leading: const Icon(Icons.nights_stay), // Исправлено с Icons.night_shelter
                  title: const Text('Спальник -5°C'),
                  subtitle: const Text('10-12 июня 2024'),
                  trailing: Chip(label: Text('+${5} баллов')),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}