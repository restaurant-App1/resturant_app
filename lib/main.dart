library;

import 'package:flutter/material.dart';
import 'package:restorant/Bloc/product/product_bloc.dart';
import 'package:restorant/Bloc/profile/profile_bloc.dart';
import 'package:restorant/screens/log_in_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:restorant/Bloc/cart/cart_bloc.dart';
import 'package:restorant/Bloc/favourite/favourite_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CartBloc()),
        BlocProvider(create: (_) => FavouriteBloc()),
        BlocProvider(create: (_) => ProductBloc()),
        BlocProvider(create: (_) => ProfileBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Food_O_Kool',
        // 🎨 The New Professional Restaurant Theme
        theme: ThemeData(
          primaryColor: const Color(0xFFFF7A00), // Warm Orange (Appetizing!)
          scaffoldBackgroundColor:
              const Color(0xFFF9F9F9), // Soft off-white background
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFFF7A00),
            primary: const Color(0xFFFF7A00),
            secondary: const Color(0xFFFF9E40),
            surface: Colors.white,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black87,
            elevation: 0,
            centerTitle: true,
            titleTextStyle: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF7A00),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
