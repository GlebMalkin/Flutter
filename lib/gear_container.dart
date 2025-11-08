import 'package:flutter/material.dart';
import 'models/gear.dart';
import 'screens/gear_list_screen.dart';
import 'screens/gear_form_screen.dart';
import 'screens/rental_list_screen.dart';
enum Screen { catalog, form, rentals }
class GearContainer extends StatefulWidget {
  const GearContainer({super.key});
  @override
  State<GearContainer> createState() => _GearContainerState();
}
class _GearContainerState extends State<GearContainer> {
  final List<Gear> _gears = [];
  Screen _currentScreen = Screen.catalog;
  void _showCatalog() {
    setState(() => _currentScreen = Screen.catalog);
  }
  void _showForm() {
    setState(() => _currentScreen = Screen.form);
  }
  void _showRentals() {
    setState(() => _currentScreen = Screen.rentals);
  }
  void _addGear(String title) {
    setState(() {
      final newGear = Gear(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
      );
      _gears.add(newGear);
      _showCatalog();
    });
  }
  void _rentGear(String id) {
    setState(() {
      final index = _gears.indexWhere((g) => g.id == id);
      if (index != -1) {
        final gear = _gears[index];
        _gears[index] = gear.copyWith(isRented: true);
      }
    });
  }
  void _returnGear(String id) {
    setState(() {
      final index = _gears.indexWhere((g) => g.id == id);
      if (index != -1) {
        final gear = _gears[index];
        _gears[index] = gear.copyWith(isRented: false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${gear.title} возвращено'),
            action: SnackBarAction(
              label: 'OK',
              onPressed: () {},
            ),
          ),
        );
      }
    });
  }
  void _deleteGear(String id) {
    setState(() {
      _gears.removeWhere((g) => g.id == id);
    });
  }
  @override
  Widget build(BuildContext context) {
    final rentedGears = _gears.where((g) => g.isRented).toList();
    Widget currentScreen;
    switch (_currentScreen) {
      case Screen.catalog:
        currentScreen = GearListScreen(
          gears: _gears,
          onAdd: _showForm,
          onRent: _rentGear,
          onDelete: _deleteGear,
        );
        break;
      case Screen.form:
        currentScreen = GearFormScreen(
          onSave: _addGear,
          onCancel: _showCatalog,
        );
        break;
      case Screen.rentals:
        currentScreen = RentalListScreen(
          rentedGears: rentedGears,
          onReturn: _returnGear,
        );
        break;
    }
    return Scaffold(
      body: currentScreen,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentScreen.index,
        onTap: (index) {
          setState(() {
            _currentScreen = Screen.values[index];
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2),
            label: 'Каталог',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: 'Добавить',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Аренды',
          ),
        ],
      ),
    );
  }
}