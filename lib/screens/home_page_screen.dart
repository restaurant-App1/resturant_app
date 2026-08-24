library;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restorant/providers/product_provider.dart';
import 'package:restorant/providers/cart_provider.dart';
import 'package:restorant/models/sitingns.dart';
import 'package:restorant/screens/CartScreen.dart';
import 'package:restorant/widgets/textFeld_button.dart';
import 'package:restorant/screens/search_screen.dart';
import 'package:restorant/screens/menu_screen.dart';
// import 'package:restorant/screens/cart_screen.dart';
import 'package:restorant/widgets/product_card.dart'; // Make sure this matches your file name!

class HomePageScreen extends StatelessWidget {
  const HomePageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = Provider.of<ProductProvider>(context).products;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Food_O_Kool'),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) {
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
                  if (cart.itemCount > 0)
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
                          '${cart.itemCount}',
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
      body: ListView(
        children: [
          AspectRatio(
            aspectRatio: 20 / 11,
            child: Image.asset('images/resturant.jpg', fit: BoxFit.cover),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (c) => const SearchScreen()),
                );
              },
              child: textfeld_button(),
            ),
          ),
          ...products.map((product) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MenuScreen(productId: product.id),
                  ),
                );
              },
              child: ProductCard(
                product: product,
              ),
            );
          }),
        ],
      ),
    );
  }
}
