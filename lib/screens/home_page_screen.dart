// // ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

// import 'package:flutter/material.dart';
// import 'package:restorant/models/product.dart';
// import 'package:restorant/widgets/food_button.dart';
// import 'package:restorant/models/sitingns.dart';
// import 'package:restorant/widgets/textFeld_button.dart';
// import 'package:restorant/screens/search_screen.dart';
// import 'package:restorant/screens/menu_screen.dart';

// class HomePageScreen extends StatefulWidget {
//   const HomePageScreen({super.key});

//   @override
//   State<HomePageScreen> createState() => _HomePageScreenState();
// }

// class _HomePageScreenState extends State<HomePageScreen> {
//   void serchButton(BuildContext ctx) {
//     Navigator.of(ctx).push(
//       MaterialPageRoute(
//         builder: (c) => SearchScreen(),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         actions: [
//           IconButton(
//             icon: Icon(Icons.shopping_cart),
//             onPressed: () {
//               // Add your onPressed code here!
//             },
//           ),
//         ],
//       ),
//       drawer: sitingnsWidget(),
//       backgroundColor: Color.fromARGB(255, 237, 237, 223),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             SizedBox(
//               child: Divider(
//                 color: Colors.grey,
//               ),
//             ),
//             AspectRatio(
//               aspectRatio: 20 / 11,
//               child: Image.asset('images/resturant.jpg', fit: BoxFit.cover),
//             ),
//             SizedBox(
//               height: 5,
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets.only(left: 15.0, right: 15.0, bottom: 10),
//               child: GestureDetector(
//                 onTap: () {
//                   serchButton(context);
//                 },
//                 child: AbsorbPointer(
//                   child: textfeld_button(),
//                 ),
//               ),
//             ),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: products.length,
//               itemBuilder: (context, index) => GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) =>
//                           MenuScreen(productId: products[index].id),
//                     ),
//                   );
//                 },
//                 child: ProductCard(
//                   itemIndex: index,
//                   product: products[index],
//                   name: products[index].title,
//                   price: products[index].price,
//                   description: products[index].subtitle,
//                   imageUrl: products[index].image,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
/////////////////////////////////////////////////////////////////////////////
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
          }).toList(),
        ],
      ),
    );
  }
}
