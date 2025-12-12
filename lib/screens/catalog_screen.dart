import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/catalog_provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/gear_card.dart';
import '../widgets/category_filter.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  _CatalogScreenState createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final catalogProvider = Provider.of<CatalogProvider>(context);
    final cartProvider = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Каталог снаряжения'),
        actions: [
          IconButton(
            icon: Badge(
              label: Text(cartProvider.itemCount.toString()),
              child: const Icon(Icons.shopping_cart),
            ),
            onPressed: () {
              Navigator.pushNamed(context, '/cart');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          CategoryFilter(
            categories: catalogProvider.categories,
            selectedCategory: catalogProvider.selectedCategory,
            onCategorySelected: catalogProvider.selectCategory,
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: catalogProvider.filteredGear.length,
              itemBuilder: (context, index) {
                final gear = catalogProvider.filteredGear[index];
                return GearCard(
                  gear: gear,
                  onRent: () {
                    cartProvider.addItem(gear);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${gear.name} добавлен в корзину'),
                      ),
                    );
                  },
                  onDetails: () {
                    Navigator.pushNamed(
                      context,
                      '/product',
                      arguments: gear,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          if (index == 1) {
            Navigator.pushNamed(context, '/cart');
          } else if (index == 2) {
            Navigator.pushNamed(context, '/profile');
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Каталог',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Корзина',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}