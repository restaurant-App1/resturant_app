import 'package:flutter/material.dart';
import 'package:restorant/widgets/textFeld_button.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
        body: Container(
          child: Column(
            children: [
              const SizedBox(
                child: Divider(
                  color: Colors.grey,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5, left: 10, right: 10),
                child: textfeld_button(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
