library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restorant/Bloc/cart/cart_bloc.dart';
import 'package:restorant/Bloc/cart/cart_state.dart';
import 'package:restorant/Bloc/product/product_bloc.dart';
import 'package:restorant/Bloc/product/product_event.dart';
import 'package:restorant/models/sitingns.dart';
import 'package:restorant/screens/CartScreen.dart';
import 'package:restorant/widgets/textFeld_button.dart';
import 'package:restorant/screens/search_screen.dart';
import 'package:restorant/screens/menu_screen.dart';
import 'package:restorant/widgets/product_card.dart';
import 'package:restorant/Bloc/product/product_state.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  @override
  void initState() {
    super.initState();

    context.read<ProductBloc>().add(LoadProducts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food_O_Kool'),
        actions: [
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const CartScreen()),
                      );
                    },
                  ),
                  if ((state as BasketState).itemCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          '${(state as BasketState).itemCount}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      drawer: const sitingnsWidget(), // This now has the Logout button!
      backgroundColor: const Color(0xFFF9F9F9),

      body: BlocBuilder<ProductBloc, ProductState>(builder: (context, state) {
        final products = (state as ProductLoaded).products;

        return ListView(
          children: [
            AspectRatio(
              aspectRatio: 20 / 11,
              child: Image.asset('images/resturant.jpg', fit: BoxFit.cover),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 15.0, vertical: 20),
              child: textfeld_button(
                onChangeds: (value) {},
                readOnly: true,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (c) => const SearchScreen()),
                  );
                },
              ),
            ),
            ...products.map((product) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MenuScreen(
                        producttype: product.type,
                      ), /////////////////////
                    ),
                  );
                },
                child: ProductCard(
                  product: product,
                  type: product.type,
                ),
              );
            }),
          ],
        );
      }),
    );
  }
}
