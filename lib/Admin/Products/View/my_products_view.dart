import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_market_app/Admin/Home/my_admin_home_view.dart';
import 'package:my_market_app/Admin/Products/Logic/Cubits/My_Custom_Admin_Product_Cubit/my_custom_get_admin_products_cubit.dart';
import 'package:my_market_app/Admin/Products/View/Widgets/my_custom_admin_product_card.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_build_app_bar_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_without_back_method.dart';
import 'package:my_market_app/Core/Widgets/my_custom_circle_progress_indicator.dart';

class MyCustomProductsView extends StatelessWidget {
  const MyCustomProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) =>
              MyCustomGetAdminProductsCubit()..myCustomGetAdminProductsMethod(),
      child: Scaffold(
        appBar: myCustomBuiLdAppBarMethod(
          context,
          titLe: "Products",
          isBackButton: true,
        ),
        body: BlocConsumer<
          MyCustomGetAdminProductsCubit,
          MyCustomGetAdminProductsStates
        >(
          listener: (context, state) {
            if (state is MyCustomGetAdminProductsFaiLureState) {
              myCustomALertDiaLogMethod(
                context,
                desc: state.errorMessage,
                titLe: "Error",
                type: DialogType.error,
              );
            }
            if (state is MyCustomDeLeteAdminProductFaiLureState) {
              myCustomALertDiaLogMethod(
                context,
                desc: state.errorMessage,
                titLe: "Error",
                type: DialogType.error,
              );
            }
            if (state is MyCustomDeLeteAdminProductSuccessState) {
              myCustomALertDiaLogMethod(
                context,
                desc: "Product DeLeted SuccessfuLLy.",
                titLe: "Success",
                type: DialogType.success,
                btnOkText: "Success",
                btnOkOnPress: () {
                  myCustomNavigationWithoutBackMethod(
                    context,
                    const MyCustomAdminHomeView(),
                  );
                },
              );
            }
          },
          builder: (context, state) {
            MyCustomGetAdminProductsCubit cubit =
                context.read<MyCustomGetAdminProductsCubit>();
            return state is MyCustomGetAdminProductsLoadingState
                ? const MyCustomCircLeProgressIndicator()
                : Padding(
                  padding: const EdgeInsets.all(12),
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: cubit.myAdminProductsList.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: MyCustomAdminProductCard(
                          onPressed: () async {
                            await cubit.myCustomDeLeteAdminProductMethod(
                              productID:
                                  cubit.myAdminProductsList[index].productId!,
                            );
                          },
                          myAdminProductModeL: cubit.myAdminProductsList[index],
                        ),
                      );
                    },
                  ),
                );
          },
        ),
      ),
    );
  }
}
