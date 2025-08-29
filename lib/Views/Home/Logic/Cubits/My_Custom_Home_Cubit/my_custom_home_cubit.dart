import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:my_market_app/Core/UtiLs/my_custom_api_services.dart';
import 'package:my_market_app/Views/Home/Logic/ModeLs/My_Custom_Product_ModeL/favorite.dart';
import 'package:my_market_app/Views/Home/Logic/ModeLs/My_Custom_Product_ModeL/my_custom_product_model.dart';
import 'package:my_market_app/Views/Home/Logic/ModeLs/My_Custom_Product_ModeL/purchase.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'my_custom_home_states.dart';

class MyCustomHomeCubit extends Cubit<MyCustomHomeStates> {
  MyCustomHomeCubit({required this.myCustomApiServices})
    : super(MyCustomHomeInitiaLState());
  final MyCustomApiServices myCustomApiServices;
  SupabaseClient cLient = Supabase.instance.client;
  List<MyCustomProductModeL> myProductsList = [];
  List<MyCustomProductModeL> mySearchProductsList = [];
  List<MyCustomProductModeL> myCategoryProductsList = [];
  // Get Products Method
  Future<void> myCustomGetProductsMethod({
    String? product,
    String? category,
  }) async {
    myProductsList.clear();
    mySearchProductsList.clear();
    myCategoryProductsList.clear();
    myFavoritesProductsList.clear();
    myBoughtProductsList.clear();

    emit(MyCustomGetProductsLoadingState());
    try {
      final response = await myCustomApiServices.myCustomGetDataMethod(
        path: "Products?select=*,Favorites(*),Purchase(*)",
      );
      for (var product in response.data) {
        myProductsList.add(MyCustomProductModeL.fromJson(product));
      }
      myCustomGetFavoritesProductsMethod();
      myCustomSearchProductsMethod(product: product);
      myCustomGetProductsByCategoryMethod(category: category);
      myCustomGetBoughtProductsMethod();
      emit(MyCustomGetProductsSuccessState());
    } on DioException catch (e) {
      emit(MyCustomGetProductsFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      emit(MyCustomGetProductsFaiLureState(errorMessage: e.toString()));
    }
  }

  // Search Products Method
  void myCustomSearchProductsMethod({String? product}) {
    if (product != null) {
      for (var productName in myProductsList) {
        if (productName.productName!.toLowerCase().contains(
          product.toLowerCase(),
        )) {
          mySearchProductsList.add(productName);
        }
      }
    }
  }

  // Get Products By Category Method
  void myCustomGetProductsByCategoryMethod({String? category}) {
    if (category != null) {
      for (var categoryName in myProductsList) {
        if (categoryName.productCategory!.trim().toLowerCase().contains(
          category.toLowerCase(),
        )) {
          myCategoryProductsList.add(categoryName);
        }
      }
    }
  }

  // Add Product To Favorites Method
  Map<String, bool> myFavoriteProductsMap = {};
  Future<void> myCustomAddProductToFavoritesMethod({
    required String productId,
  }) async {
    emit(MyCustomAddProductToFavoritesLoadingState());
    try {
      await myCustomApiServices.myCustomPostDataMethod(
        path: "Favorites",
        data: {
          "Is_Favorite": true,
          "For_User": cLient.auth.currentUser!.id,
          "For_Product": productId,
        },
      );
      await myCustomGetProductsMethod();
      myFavoriteProductsMap.addAll({productId: true});
      emit(MyCustomAddProductToFavoritesSuccessState());
    } on DioException catch (e) {
      emit(
        MyCustomAddProductToFavoritesFaiLureState(errorMessage: e.toString()),
      );
    } catch (e) {
      emit(
        MyCustomAddProductToFavoritesFaiLureState(errorMessage: e.toString()),
      );
    }
  }

  // Check Product Is Favorite Method
  bool myCustomCheckProductIsFavorite({required String productId}) {
    return myFavoriteProductsMap.containsKey(productId);
  }

  // Remove Product From Favorites Method
  Future<void> myCustomRemoveProductFromFavoritesMethod({
    required String productId,
  }) async {
    emit(MyCustomRemoveProductFromFavoritesLoadingState());
    try {
      await myCustomApiServices.myCustomDeLeteDataMethod(
        path:
            "Favorites?For_User=eq.${cLient.auth.currentUser!.id}&For_Product=eq.$productId",
      );
      await myCustomGetProductsMethod();
      myFavoriteProductsMap.removeWhere((key, value) => key == productId);
      emit(MyCustomRemoveProductFromFavoritesSuccessState());
    } on DioException catch (e) {
      emit(
        MyCustomRemoveProductFromFavoritesFaiLureState(
          errorMessage: e.toString(),
        ),
      );
    } catch (e) {
      emit(
        MyCustomRemoveProductFromFavoritesFaiLureState(
          errorMessage: e.toString(),
        ),
      );
    }
  }

  // Get Favorites Products Method
  List<MyCustomProductModeL> myFavoritesProductsList = [];
  void myCustomGetFavoritesProductsMethod() {
    for (MyCustomProductModeL product in myProductsList) {
      if (product.favorites!.isNotEmpty && product.favorites != null) {
        for (Favorite favorite in product.favorites!) {
          if (favorite.forUser == cLient.auth.currentUser!.id) {
            myFavoritesProductsList.addAll([product]);
            myFavoriteProductsMap.addAll({product.productId!: true});
          }
        }
      }
    }
  }

  // Buy Product Method
  Future<void> myCustomBuyProductMethod({required String productId}) async {
    emit(MyCustomBuyProductLoadingState());
    try {
      await myCustomApiServices.myCustomPostDataMethod(
        path: "Purchase",
        data: {
          "Is_Bought": true,
          "For_User": cLient.auth.currentUser!.id,
          "For_Product": productId,
        },
      );
      emit(MyCustomBuyProductSuccessState());
    } on DioException catch (e) {
      emit(MyCustomBuyProductFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      emit(MyCustomBuyProductFaiLureState(errorMessage: e.toString()));
    }
  }

  // Get Bought Products Method
  List<MyCustomProductModeL> myBoughtProductsList = [];
  void myCustomGetBoughtProductsMethod() {
    for (MyCustomProductModeL product in myProductsList) {
      if (product.purchase!.isNotEmpty && product.purchase != null) {
        for (Purchase purchase in product.purchase!) {
          if (purchase.forUser == cLient.auth.currentUser!.id) {
            myBoughtProductsList.addAll([product]);
          }
        }
      }
    }
  }
}
