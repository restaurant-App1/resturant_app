class MenuOfProduct {
  final int id;
  final int cartId;
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  MenuOfProduct({
    required this.id,
    required this.cartId,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });
}

List<MenuOfProduct> menus = [
  MenuOfProduct(
    id: 1,
    cartId: 101,
    name: 'Pizza1',
    description: 'Tap here and I will ride you to another circular world',
    price: 100,
    imageUrl: 'images/pizzaB.png',
  ),
  MenuOfProduct(
    id: 2,
    cartId: 201,
    name: 'Hamburger1',
    description: 'There are so many layers of meat right there, check it out!',
    price: 250,
    imageUrl: 'images/hamburgerr.png',
  ),
  MenuOfProduct(
    id: 3,
    cartId: 301,
    name: 'Drinks1',
    description: 'Come with me to bring you to the deepest ocean of drinks',
    price: 35,
    imageUrl: 'images/pepsi.png',
  ),
  MenuOfProduct(
    id: 1,
    cartId: 102,
    name: 'Pizza2',
    description: 'Tap here and I will ride you to another circular world',
    price: 200,
    imageUrl: 'images/pizzaB.png',
  ),
  MenuOfProduct(
    id: 2,
    cartId: 202,
    name: 'Hamburger2',
    description: 'There are so many layers of meat right there, check it out!',
    price: 155,
    imageUrl: 'images/hamburgerr.png',
  ),
  MenuOfProduct(
    id: 3,
    cartId: 302,
    name: 'Drinks2',
    description: 'Come with me to bring you to the deepest ocean of drinks',
    price: 25,
    imageUrl: 'images/pepsi.png',
  ),
];
