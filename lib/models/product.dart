// class Product {
//   final int id;
//   final String title, subtitle, image;
//   final double price;

//   Product(
//       {required this.price,
//       required this.id,
//       required this.title,
//       required this.subtitle,
//       required this.image});

//   String get imageUrl => imageUrl;

//   String get name => name;

//   String get description => description;
// }

// List<Product> products = [
//   Product(
//       price: 10.0,
//       id: 1,
//       title: 'Pizza',
//       subtitle: 'tap here and i will ride you to another circler world',
//       image: 'images/pizzaB.png'),
//   Product(
//       id: 2,
//       title: 'humburger',
//       subtitle: 'there are so floors of meat right there cheak it!',
//       image: 'images/hamburgerr.png',
//       price: 65.6),
//   Product(
//       id: 3,
//       title: 'drinks',
//       subtitle: 'come with me to bring you to the deepest ocean of drinks',
//       image: 'images/pepsi.png',
//       price: 6.6),
// ];
//////////////////////////////////////////////////////////////////////////////////
class Product {
  final int id; // Changed to int to match your MenuScreen logic
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });
}
