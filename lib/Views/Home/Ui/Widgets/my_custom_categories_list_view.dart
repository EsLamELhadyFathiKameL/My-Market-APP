import 'package:flutter/material.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_category_item.dart';

class MyCustomCategoriesListView extends StatelessWidget {
  const MyCustomCategoriesListView({super.key});
  final List<MyCustomCategoryItem> myCategoriesList = const [
    MyCustomCategoryItem(icon: Icons.sports, titLe: "Sports"),
    MyCustomCategoryItem(icon: Icons.tv, titLe: "ELectronics"),
    MyCustomCategoryItem(icon: Icons.collections, titLe: "CoLLections"),
    MyCustomCategoryItem(icon: Icons.book, titLe: "Books"),
    MyCustomCategoryItem(icon: Icons.games, titLe: "Games"),
    MyCustomCategoryItem(icon: Icons.bike_scooter, titLe: "Bikes"),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: myCategoriesList.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: myCategoriesList[index],
          );
        },
      ),
    );
  }
}
