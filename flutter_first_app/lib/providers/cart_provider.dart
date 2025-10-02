import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartItem {
  final String name;
  final int price;
  final String size;
  int quantity;

  CartItem({
    required this.name,
    required this.price,
    this.size = 'M',
    this.quantity = 1,
  });

  // Для сохранения в JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'price': price,
      'size': size,
      'quantity': quantity,
    };
  }

  // Для восстановления из JSON
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      name: json['name'],
      price: json['price'],
      size: json['size'],
      quantity: json['quantity'],
    );
  }
}

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];
  static const String _prefsKey = 'cart_items';

  List<CartItem> get items => [..._items];
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  int get totalAmount => _items.fold(0, (sum, item) => sum + item.price * item.quantity);

  // Загрузка корзины при запуске
  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefsKey);
    if (saved != null) {
      final List<dynamic> jsonList = json.decode(saved);
      _items.clear();
      _items.addAll(jsonList.map((item) => CartItem.fromJson(item)).toList());
      notifyListeners();
    }
  }

  // Сохранение корзины
  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = _items.map((item) => item.toJson()).toList();
    await prefs.setString(_prefsKey, json.encode(jsonList));
  }

  void addItem(String name, int price, [String size = 'M']) {
    final existingIndex =
        _items.indexWhere((item) => item.name == name && item.size == size);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(name: name, price: price, size: size));
    }
    notifyListeners();
    _saveCart(); // ← сохраняем сразу
  }

  void removeItem(String name, String size) {
    final index = _items.indexWhere((item) => item.name == name && item.size == size);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
      _saveCart();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
    _saveCart();
  }
}