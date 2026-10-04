import 'package:restorant/models/cartItem.dart';

import 'cart_event.dart';
import 'cart_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(BasketState(items: {})) {
    on<AddItem>((event, emit) {
      final cartItem = CartItem(
        id: event.product.id,
        name: event.product.name,
        price: event.product.price,
      );
      final itemsnewState = {
        ...(state as BasketState).items,
      };

      if (itemsnewState.containsKey(event.product.id)) {
        final existingItem = itemsnewState[event.product.id]!;
        final updatedItem = CartItem(
          id: existingItem.id,
          name: existingItem.name,
          price: existingItem.price,
          quantity: existingItem.quantity + 1,
          details: existingItem.details,
        );
        itemsnewState[event.product.id] = updatedItem;
      } else {
        itemsnewState[event.product.id] = cartItem;
      }

      final newStateMap = BasketState(items: itemsnewState);
      emit(newStateMap);
    });
    ///////////////////////////////////////////////////

    on<IncreaseItem>((event, emit) {
      final itemsnewState = {
        ...(state as BasketState).items,
      };

      final existingItem = itemsnewState[event.productId]!;

      final updatedItem = CartItem(
        id: existingItem.id,
        name: existingItem.name,
        price: existingItem.price,
        quantity: existingItem.quantity + 1,
        details: existingItem.details,
      );
      itemsnewState[event.productId] = updatedItem;

      final newStateMap = BasketState(items: itemsnewState);
      emit(newStateMap);
    });

    ///////////////////////////////////////////////////
    ///
    on<DecreaseItem>((event, emit) {
      final itemsnewState = {
        ...(state as BasketState).items,
      };
      final existingItem = itemsnewState[event.productId]!;

      if (existingItem.quantity > 1) {
        existingItem.quantity--;
      } else {
        itemsnewState.remove(event.productId);
      }

      final newStateMap = BasketState(items: itemsnewState);
      emit(newStateMap);
    });

    ////////////////////////////////////////////////
    on<UpdateItemDetails>((event, emit) {
      final itemsnewState = {
        ...(state as BasketState).items,
      };
      final existingItem = itemsnewState[event.productId]!;

      final updatedItem = CartItem(
        id: existingItem.id,
        name: existingItem.name,
        price: existingItem.price,
        quantity: existingItem.quantity,
        details: event.newDetails,
      );
      itemsnewState[event.productId] = updatedItem;

      final newStateMap = BasketState(items: itemsnewState);
      emit(newStateMap);
    });
    ///////////////////////////////////
    on<RemoveItem>((event, emit) {
      final itemsnewState = {
        ...(state as BasketState).items,
      };
      itemsnewState.remove(event.productId);

      final newStateMap = BasketState(items: itemsnewState);
      emit(newStateMap);
    });
    //////////////////////////////////////
    on<ClearCart>((event, emit) {
      final itemsnewState = {
        ...(state as BasketState).items,
      };
      itemsnewState.clear();
      final newStateMap = BasketState(items: itemsnewState);
      emit(newStateMap);
    });
  }
}
