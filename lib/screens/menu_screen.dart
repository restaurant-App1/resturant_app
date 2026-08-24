// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:restorant/models/menu_of_product.dart';
import 'package:restorant/models/product.dart';
import 'package:restorant/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class MenuScreen extends StatelessWidget {
  final int productId;
  const MenuScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final filteredMenus = menus.where((menu) => menu.id == productId).toList();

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
            SizedBox(
              child: Divider(
                color: Colors.grey,
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: filteredMenus.length,
              itemBuilder: (context, index) {
                final menu = filteredMenus[index];
                return Card(
                  margin: EdgeInsets.symmetric(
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
                            id: menu.cartId,
                            name: menu.name,
                            description: menu.description,
                            price: menu.price,
                            imageUrl: menu.imageUrl,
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
  _NumberSelectionDialogState createState() => _NumberSelectionDialogState();
}

class _NumberSelectionDialogState extends State<NumberSelectionDialog> {
  int _selectedIndex = 0; // Tracks the currently selected number

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 30,
          ),
          Text(
              ' ${String.fromCharCode(0x1F917)}${String.fromCharCode(0x1F355)}${String.fromCharCode(0x1F354)}${String.fromCharCode(0x1F379)}${String.fromCharCode(0x1F60B)} '),
          IconButton(
            icon: Icon(Icons.close), // Close (X) button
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
                itemExtent: 50, // Height of each item
                diameterRatio: 1.5, // Adjusts the curvature of the cylinder
                perspective: 0.005, // Controls the 3D effect
                physics:
                    FixedExtentScrollPhysics(), // Ensures snapping to items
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
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        Divider(
                          color: Colors.grey, // Line color
                          thickness: 1, // Line thickness
                          indent: 40, // Indent from the left
                          endIndent: 40, // Indent from the right
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Handle the selected number
                final selectedNumber =
                    _selectedIndex + 1; // Convert index to number
                final cart = Provider.of<CartProvider>(
                  context,
                  listen: false,
                );
                for (var quantity = 0; quantity < selectedNumber; quantity++) {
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
              child: Text('Confirm'),
            ),
          ],
        ),
      ),
    );
  }
}
