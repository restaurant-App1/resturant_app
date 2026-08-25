// // TODO Implement this library.
// import 'package:flutter/material.dart';
// import 'package:restorant/models/product.dart'; // Use the consolidated Product model
// import 'package:restorant/screens/menu_screen.dart';

// class ProductCard extends StatelessWidget {
//   final Product product;

//   const ProductCard({
//     super.key,
//     required this.product,
//   });

//   void press(BuildContext ctx) {
//     Navigator.of(ctx).push(
//       MaterialPageRoute(
//         builder: (c) => MenuScreen(productId: (product.id)),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     var size = MediaQuery.of(context).size;
//     return foodButton(context, size);
//   }

//   InkWell foodButton(BuildContext context, Size size) {
//     return InkWell(
//       onTap: () => press(context),
//       child: Stack(
//         children: [
//           Container(
//             margin: EdgeInsets.only(top: 70),
//             decoration: BoxDecoration(
//               color: Color.fromARGB(255, 237, 237, 223),
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(40),
//                 topRight: Radius.circular(40),
//               ),
//             ),
//           ),
//           Container(
//             margin: EdgeInsets.symmetric(
//               horizontal: 20,
//               vertical: 10,
//             ),
//             height: 190.0,
//             child: Stack(
//               alignment: Alignment.bottomCenter,
//               children: [
//                 Container(
//                   height: 166.0,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(22),
//                     color: Colors.white,
//                     boxShadow: [
//                       BoxShadow(
//                           offset: Offset(0, 15),
//                           blurRadius: 25,
//                           color: Colors.black26),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Positioned(
//             child: Container(
//               padding: EdgeInsets.symmetric(horizontal: 10),
//               height: 160.0,
//               width: 200.0,
//               child: Image.asset(product.imageUrl),
//             ),
//           ),
//           Positioned(
//             top: 40.0,
//             right: 0.0,
//             bottom: 0.0,
//             child: SizedBox(
//               height: 130.0,
//               width: size.width - 200,
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(right: 50.0, bottom: 5),
//                     child: Text(
//                       product.name,
//                       style: TextStyle(
//                           fontSize: 30.0, fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(right: 50.0),
//                     child: Text(
//                       product.description,
//                       style: TextStyle(fontSize: 15.0),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//////////////////////////////////////////////////////////////////////////////////
import 'package:flutter/material.dart';
import 'package:restorant/models/product.dart';
import 'package:restorant/screens/menu_screen.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (c) => MenuScreen(productId: product.id),
          ),
        );
      },
      child: Stack(
        children: [
          // Background shape
          Container(
            margin: const EdgeInsets.only(top: 70),
            decoration: const BoxDecoration(
              color: Color(0xFFF9F9F9), // Matches the new theme background
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
          ),
          // White card with shadow
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            height: 190.0,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  height: 166.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    color: Color.fromARGB(255, 237, 237, 223),
                    boxShadow: [
                      BoxShadow(
                        offset: const Offset(0, 15),
                        blurRadius: 25,
                        color: Colors.black.withOpacity(0.1),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Product Image
          Positioned(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              height: 160.0,
              width: 200.0,
              child: Image.asset(product.imageUrl, fit: BoxFit.contain),
            ),
          ),
          // Product Text (Name and Description) - Price is removed!
          Positioned(
            top: 40.0,
            right: 0.0,
            bottom: 0.0,
            child: SizedBox(
              height: 130.0,
              width: size.width - 200,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 20.0, bottom: 5),
                    child: Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 24.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 20.0, bottom: 15),
                    child: Text(
                      product.description,
                      style: TextStyle(
                        fontSize: 14.0,
                        color: Colors.grey[600],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
