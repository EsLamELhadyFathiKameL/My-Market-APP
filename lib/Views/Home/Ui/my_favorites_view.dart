import 'package:flutter/material.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_products_cards_list_view.dart';

class MyCustomFavoritesView extends StatelessWidget {
  const MyCustomFavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: const [
          SizedBox(height: 20),
          Text(
            "Your Favorite Products",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20),
          ),
          SizedBox(height: 30),

          MyCustomProductsCardsListView(isFavoriteView: true),
        ],
      ),
    );
  }
}
