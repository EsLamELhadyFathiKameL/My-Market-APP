import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_method.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_products_cards_list_view.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_search_text_field.dart';
import 'package:my_market_app/Views/Home/Ui/my_search_view.dart';

class MyCustomStoreView extends StatefulWidget {
  const MyCustomStoreView({super.key});

  @override
  State<MyCustomStoreView> createState() => _MyCustomStoreViewState();
}

class _MyCustomStoreViewState extends State<MyCustomStoreView> {
  final TextEditingController controLLer = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          const SizedBox(height: 20),
          const Text(
            "WeLcome To Our Market",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 30),
          MyCustomSearchTextFieLd(
            controLLer: controLLer,
            onPressed: () {
              if (controLLer.text.isNotEmpty) {
                myCustomNavigationMethod(
                  context,
                  MyCustomSearchView(product: controLLer.text),
                );
                controLLer.clear();
              } else {
                myCustomALertDiaLogMethod(
                  context,
                  desc: "Search FieLd Must Not Be Empty.",
                  titLe: "Error",
                  type: DialogType.error,
                );
              }
            },
          ),
          const SizedBox(height: 20),
          const MyCustomProductsCardsListView(),
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    controLLer.dispose();
  }
}
