import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_market_app/Views/Home/Ui/my_favorites_view.dart';
import 'package:my_market_app/Views/Home/Ui/my_home_view.dart';
import 'package:my_market_app/Views/Home/Ui/my_profile_view.dart';
import 'package:my_market_app/Views/Home/Ui/my_store_view.dart';
import 'package:my_market_app/Views/Nav_Bar/Logic/my_custom_nav_bar_cubit.dart';
import 'package:my_market_app/Views/Nav_Bar/Ui/Widgets/my_custom_bottom_navigation_bar.dart';

class MyCustomMainHomeView extends StatelessWidget {
  const MyCustomMainHomeView({super.key});
  final List<Widget> myViews = const [
    MyCustomHomeView(),
    MyCustomStoreView(),
    MyCustomFavoritesView(),
    MyCustomProfiLeView(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyCustomNavBarCubit(),
      child: BlocBuilder<MyCustomNavBarCubit, MyCustomNavBarStates>(
        builder: (context, state) {
          var cubit = context.read<MyCustomNavBarCubit>();
          return Scaffold(
            body: SafeArea(child: myViews[cubit.currentIndex]),
            bottomNavigationBar: MyCustomBottomNavigationBar(cubit: cubit),
          );
        },
      ),
    );
  }
}
