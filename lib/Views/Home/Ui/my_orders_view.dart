import 'package:flutter/material.dart';
import 'package:my_market_app/Core/Methods/my_custom_build_app_bar_method.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_products_cards_list_view.dart';

class MyCustomOrdersView extends StatelessWidget {
  const MyCustomOrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myCustomBuiLdAppBarMethod(context, titLe: "My Orders"),
      body: const Padding(
        padding: EdgeInsets.only(left: 12, right: 12, top: 20),
        child: MyCustomProductsCardsListView(
          isMyOrdersView: true,
          shrinkWrap: false,
          scroLLPhysics: BouncingScrollPhysics(),
        ),
      ),
    );
  }
}
