import 'package:flutter/material.dart';
import 'package:restorant/models/menu_of_product.dart';
import 'package:restorant/models/product.dart';
import 'package:restorant/providers/cart_provider.dart';
import 'package:provider/provider.dart';
import 'package:restorant/providers/favourite_provider.dart';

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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text('Menu'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(
              child: Divider(
                color: Colors.grey,
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredMenus.length,
              itemBuilder: (context, index) {
                final menu = filteredMenus[index];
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
              },
            ),
          ],
        ),
      ),
    );
  }
}

class NumberSelectionDialog extends StatefulWidget {
  final Product product;

  const NumberSelectionDialog({super.key, required this.product});

  @override
  State<NumberSelectionDialog> createState() => _NumberSelectionDialogState();
}

class _NumberSelectionDialogState extends State<NumberSelectionDialog> {
  int _selectedIndex = 0; // Tracks the currently selected number

  @override
  Widget build(BuildContext context) {
    final favouriteProvider = Provider.of<FavouriteProvider>(context);
    final isFav = favouriteProvider.isFavourite(widget.product);

    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const SizedBox(
            width: 30,
          ),
          Text(
              ' ${String.fromCharCode(0x1F917)}${String.fromCharCode(0x1F355)}${String.fromCharCode(0x1F354)}${String.fromCharCode(0x1F379)}${String.fromCharCode(0x1F60B)} '),
          IconButton(
            icon: const Icon(Icons.close), // Close (X) button
            onPressed: () {
              Navigator.pop(context); // Close the dialog
            },
          ),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        height: 200, // Fixed height for the dialog
        child: Column(
          children: [
            Expanded(
              child: ListWheelScrollView(
                itemExtent: 50,
                diameterRatio: 1.5,
                perspective: 0.005,
                physics:
                    const FixedExtentScrollPhysics(), // Ensures snapping to items
                onSelectedItemChanged: (index) {
                  setState(() {
                    _selectedIndex = index; // Update the selected index
                  });
                },
                children: List.generate(
                  100, // Numbers from 1 to 100
                  (index) => Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${index + 1}', // Start from 1 instead of 0
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const Divider(
                          color: Colors.grey,
                          thickness: 1,
                          indent: 40,
                          endIndent: 40,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 247, 5, 5),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 60, vertical: 15),
                  ),
                  onPressed: () {
                    // Handle the selected number
                    final selectedNumber =
                        _selectedIndex + 1; // Convert index to number
                    final cart = Provider.of<CartProvider>(
                      context,
                      listen: false,
                    );
                    for (var quantity = 0;
                        quantity < selectedNumber;
                        quantity++) {
                      cart.addItem(widget.product);
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            '$selectedNumber ${widget.product.name} added to cart'),
                      ),
                    );

                    // Close the dialog after selection
                    Navigator.pop(context, selectedNumber);
                  },
                  child: const Text('Confirm'),
                ),
                ////////////////////////////////////////////////////
                const SizedBox(
                  width: 20,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    // 🌟 NEW EDIT: Change color to Red if favorited, otherwise keep it white/red base
                    backgroundColor: isFav
                        ? Colors.red
                        : const Color.fromARGB(255, 247, 5, 5),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 15),
                  ),
                  onPressed: () {
                    // 🌟 NEW EDIT: Toggle the favourite status
                    if (isFav) {
                      favouriteProvider.removeFavourite(widget.product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Removed from favourites'),
                          backgroundColor: Colors.grey,
                        ),
                      );
                    } else {
                      favouriteProvider.addFavourite(widget.product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Added to favourites 🤍'),
                          backgroundColor: Color(0xFFFF7A00),
                        ),
                      );
                    }
                  },
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
