import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restorant/Bloc/product/product_data.dart';
import 'package:restorant/Bloc/product/product_event.dart';
import 'package:restorant/Bloc/product/product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc() : super(ProductLoaded(products: [])) {
    on<LoadProducts>(
      (event, emit) {
        emit(ProductLoaded(products: products));
      },
    );
  }
}
