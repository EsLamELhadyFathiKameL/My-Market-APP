import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:my_market_app/Core/UtiLs/my_custom_api_services.dart';
import 'package:my_market_app/Views/Home/Logic/ModeLs/My_Custom_Product_Rating_ModeL/my_custom_product_rating_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'my_custom_product_rating_states.dart';

class MyCustomProductRatingCubit extends Cubit<MyCustomProductRatingStates> {
  MyCustomProductRatingCubit({required this.myCustomApiServices})
    : super(MyCustomProductRatingInitiaLState());
  final MyCustomApiServices myCustomApiServices;
  List<MyCustomProductRatingModeL> myProductsRatingsList = [];
  int averageRating = 0;
  int userRate = 0;
  SupabaseClient cLient = Supabase.instance.client;
  // Get Product Rating Method
  Future<void> myCustomGetProductRatingMethod({
    required String productID,
  }) async {
    emit(MyCustomGetProductRatingLoadingState());
    try {
      final response = await myCustomApiServices.myCustomGetDataMethod(
        path: "Rates?select=*&For_Product=eq.$productID",
      );
      for (var productRating in response.data) {
        myProductsRatingsList.add(
          MyCustomProductRatingModeL.fromJson(productRating),
        );
      }
      myCustomGetAverageRatingMethod();
      myCustomGetUserRatingMethod();
      emit(MyCustomGetProductRatingSuccessState());
    } on DioException catch (e) {
      emit(MyCustomGetProductRatingFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      emit(MyCustomGetProductRatingFaiLureState(errorMessage: e.toString()));
    }
  }

  // Check Is User Rating Exist Method
  bool myCustomCheckIsUserRatingExistMethod({required String productID}) {
    for (var rate in myProductsRatingsList) {
      if ((rate.forUser == cLient.auth.currentUser!.id) &&
          (rate.forProduct == productID)) {
        return true;
      }
    }
    return false;
  }

  // Add Or Update User Rating Method
  Future<void> myCustomAddOrUpdateUserRatingMethod({
    required String productID,
    required Map<String, dynamic> data,
  }) async {
    String path =
        "Rates?select=*&For_User=eq.${cLient.auth.currentUser!.id}&For_Product=eq.$productID";
    emit(MyCustomAddOrUpdateUserRatingLoadingState());
    try {
      if (myCustomCheckIsUserRatingExistMethod(productID: productID)) {
        // Update User Rating
        await myCustomApiServices.myCustomPatchDataMethod(
          path: path,
          data: data,
        );
      } else {
        // Add User Rating
        await myCustomApiServices.myCustomPostDataMethod(
          path: path,
          data: data,
        );
      }
      emit(MyCustomAddOrUpdateUserRatingSuccessState());
    } on DioException catch (e) {
      emit(
        MyCustomAddOrUpdateUserRatingFaiLureState(errorMessage: e.toString()),
      );
    } catch (e) {
      emit(
        MyCustomAddOrUpdateUserRatingFaiLureState(errorMessage: e.toString()),
      );
    }
  }

  // Add Comment Method
  Future<void> myCustomAddCommentMethod({
    required Map<String, dynamic> data,
  }) async {
    emit(MyCustomAddCommentLoadingState());
    try {
      await myCustomApiServices.myCustomPostDataMethod(
        path: "Comments",
        data: data,
      );
      emit(MyCustomAddCommentSuccessState());
    } on DioException catch (e) {
      emit(MyCustomAddCommentFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      emit(MyCustomAddCommentFaiLureState(errorMessage: e.toString()));
    }
  }

  // Get Average Rating Method
  void myCustomGetAverageRatingMethod() {
    for (var userRating in myProductsRatingsList) {
      if (userRating.productRate != null) {
        averageRating += userRating.productRate!;
      }
    }
    if (myProductsRatingsList.isNotEmpty) {
      averageRating ~/= myProductsRatingsList.length;
    }
  }

  // Get User Rating Method
  void myCustomGetUserRatingMethod() {
    List<MyCustomProductRatingModeL> userRatingsList =
        myProductsRatingsList.where((MyCustomProductRatingModeL rate) {
          return rate.forUser == cLient.auth.currentUser!.id;
        }).toList();
    if (userRatingsList.isNotEmpty) {
      userRate = userRatingsList[0].productRate!;
    }
  }
}
