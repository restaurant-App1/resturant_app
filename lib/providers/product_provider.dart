import 'package:flutter/material.dart';
import 'package:restorant/models/product.dart';

class ProductProvider with ChangeNotifier {
  final List<Product> _products = [
    Product(
      id: 1, // Changed to int
      name: 'Delicious Pizza',
      description: 'Tap here and I will ride you to another circular world',
      price: 9.99,
      imageUrl: 'images/pizzaB.png',
      type: 'pizza', // Added type
    ),
    Product(
      id: 2,
      name: 'Juicy Hamburger',
      description:
          'There are so many layers of meat right there, check it out!',
      price: 7.99,
      imageUrl: 'images/hamburgerr.png',
      type: 'hamburger', // Added type
    ),
    Product(
      id: 3,
      name: 'Fresh Drinks',
      description: 'Come with me to bring you to the deepest ocean of drinks',
      price: 2.99,
      imageUrl: 'images/pepsi.png',
      type: 'drinks', // Added type
    ),
  ];

  List<Product> get products => [..._products];

  void addProduct(Product product) {
    _products.add(product);
    notifyListeners();
  }

  void removeProduct(String productName) {
    // Changed to int
    _products.removeWhere((product) => product.name == productName);
    notifyListeners();
  }

  Product findById(String productName) {
    // Changed to int
    return _products.firstWhere((product) => product.name == productName);
  }
}
