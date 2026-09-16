import 'package:flutter/material.dart';
import 'package:restorant/models/menu_of_product.dart';
import 'package:restorant/screens/menu_screen.dart';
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
              child: TextField(
                autofocus: true,
                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },
                decoration: InputDecoration(
                    hintText: 'Search ...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20))),
              ),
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
                      ? Center(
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
                            return Card(
                              color: const Color.fromARGB(
                                255,
                                237,
                                237,
                                223,
                              ),
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MenuScreen(
                                          producttype: menu.type,
                                          productId: menu.id),
                                    ),
                                  );
                                },
                                child: ListTile(
                                  leading: Image.asset(
                                    menu.imageUrl,
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Icon(
                                        Icons.image_not_supported,
                                        size: 50,
                                        color: Colors.grey,
                                      );
                                    },
                                  ),
                                  title: Text(
                                    menu.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Text(
                                    menu.description,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  trailing: Text(
                                      '\$${menu.price.toStringAsFixed(2)}'),
                                ),
                              ),
                            );
                          }),
            )
          ],
        ),
      ),
    );
  }
}
