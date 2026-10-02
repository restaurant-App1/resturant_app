import 'package:restorant/models/cartItem.dart';

abstract class CartState {}

class BasketState extends CartState {
  final Map<int, CartItem> items;

  BasketState({required this.items});
  int get itemCount => items.length;
  double get totalAmount {
    double total = 0.0;
    items.forEach((key, cartItem) {
      total += cartItem.price * cartItem.quantity;
    });
    return total;
  }
}
