import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/catalog_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/favorites_provider.dart';

class CatalogScreen extends ConsumerWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(catalogProvider);
    final favorites = ref.watch(favoritesProvider);

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isFavorite = favorites.contains(item.id);

        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: item.isAvailable ? Colors.green : Colors.red,
              child: Text(item.name[0]),
            ),
            title: Text(item.name),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${item.price} ₽/день'),
                Text('Категория: ${item.category}'),
                Text(
                  item.isAvailable ? 'В наличии' : 'Недоступно',
                  style: TextStyle(
                    color: item.isAvailable ? Colors.green : Colors.red,
                  ),
                ),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                  color: isFavorite ? Colors.red : Colors.grey,
                  onPressed: () => ref.read(favoritesProvider.notifier).toggleFavorite(item.id),
                ),
                IconButton(
                  icon: const Icon(Icons.shopping_cart),
                  onPressed: item.isAvailable
                      ? () {
                    ref.read(cartProvider.notifier).addItem(item);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${item.name} добавлен в корзину')),
                    );
                  }
                      : null,
                ),
              ],
            ),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(item.name),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Цена: ${item.price} ₽/день'),
                      const SizedBox(height: 8),
                      Text('Статус: ${item.isAvailable ? 'Доступен' : 'Недоступен'}'),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          ref.read(catalogProvider.notifier).toggleAvailability(item.id);
                          Navigator.pop(context);
                        },
                        child: Text(item.isAvailable ? 'Сделать недоступным' : 'Сделать доступным'),
                      ),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Закрыть'),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}