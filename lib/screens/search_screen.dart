import 'package:flutter/material.dart';
import 'package:restorant/models/menu_of_product.dart';
import 'package:restorant/widgets/item_card.dart';
import 'package:restorant/widgets/textFeld_button.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    final filteredMenus = menus.where((menu) {
      return menu.name.toLowerCase().contains(
            searchText.toLowerCase(),
          );
    }).toList();

    return GestureDetector(
      onTap: () {
        // Close the keyboard when tapping outside the text field
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('Search For Your Food'),
        ),
        body: Column(
          children: [
            const SizedBox(
              child: Divider(
                color: Colors.grey,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 5, left: 10, right: 10),
              child: textfeld_button(onChangeds: (value) {
                setState(() {
                  searchText = value;
                });
              }),
            ),
            const SizedBox(
              height: 10,
            ),
            Expanded(
              child: searchText.isEmpty
                  ? const Center(
                      child: Text(
                        'Search for a product',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                    )
                  : filteredMenus.isEmpty
                      ? const Center(
                          child: Text(
                            'No products found',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey,
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: filteredMenus.length,
                          itemBuilder: (context, index) {
                            final menu = filteredMenus[index];
                            return ItemCard(
                              producttype: menu.type,
                              productId: menu.id,
                            );
                          }),
            )
          ],
        ),
      ),
    );
  }
}
