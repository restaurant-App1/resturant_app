import 'package:flutter/material.dart';
import 'package:restorant/models/menu_of_product.dart';
import 'package:restorant/models/product.dart';
import 'package:restorant/widgets/item_card.dart';
import 'package:restorant/widgets/numberSelectionDialog.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key, required this.producttype, this.productId});

  final String producttype;
  final int? productId;
  @override
  Widget build(BuildContext context) {
    final filteredMenus =
        menus.where((menu) => menu.type == producttype).toList();
    if (productId != null) {
      final selectedMenu = menus.firstWhere(
        (menu) => menu.id == productId,
      );

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          showDialog(
            context: context,
            builder: (context) => NumberSelectionDialog(
              product: Product(
                id: selectedMenu.id,
                name: selectedMenu.name,
                description: selectedMenu.description,
                price: selectedMenu.price,
                imageUrl: selectedMenu.imageUrl,
                type: selectedMenu.type,
              ),
            ),
          );
        }
      });
    }
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Divider(
              color: Colors.grey,
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredMenus.length,
              itemBuilder: (context, index) {
                final menu = filteredMenus[index];

                return ItemCard(
                  producttype: producttype,
                  productId: menu.id,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
