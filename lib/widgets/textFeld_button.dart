// ignore: file_names
import 'package:flutter/material.dart';

// ignore: non_constant_identifier_names
TextField textfeld_button({
  VoidCallback? onTap,
  bool readOnly = false,
}) {
  return TextField(
    readOnly: readOnly,
    canRequestFocus: !readOnly,
    onTap: onTap,
    decoration: InputDecoration(
      hintText: 'Search',
      prefixIcon: const Icon(Icons.search),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
  );
}
