class Product {
  final int id; // Changed to int to match your MenuScreen logic
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String type; // Added type property

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.type, // Added type to constructor
  });
}
