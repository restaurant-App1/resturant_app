import 'package:restorant/models/product.dart';

abstract class ProductState {}

class ProductLoaded extends ProductState {
  final List<Product> products;

  ProductLoaded({required this.products});
}
