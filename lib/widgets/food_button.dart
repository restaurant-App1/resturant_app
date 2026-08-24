// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:restorant/models/product.dart';
import 'package:restorant/screens/menu_screen.dart';

class ProductCard extends StatelessWidget {
  final int itemIndex;
  final Product product;
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  const ProductCard({
    super.key,
    required this.itemIndex,
    required this.product,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  void press(BuildContext ctx) {
    Navigator.of(ctx).push(
      MaterialPageRoute(
        builder: (c) => MenuScreen(productId: product.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return foodButton(context, size);
  }

  InkWell foodButton(BuildContext context, Size size) {
    return InkWell(
      onTap: () => press(
          context), //هون حطينا الكود لحتى يصير قادر على انو نضغط وياخدنا ع شاشة تانية باستخدام فانكشن تاني
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(top: 70),
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 237, 237, 223),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
            height: 190.0,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  height: 166.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          offset: Offset(0, 15),
                          blurRadius: 25,
                          color: Colors.black26),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              height: 160.0,
              width: 200.0,
              child: Image.asset(imageUrl),
            ),
          ),
          Positioned(
            top: 40.0,
            right: 0.0,
            bottom: 0.0,
            child: SizedBox(
              height: 130.0,
              width: size.width - 200,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 50.0, bottom: 5),
                    child: Text(
                      name,
                      style: TextStyle(
                          fontSize: 30.0, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 50.0),
                    child: Text(
                      description,
                      style: TextStyle(fontSize: 15.0),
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
// import 'package:flutter/material.dart';
// import 'package:restorant/models/product.dart';
// import 'package:restorant/screens/menu_screen.dart';

// class ProductCard extends StatelessWidget {
//   final Product product;

//   const ProductCard({
//     super.key,
//     required this.product, required String description, required String image, required double price,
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
