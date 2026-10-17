class CartItem {
  final int id;
  final String name;
  final double price;
  int quantity;
  String details;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    this.quantity = 1,
    this.details = '',
  });
}
