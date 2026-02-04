import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, int> _items = {};
  final List<Product> _products = [];

  Map<String, int> get items => _items;
  List<Product> get products => _products;
  
  int get totalItems {
    int count = 0;
    for (final qty in _items.values) {
      count += qty;
    }
    return count;
  }

  void addToCart(Product product, int quantity) {
    if (_items.containsKey(product.id)) {
      _items[product.id] = _items[product.id]! + quantity;
    } else {
      _items[product.id] = quantity;
      _products.add(product);
    }
    notifyListeners();
  }

  void increment(String productId) {
    _items[productId] = _items[productId]! + 1;
    notifyListeners();
  }

  void decrement(String productId) {
    if (_items[productId]! > 1) {
      _items[productId] = _items[productId]! - 1;
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _items.remove(productId);
    _products.removeWhere((p) => p.id == productId);
    notifyListeners();
  }

  double get totalAmount {
    double total = 0;
    for (final product in _products) {
      final qty = _items[product.id]!;
      total += product.price * qty;
    }
    return total;
  }

  void clearCart() {
    _items.clear();
    _products.clear();
    notifyListeners();
  }
}
