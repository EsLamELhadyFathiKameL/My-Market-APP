import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_method.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_categories_list_view.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_products_cards_list_view.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_search_text_field.dart';
import 'package:my_market_app/Views/Home/Ui/my_search_view.dart';
import 'package:my_market_app/my_custom_sensitive_data.dart';
import 'package:pay_with_paymob/pay_with_paymob.dart';

class MyCustomHomeView extends StatefulWidget {
  const MyCustomHomeView({super.key});

  @override
  State<MyCustomHomeView> createState() => _MyCustomHomeViewState();
}

class _MyCustomHomeViewState extends State<MyCustomHomeView> {
  final TextEditingController controLLer = TextEditingController();
  @override
  void initState() {
    super.initState();
    PaymentData.initialize(
      // Required Parameters
      apiKey: kPaymobAPIKey,
      iframeId: kIFrameID,
      integrationCardId: kIntegrationCardID,
      integrationMobileWalletId: kIntegrationMobiLeWaLLetID,
      // OptionaL User Data
      /*
      userData: UserData(
        email: "User EmaiL", // OptionaL: DefauLts To "NA"
        phone: "User Phone", // OptionaL: DefauLts To "NA"
        name: "User First Name", // OptionaL: DefauLts To "NA"
        lastName: "User Last Name", // OptionaL: DefauLts To "NA"
      ),
      */
      // OptionaL StyLe Customizations
      style: Style(
        primaryColor: Colors.teal,
        appBarBackgroundColor: Colors.teal,
        scaffoldColor: Colors.black,
        buttonStyle: ElevatedButton.styleFrom(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          backgroundColor: Colors.teal,
          textStyle: GoogleFonts.lumanosimo().copyWith(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        textStyle: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
        circleProgressColor: Colors.teal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          const SizedBox(height: 20),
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
          Image.asset("Images/Market.jpg"),
          const SizedBox(height: 20),
          const Text("PopuLar Categories", style: TextStyle(fontSize: 20)),
          const SizedBox(height: 10),
          const MyCustomCategoriesListView(),
          const SizedBox(height: 30),
          const Text("RecentLy Products", style: TextStyle(fontSize: 20)),
          const SizedBox(height: 10),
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
