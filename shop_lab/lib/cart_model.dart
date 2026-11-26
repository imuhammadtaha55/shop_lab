import 'package:flutter/material.dart';

class Product {
  final String name;
  final double price;
  final IconData icon;
  const Product(this.name, this.price, this.icon);
}

class CartModel extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => List.unmodifiable(_items);

  int get count => _items.length;

  double get subtotal => _items.fold(0.0, (s, p) => s + p.price);

  // Discount rules live here, not in the widgets.
  double get discountRate {
    final sum = subtotal;
    if (sum >= 200) return 0.2; // 20% off
    if (sum > 100) return 0.1; // 10% off
    return 0;
  }

  double get discount => subtotal * discountRate;

  double get total => subtotal - discount;

  void add(Product p) {
    _items.add(p);
    notifyListeners();
  }

  void remove(Product p) {
    _items.remove(p);
    notifyListeners();
  }
}