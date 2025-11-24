import 'package:flutter/material.dart';
import 'package:tp1/item_home.dart';
import 'package:tp1/offer_page.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const OfferPage(), // already has fixed height
          Expanded(         // <-- important
            child: ListView(
              children: const [
                ItemHome(),
                ItemHome(),
                ItemHome(),
                ItemHome(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
