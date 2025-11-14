import 'package:flutter/material.dart';
import '../services/gear_image_service.dart';

class GearDemoScreen extends StatefulWidget {
  const GearDemoScreen({super.key});

  @override
  State<GearDemoScreen> createState() => _GearDemoScreenState();
}

class _GearDemoScreenState extends State<GearDemoScreen> {
  int _currentImageIndex = 0;
  final List<String> _gearTypes = [
    'Палатка туристическая',
    'Рюкзак походный',
    'Газовая горелка',
    'Фонарь налобный',
    'Коврик туристический'
  ];

  // Метод для смены изображения снаряжения
  void _changeGearImage() {
    setState(() {
      _currentImageIndex = (_currentImageIndex + 1) % GearImageService.gearImageUrls.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Демонстрация снаряжения'),
        backgroundColor: Colors.green[700],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Отображение текущего изображения снаряжения
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: Colors.green, width: 3),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: GearImageService.buildCachedGearImage(
                  GearImageService.getGearImageByIndex(_currentImageIndex),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Название текущего снаряжения
            Text(
              _gearTypes[_currentImageIndex],
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Изображение ${_currentImageIndex + 1} из ${GearImageService.gearImageUrls.length}',
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Кнопка для смены изображения
            ElevatedButton.icon(
              onPressed: _changeGearImage,
              icon: const Icon(Icons.change_circle),
              label: const Text('Сменить снаряжение'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}