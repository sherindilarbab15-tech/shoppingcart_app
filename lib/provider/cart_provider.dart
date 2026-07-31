// provider/cart_provider.dart
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  List<String> cart = [];

  void addItem(String item) {
    cart.add(item);
    notifyListeners();
  }

  void removeItem(String item) {
    cart.remove(item);
    notifyListeners();
  }
}
