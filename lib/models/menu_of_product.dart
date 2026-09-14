class MenuOfProduct {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String type;

  MenuOfProduct({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.type,
  });
}

List<MenuOfProduct> menus = [
  MenuOfProduct(
    id: 1,
    name: 'Pizza1',
    description: 'Tap here and I will ride you to another circular world',
    price: 9.99,
    imageUrl: 'images/pizzaB.png',
    type: 'pizza',
  ),
  MenuOfProduct(
    id: 2,
    name: 'Hamburger1',
    description: 'There are so many layers of meat right there, check it out!',
    price: 7.99,
    imageUrl: 'images/hamburgerr.png',
    type: 'hamburger',
  ),
  MenuOfProduct(
    id: 3,
    name: 'Drinks1',
    description: 'Come with me to bring you to the deepest ocean of drinks',
    price: 2.99,
    imageUrl: 'images/pepsi.png',
    type: 'drinks',
  ),
  MenuOfProduct(
    id: 4,
    name: 'Pizza2',
    description: 'Tap here and I will ride you to another circular world',
    price: 9.99,
    imageUrl: 'images/pizzaB.png',
    type: 'pizza',
  ),
  MenuOfProduct(
    id: 5,
    name: 'Hamburger2',
    description: 'There are so many layers of meat right there, check it out!',
    price: 7.99,
    imageUrl: 'images/hamburgerr.png',
    type: 'hamburger',
  ),
  MenuOfProduct(
    id: 6,
    name: 'Drinks2',
    description: 'Come with me to bring you to the deepest ocean of drinks',
    price: 2.99,
    imageUrl: 'images/pepsi.png',
    type: 'drinks',
  ),
];
