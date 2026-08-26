import 'package:flutter/material.dart';
import 'package:restorant/models/product.dart';

class FavouriteProvider with ChangeNotifier {
  final List<Product> _favourites = [];

  List<Product> get favourites => [..._favourites];

  int get favouriteCount => _favourites.length;

  void addFavourite(Product product) {
    if (!_favourites.any((favourite) => favourite.name == product.name)) {
      _favourites.add(product);
      notifyListeners();
    }
  }

  void removeFavourite(Product product) {
    final wasFavourite = isFavourite(product);
    _favourites.removeWhere((favourite) => favourite.name == product.name);
    if (wasFavourite) {
      notifyListeners();
    }
  }

  bool isFavourite(Product product) {
    return _favourites.any((favourite) => favourite.name == product.name);
  }

  void clearFavourites() {
    _favourites.clear();
    notifyListeners();
  }
}
