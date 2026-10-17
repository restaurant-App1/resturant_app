import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restorant/Bloc/favourite/favourite_bloc.dart';
import 'package:restorant/Bloc/favourite/favourite_event.dart';
import 'package:restorant/Bloc/favourite/favourite_state.dart';
import 'package:restorant/models/product.dart';
import 'package:restorant/Bloc/cart/cart_bloc.dart';
import 'package:restorant/Bloc/cart/cart_event.dart';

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
    return BlocBuilder<FavouriteBloc, FavouriteState>(
        builder: (context, state) {
      final favourites = (state as FavouriteLoaded).favourites;

      final isFav = favourites.any(
        (favourite) => favourite.name == widget.product.name,
      );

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

                      for (var quantity = 0;
                          quantity < selectedNumber;
                          quantity++) {
                        context.read<CartBloc>().add(
                              AddItem(product: widget.product),
                            );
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
                        context
                            .read<FavouriteBloc>()
                            .add(RemoveFromFavourite(product: widget.product));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Removed from favourites'),
                            backgroundColor: Colors.grey,
                          ),
                        );
                      } else {
                        context
                            .read<FavouriteBloc>()
                            .add(AddToFavourite(product: widget.product));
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
    });
  }
}
