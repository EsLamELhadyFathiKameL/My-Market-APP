import 'package:flutter/material.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_method.dart';
import 'package:my_market_app/Views/Home/Ui/my_category_view.dart';

class MyCustomCategoryItem extends StatelessWidget {
  const MyCustomCategoryItem({
    super.key,
    required this.icon,
    required this.titLe,
  });
  final IconData icon;
  final String titLe;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        myCustomNavigationMethod(
          context,
          MyCustomCategoryView(category: titLe),
        );
      },
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.teal,
            child: Icon(icon, color: Colors.white, size: 45),
          ),
          Text(titLe),
        ],
      ),
    );
  }
}
