import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restorant/Bloc/favourite/favourite_event.dart';
import 'package:restorant/Bloc/favourite/favourite_state.dart';

class FavouriteBloc extends Bloc<FavouriteEvent, FavouriteState> {
  FavouriteBloc() : super(FavouriteLoaded(favourites: [])) {
    on<AddToFavourite>((event, emit) {
      final currentFavourites = {
        ...(state as FavouriteLoaded).favourites,
      };

      if (!currentFavourites
          .any((favourite) => favourite.name == event.product.name)) {
        final updatedFavourites = [...currentFavourites, event.product];
        emit(FavouriteLoaded(favourites: updatedFavourites));
      }
    });

    on<RemoveFromFavourite>((event, emit) {
      final currentFavourites = {
        ...(state as FavouriteLoaded).favourites,
      };
      final wasFavourite = currentFavourites.any(
        (favourite) => favourite.name == event.product.name,
      );
      if (wasFavourite) {
        final updatedFavourites = currentFavourites
            .where(
              (favourite) => favourite.name != event.product.name,
            )
            .toList();
        emit(FavouriteLoaded(favourites: updatedFavourites));
      }
    });
    on<ClearFavourites>((event, emit) {
      emit(FavouriteLoaded(favourites: []));
    });
  }
}
