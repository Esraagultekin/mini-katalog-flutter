import 'package:flutter/material.dart';
import '../models/product.dart';

// Sepeti uygulama genelinde yönetmek için ChangeNotifier kullanıyorum.
// Ek paket kullanmadan (Provider/Riverpod vb.) temel state mantığını gösteriyor.
class CartModel extends ChangeNotifier {
  final List<Product> _items = [];

  // Dışarıya doğrudan listeyi vermiyorum; kopya/unmodifiable dönüyorum.
  List<Product> get items => List.unmodifiable(_items);

  int get itemCount => _items.length;

  double get totalPrice {
    double total = 0;
    for (final p in _items) {
      total += p.price;
    }
    return total;
  }

  bool contains(Product product) {
    return _items.any((p) => p.id == product.id);
  }

  void add(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void remove(Product product) {
    _items.removeWhere((p) => p.id == product.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
