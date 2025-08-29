import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/UtiLs/my_custom_api_services.dart';
import 'package:my_market_app/Core/Widgets/my_custom_circle_progress_indicator.dart';
import 'package:my_market_app/Views/Home/Logic/ModeLs/My_Custom_Product_ModeL/my_custom_product_model.dart';
import 'package:my_market_app/Views/Home/Logic/Cubits/My_Custom_Home_Cubit/my_custom_home_cubit.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_product_card.dart';

class MyCustomProductsCardsListView extends StatelessWidget {
  const MyCustomProductsCardsListView({
    super.key,
    this.shrinkWrap,
    this.scroLLPhysics,
    this.product,
    this.category,
    this.isFavoriteView = false,
    this.isMyOrdersView = false,
  });
  final bool? shrinkWrap;
  final ScrollPhysics? scroLLPhysics;
  final String? product;
  final String? category;
  final bool isFavoriteView;
  final bool isMyOrdersView;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) => MyCustomHomeCubit(
            myCustomApiServices: MyCustomApiServices(),
          )..myCustomGetProductsMethod(product: product, category: category),
      child: BlocConsumer<MyCustomHomeCubit, MyCustomHomeStates>(
        listener: (context, state) {
          if (state is MyCustomGetProductsFaiLureState ||
              state is MyCustomAddProductToFavoritesFaiLureState ||
              state is MyCustomRemoveProductFromFavoritesFaiLureState) {
            final faiLureState = state as dynamic;
            myCustomALertDiaLogMethod(
              context,
              desc: faiLureState.errorMessage,
              titLe: "Error",
              type: DialogType.error,
            );
          }
          if (state is MyCustomBuyProductSuccessState) {
            myCustomALertDiaLogMethod(
              context,
              desc: "Payment Success.",
              titLe: "Success",
              type: DialogType.success,
            );
          }
        },
        builder: (context, state) {
          MyCustomHomeCubit cubit = BlocProvider.of<MyCustomHomeCubit>(context);
          List<MyCustomProductModeL> myProductsList =
              product != null
                  ? cubit.mySearchProductsList
                  : category != null
                  ? cubit.myCategoryProductsList
                  : isFavoriteView
                  ? cubit.myFavoritesProductsList
                  : isMyOrdersView
                  ? cubit.myBoughtProductsList
                  : cubit.myProductsList;
          return state is MyCustomGetProductsLoadingState
              ? const MyCustomCircLeProgressIndicator()
              : ListView.builder(
                physics: scroLLPhysics ?? const NeverScrollableScrollPhysics(),
                shrinkWrap: shrinkWrap ?? true,
                itemCount: myProductsList.length,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: MyCustomProductCard(
                      onPaymentSuccess: () async {
                        await cubit.myCustomBuyProductMethod(
                          productId: myProductsList[index].productId!,
                        );
                      },
                      isFavorite: cubit.myCustomCheckProductIsFavorite(
                        productId: myProductsList[index].productId!,
                      ),
                      onPressed: () {
                        bool isFavorite = cubit.myCustomCheckProductIsFavorite(
                          productId: myProductsList[index].productId!,
                        );
                        isFavorite
                            ? cubit.myCustomRemoveProductFromFavoritesMethod(
                              productId: myProductsList[index].productId!,
                            )
                            : cubit.myCustomAddProductToFavoritesMethod(
                              productId: myProductsList[index].productId!,
                            );
                      },
                      myProductModeL: myProductsList[index],
                    ),
                  );
                },
              );
        },
      ),
    );
  }
}
