import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/catalog_provider.dart';
import '../providers/favorites_provider.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(catalogProvider);
    final favorites = ref.watch(favoritesProvider);
    final favoritesNotifier = ref.read(favoritesProvider.notifier);

    final favoriteItems = items.where((item) => favorites.contains(item.id)).toList();

    if (favoriteItems.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('Нет избранных товаров'),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: favoriteItems.length,
      itemBuilder: (context, index) {
        final item = favoriteItems[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: item.isAvailable ? Colors.green : Colors.red,
            child: Text(item.name[0]),
          ),
          title: Text(item.name),
          subtitle: Text('${item.price} ₽/день'),
          trailing: IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () => favoritesNotifier.toggleFavorite(item.id),
          ),
        );
      },
    );
  }
}