import 'package:flutter/material.dart';
import 'package:restorant/models/product.dart';

class CartItem {
  final int productId;
  final String name;
  final double price;
  int quantity;
  String details;

  CartItem({
    required this.productId,
    required this.name,
    required this.price,
    this.quantity = 1,
    this.details = '',
  });
}

class CartProvider with ChangeNotifier {
  final Map<int, CartItem> _items = {};

  Map<int, CartItem> get items => {..._items};

  int get itemCount => _items.length;

  double get totalAmount {
    double total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.price * cartItem.quantity;
    });
    return total;
  }

  void addItem(Product product) {
    // FIXED: Changed product.productId to product.id
    if (_items.containsKey(product.id)) {
      _items.update(
        product.id,
        (existingItem) => CartItem(
          productId: existingItem.productId,
          name: existingItem.name,
          price: existingItem.price,
          quantity: existingItem.quantity + 1,
          details: existingItem.details,
        ),
      );
    } else {
      _items.putIfAbsent(
        product.id,
        () => CartItem(
          productId: product.id,
          name: product.name,
          price: product.price,
          quantity: 1,
          details: '',
        ),
      );
    }
    notifyListeners();
  }

  void increaseItem(int productId) {
    if (!_items.containsKey(productId)) return;
    _items.update(
      productId,
      (existingItem) => CartItem(
        productId: existingItem.productId,
        name: existingItem.name,
        price: existingItem.price,
        quantity: existingItem.quantity + 1,
        details: existingItem.details,
      ),
    );
    notifyListeners();
  }

  void decreaseItem(int productId) {
    if (!_items.containsKey(productId)) return;
    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existingItem) => CartItem(
          productId: existingItem.productId,
          name: existingItem.name,
          price: existingItem.price,
          quantity: existingItem.quantity - 1,
          details: existingItem.details,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void updateItemDetails(int productId, String newDetails) {
    if (!_items.containsKey(productId)) return;
    _items.update(
      productId,
      (existingItem) => CartItem(
        productId: existingItem.productId,
        name: existingItem.name,
        price: existingItem.price,
        quantity: existingItem.quantity,
        details: newDetails,
      ),
    );
    notifyListeners();
  }

  void removeItem(int productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
