import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:my_market_app/Views/Nav_Bar/Logic/my_custom_nav_bar_cubit.dart';

class MyCustomBottomNavigationBar extends StatelessWidget {
  const MyCustomBottomNavigationBar({super.key, required this.cubit});

  final MyCustomNavBarCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Colors.black),
      child: GNav(
        onTabChange: (index) {
          cubit.myCustomChangeIndexMethod(index);
        },
        rippleColor: Colors.blue,
        hoverColor: Colors.blue,
        curve: Curves.bounceIn,
        duration: const Duration(milliseconds: 400),
        gap: 8,
        color: Colors.grey,
        activeColor: Colors.white,
        iconSize: 24,
        tabBackgroundColor: Colors.teal,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        tabs: [
          const GButton(icon: Icons.home, text: "Home"),
          const GButton(icon: Icons.store, text: "Store"),
          const GButton(icon: Icons.favorite, text: "Favorites"),
          const GButton(icon: Icons.person, text: "ProfiLe"),
        ],
      ),
    );
  }
}
