import 'package:restorant/models/product.dart';

final List<Product> products = [
  Product(
    id: 1,
    name: 'Delicious Pizza',
    description: 'Tap here and I will ride you to another circular world',
    price: 9.99,
    imageUrl: 'images/pizzaB.png',
    type: 'pizza',
  ),
  Product(
    id: 2,
    name: 'Juicy Hamburger',
    description: 'There are so many layers of meat right there, check it out!',
    price: 7.99,
    imageUrl: 'images/hamburgerr.png',
    type: 'hamburger',
  ),
  Product(
    id: 3,
    name: 'Fresh Drinks',
    description: 'Come with me to bring you to the deepest ocean of drinks',
    price: 2.99,
    imageUrl: 'images/pepsi.png',
    type: 'drinks',
  ),
];
