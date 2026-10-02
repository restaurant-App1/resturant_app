import 'package:restorant/models/product.dart';

abstract class FavouriteState {}

class FavouriteLoaded extends FavouriteState {
  final List<Product> favourites;

  FavouriteLoaded({required this.favourites});
}
