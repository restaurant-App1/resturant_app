library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:restorant/screens/CartScreen.dart';
import 'package:restorant/screens/favourite_screen.dart';
import 'package:restorant/screens/log_in_screen.dart';
import 'package:restorant/screens/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class sitingnsWidget extends StatefulWidget {
  const sitingnsWidget({
    super.key,
  });
  @override
  State<sitingnsWidget> createState() => _sitingnsWidgetState();
}

class _sitingnsWidgetState extends State<sitingnsWidget> {
  @override
  String _name = '';
  File? _image;

  void initState() {
    loadProfile();
  }

  Future<void> loadProfile() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final savedName = prefs.getString('name') ?? 'User Name';
    final savedImagePath = prefs.getString('profileImagePath');
    if (!mounted) return;

    setState(() {
      _name = savedName;

      if (savedImagePath != null && savedImagePath.isNotEmpty) {
        final imageFile = File(savedImagePath);
        if (imageFile.existsSync()) {
          _image = imageFile;
        }
      }
    });
  }

  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xFFFF7A00), // Matches the new theme
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: _image != null
                      ? FileImage(_image!)
                      : const NetworkImage(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSSNyA3c91V_dPVwyNRzNmBWc7HorGaVhUS9VEpv7NiuwshlflIQg&s&ec=121966422'),
                ),
                const SizedBox(height: 10),
                Text(
                  _name.isNotEmpty ? _name : ' User Name',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('My Profile'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const ProfileScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text('My Cart'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ),
              ); // Navigate to CartScreen
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('Favorites'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritesScreen(),
                ),
              ); // Navigate to FavoritesScreen
            },
          ),
          const Divider(),
          //  Logout Button
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Logout', style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context); // Close the drawer first
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (Route<dynamic> route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
