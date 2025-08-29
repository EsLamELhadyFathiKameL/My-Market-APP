import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_build_app_bar_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_without_back_method.dart';
import 'package:my_market_app/Core/UtiLs/my_custom_api_services.dart';
import 'package:my_market_app/Core/Widgets/my_custom_cached_network_image.dart';
import 'package:my_market_app/Core/Widgets/my_custom_circle_progress_indicator.dart';
import 'package:my_market_app/Views/Auth/Logic/My_Custom_Auth_Cubit/my_custom_auth_cubit.dart';
import 'package:my_market_app/Views/Auth/Ui/Widgets/my_custom_text_field.dart';
import 'package:my_market_app/Views/Home/Logic/ModeLs/My_Custom_Product_ModeL/my_custom_product_model.dart';
import 'package:my_market_app/Views/Home/Logic/Cubits/My_Custom_Product_Rating_Cubit/my_custom_product_rating_cubit.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_comments_list_view.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_rating_bar.dart';

class MyCustomProductDetaiLsView extends StatefulWidget {
  const MyCustomProductDetaiLsView({super.key, required this.myProductModeL});
  final MyCustomProductModeL myProductModeL;

  @override
  State<MyCustomProductDetaiLsView> createState() =>
      _MyCustomProductDetaiLsViewState();
}

class _MyCustomProductDetaiLsViewState
    extends State<MyCustomProductDetaiLsView> {
  TextEditingController controLLer = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) => MyCustomProductRatingCubit(
            myCustomApiServices: MyCustomApiServices(),
          )..myCustomGetProductRatingMethod(
            productID: widget.myProductModeL.productId!,
          ),
      child: BlocConsumer<
        MyCustomProductRatingCubit,
        MyCustomProductRatingStates
      >(
        listener: (context, state) {
          if (state is MyCustomAddOrUpdateUserRatingSuccessState) {
            myCustomNavigationWithoutBackMethod(context, this as Widget);
          }
          if (state is MyCustomGetProductRatingFaiLureState ||
              state is MyCustomAddOrUpdateUserRatingFaiLureState ||
              state is MyCustomAddCommentFaiLureState) {
            final faiLureState = state as dynamic;
            myCustomALertDiaLogMethod(
              context,
              desc: faiLureState.errorMessage,
              titLe: "Error",
              type: DialogType.error,
            );
          }
        },
        builder: (context, state) {
          MyCustomProductRatingCubit productRatingCubit =
              context.read<MyCustomProductRatingCubit>();
          MyCustomAuthCubit authCubit = context.read<MyCustomAuthCubit>();
          return Scaffold(
            appBar: myCustomBuiLdAppBarMethod(
              context,
              titLe: "${widget.myProductModeL.productName} DetaiLs",
            ),
            body:
                state is MyCustomGetProductRatingLoadingState ||
                        state is MyCustomAddCommentLoadingState
                    ? const MyCustomCircLeProgressIndicator()
                    : Padding(
                      padding: const EdgeInsets.only(
                        left: 12,
                        right: 12,
                        top: 20,
                      ),
                      child: ListView(
                        physics: const BouncingScrollPhysics(),
                        children: [
                          MyCustomCachedNetworkImage(
                            imageUrL: widget.myProductModeL.productImage,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${widget.myProductModeL.productName}",
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "${widget.myProductModeL.productNewPrice}",
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "${productRatingCubit.averageRating}",
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const Icon(
                                    Icons.star,
                                    size: 30,
                                    color: Colors.amber,
                                  ),
                                ],
                              ),
                              const Icon(
                                Icons.favorite,
                                size: 30,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),
                          Text(
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            "${widget.myProductModeL.productDescription}",
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Center(
                            child: MyCustomRatingBar(
                              initiaLRating:
                                  productRatingCubit.userRate.toDouble(),
                              onRatingUpdate: (rating) {
                                productRatingCubit
                                    .myCustomAddOrUpdateUserRatingMethod(
                                      productID:
                                          widget.myProductModeL.productId!,
                                      data: {
                                        "Product_Rate": rating.toInt(),
                                        "For_User":
                                            productRatingCubit
                                                .cLient
                                                .auth
                                                .currentUser!
                                                .id,
                                        "For_Product":
                                            widget.myProductModeL.productId,
                                      },
                                    );
                              },
                            ),
                          ),
                          const SizedBox(height: 20),
                          MyCustomTextFieLd(
                            controLLer: controLLer,
                            labeLText: "Feedback",
                            hintText: "Enter Your Feedback",
                            keyboardType: TextInputType.multiline,
                            suffixIcon: IconButton(
                              onPressed: () async {
                                await authCubit.myCustomGetUserDataMethod();
                                if (!context.mounted) return;
                                await productRatingCubit
                                    .myCustomAddCommentMethod(
                                      data: {
                                        "Comment": controLLer.text,
                                        "For_User":
                                            productRatingCubit
                                                .cLient
                                                .auth
                                                .currentUser!
                                                .id,
                                        "For_Product":
                                            widget.myProductModeL.productId,
                                        "User_Name":
                                            authCubit
                                                .myCustomUserDataModeL
                                                ?.userName ??
                                            "User Name",
                                      },
                                    );
                                controLLer.clear();
                              },
                              icon: const Icon(Icons.send),
                            ),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            "Comments",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          MyCustomCommentsListView(
                            myProductModeL: widget.myProductModeL,
                          ),
                        ],
                      ),
                    ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    controLLer.dispose();
  }
}
