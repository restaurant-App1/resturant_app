import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restorant/Bloc/favourite/favourite_bloc.dart';
import 'package:restorant/Bloc/favourite/favourite_event.dart';
import 'package:restorant/models/product.dart';

class favouriteScreenAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  @override
  Size get preferredSize => Size.fromHeight(AppBar().preferredSize.height);

  const favouriteScreenAppBar({
    super.key,
    required this.favourites,
  });

  final List<Product> favourites;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('My Favourites'),
      actions: [
        if (favourites.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Clear All?'),
                  content: const Text(
                      'Are you sure you want to remove all favourites?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        context.read<FavouriteBloc>().add(
                              ClearFavourites(),
                            );
                        Navigator.pop(context);
                      },
                      child: const Text('Clear',
                          style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }
}
