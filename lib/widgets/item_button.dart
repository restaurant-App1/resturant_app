import 'package:flutter/material.dart';

class ItemButton extends StatelessWidget {
  const ItemButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 20,
        left: 20,
      ),
      child: MaterialButton(
        minWidth: 150,
        onPressed: () {},
        elevation: 5.0,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: const Row(
          children: [
            Image(
              width: 20,
              height: 20,
              image: AssetImage('images/arrow_circle_right_24dp_000000.png'),
            ),
            SizedBox(
              width: 60,
            ),
            Text('Add'),
          ],
        ),
      ),
    );
  }
}



      //    SingleChildScrollView(
      //   scrollDirection: Axis.horizontal, // Enable horizontal scrolling
      //   child: Row(
      //     children: [
      //       ItemButton(),
      //       SizedBox(
      //         width: 20,
      //       ),
      //       ItemButton(),
      //       SizedBox(
      //         width: 20,
      //       ),
      //       ItemButton(),
      //       SizedBox(
      //         width: 20,
      //       ),

      //     ],
      //   ),
      // ),