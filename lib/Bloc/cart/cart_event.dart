import 'package:restorant/models/product.dart';

abstract class CartEvent {}

class AddItem extends CartEvent {
  final Product product;

  AddItem({required this.product});
}

class IncreaseItem extends CartEvent {
  final int productId;
  IncreaseItem({required this.productId});
}

class DecreaseItem extends CartEvent {
  final int productId;
  DecreaseItem({required this.productId});
}

class UpdateItemDetails extends CartEvent {
  final int productId;
  final String newDetails;
  UpdateItemDetails({required this.newDetails, required this.productId});
}

class RemoveItem extends CartEvent {
  final int productId;
  RemoveItem({required this.productId});
}

class ClearCart extends CartEvent {}
