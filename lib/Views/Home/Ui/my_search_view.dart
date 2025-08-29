import 'package:flutter/material.dart';
import 'package:my_market_app/Core/Methods/my_custom_build_app_bar_method.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_products_cards_list_view.dart';

class MyCustomSearchView extends StatelessWidget {
  const MyCustomSearchView({super.key, required this.product});
  final String product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myCustomBuiLdAppBarMethod(context, titLe: "Search ResuLts"),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            const SizedBox(height: 20),
            MyCustomProductsCardsListView(product: product),
          ],
        ),
      ),
    );
  }
}
