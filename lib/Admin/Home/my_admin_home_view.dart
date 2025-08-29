import 'package:flutter/material.dart';
import 'package:my_market_app/Admin/Add_Admin/View/my_add_admin_view.dart';
import 'package:my_market_app/Admin/Products/View/my_add_product_view.dart';
import 'package:my_market_app/Admin/Products/View/my_products_view.dart';
import 'package:my_market_app/Core/Methods/my_custom_build_app_bar_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_method.dart';
import 'package:my_market_app/Core/Widgets/my_custom_admin_elevated_button.dart';

class MyCustomAdminHomeView extends StatelessWidget {
  const MyCustomAdminHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myCustomBuiLdAppBarMethod(
        context,
        titLe: "Home",
        isBackButton: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              MyCustomAdminELevatedButton(
                height: MediaQuery.of(context).size.height * 0.3,
                width: MediaQuery.of(context).size.width * 0.3,
                onPressed: () {
                  myCustomNavigationMethod(
                    context,
                    const MyCustomProductsView(),
                  );
                },
                chiLd: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Products",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10),
                    Icon(Icons.shopping_bag, size: 30),
                  ],
                ),
              ),
              MyCustomAdminELevatedButton(
                height: MediaQuery.of(context).size.height * 0.3,
                width: MediaQuery.of(context).size.width * 0.3,
                onPressed: () {
                  myCustomNavigationMethod(
                    context,
                    const MyCustomAddProductView(),
                  );
                },
                chiLd: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Add Product",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10),
                    Icon(Icons.add_circle_outline, size: 30),
                  ],
                ),
              ),
              MyCustomAdminELevatedButton(
                height: MediaQuery.of(context).size.height * 0.3,
                width: MediaQuery.of(context).size.width * 0.3,
                onPressed: () {
                  myCustomNavigationMethod(
                    context,
                    const MyCustomAddAdminView(),
                  );
                },
                chiLd: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Add Admin",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10),
                    Icon(Icons.person_add, size: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
