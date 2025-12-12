import 'package:flutter/material.dart';
import '../widgets/order_card.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои заказы'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          OrderCard(
            orderNumber: 'ORD-001',
            date: '15.03.2025',
            total: 1500,
            status: 'Доставлен',
            items: ['Палатка 4-местная', 'Рюкзак 70л'],
          ),
          SizedBox(height: 16),
          OrderCard(
            orderNumber: 'ORD-002',
            date: '10.03.2025',
            total: 800,
            status: 'В пути',
            items: ['Спальник -5°C'],
          ),
          SizedBox(height: 16),
          OrderCard(
            orderNumber: 'ORD-003',
            date: '05.03.2025',
            total: 2200,
            status: 'Обработка',
            items: ['Палатка 2-местная', 'Горелка', 'Котелок'],
          ),
        ],
      ),
    );
  }
}