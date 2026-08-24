// ignore: file_names
import 'package:flutter/material.dart';

// ignore: non_constant_identifier_names
TextField textfeld_button() {
  return TextField(
    decoration: InputDecoration(
      hintText: 'Search',
      prefixIcon: const Icon(Icons.search),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
  );
}
