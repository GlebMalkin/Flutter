import 'package:flutter/material.dart';
import 'screens/auth_screen.dart';
import 'screens/register_screen.dart';
import 'screens/catalog_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/orders_screen.dart';
import 'screens/settings_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const AuthScreen(),
  '/register': (context) => const RegisterScreen(),
  '/catalog': (context) => const CatalogScreen(),
  '/product': (context) => const ProductDetailScreen(),
  '/cart': (context) => const CartScreen(),
  '/profile': (context) => const ProfileScreen(),
  '/orders': (context) => const OrdersScreen(),
  '/settings': (context) => const SettingsScreen(),
};