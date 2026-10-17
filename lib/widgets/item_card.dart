import 'package:flutter/material.dart';
import 'package:restorant/models/menu_of_product.dart';
import 'package:restorant/models/product.dart';
import 'package:restorant/widgets/numberSelectionDialog.dart';

class ItemCard extends StatefulWidget {
  const ItemCard({super.key, required this.producttype, this.productId});

  final String producttype;
  final int? productId;

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {
  @override
  Widget build(BuildContext context) {
    MenuOfProduct? selectedMenu;

    final filteredMenus =
        menus.where((menu) => menu.type == widget.producttype).toList();
    if (widget.productId != null) {
      selectedMenu = menus.firstWhere(
        (menu) => menu.id == widget.productId,
      );
    }

    if (filteredMenus.isEmpty) {
      return const SizedBox.shrink();
    }

    final menu = selectedMenu ?? filteredMenus.first;

    return Card(
      color: const Color.fromARGB(255, 237, 237, 223),
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: InkWell(
        onTap: () {
          // Show a dialog with numbers from 1 to 100
          showDialog(
            context: context,
            builder: (context) => NumberSelectionDialog(
              product: Product(
                id: menu.id,
                name: menu.name,
                description: menu.description,
                price: menu.price,
                imageUrl: menu.imageUrl,
                type: menu.type,
              ),
            ),
          );
        },
        child: ListTile(
          leading: Image.asset(
            menu.imageUrl,
            width: 50,
            height: 50,
            fit: BoxFit.cover,
          ),
          title: Text(menu.name),
          subtitle: Text(menu.description),
          trailing: Text(
            '\$${menu.price.toStringAsFixed(2)}',
          ),
        ),
      ),
    );
  }
}
