import 'package:restorant/models/product.dart';

abstract class FavouriteEvent {}

class AddToFavourite extends FavouriteEvent {
  final Product product;

  AddToFavourite({required this.product});
}

class RemoveFromFavourite extends FavouriteEvent {
  final Product product;

  RemoveFromFavourite({required this.product});
}

class ClearFavourites extends FavouriteEvent {}
