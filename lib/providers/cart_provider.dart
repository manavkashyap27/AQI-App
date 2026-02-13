import 'package:flutter/foundation.dart';
import '../models/plant.dart';

class CartItem {
  final Plant plant;
  int quantity;

  CartItem({
    required this.plant,
    this.quantity = 1,
  });

  double get total => plant.price * quantity;
}

class CartProvider with ChangeNotifier {
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => {..._items};

  int get itemCount => _items.length;

  double get totalAmount {
    double total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.total;
    });
    return total;
  }

  void addItem(Plant plant) {
    if (_items.containsKey(plant.name)) {
      _items.update(
        plant.name,
            (existingItem) =>
            CartItem(
              plant: existingItem.plant,
              quantity: existingItem.quantity + 1,
            ),
      );
    } else {
      _items.putIfAbsent(
        plant.name,
            () => CartItem(plant: plant),
      );
    }
    notifyListeners();
  }

  void removeItem(String plantName) {
    _items.remove(plantName);
    notifyListeners();
  }

  void updateQuantity(String plantName, int quantity) {
    if (_items.containsKey(plantName)) {
      if (quantity <= 0) {
        removeItem(plantName);
      } else {
        _items.update(
          plantName,
              (existingItem) =>
              CartItem(
                plant: existingItem.plant,
                quantity: quantity,
              ),
        );
        notifyListeners();
      }
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
} 