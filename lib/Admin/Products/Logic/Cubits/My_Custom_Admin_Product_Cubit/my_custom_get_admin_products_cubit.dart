import 'dart:developer';
import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:my_market_app/Admin/Products/Logic/ModeL/my_custom_admin_product_model.dart';
import 'package:my_market_app/Core/UtiLs/my_custom_api_services.dart';
import 'package:my_market_app/Core/UtiLs/my_custom_shared_pref.dart';
import 'package:my_market_app/my_custom_sensitive_data.dart';

part 'my_custom_get_admin_products_states.dart';

class MyCustomGetAdminProductsCubit
    extends Cubit<MyCustomGetAdminProductsStates> {
  MyCustomGetAdminProductsCubit()
    : super(MyCustomGetAdminProductsInitiaLState());
  final MyCustomApiServices myCustomApiServices = MyCustomApiServices();
  List<MyCustomAdminProductModeL> myAdminProductsList = [];
  // Get Admin Products Method
  Future<void> myCustomGetAdminProductsMethod() async {
    emit(MyCustomGetAdminProductsLoadingState());
    try {
      String? token = await MyCustomSharedPreferences.myCustomGetTokenMethod();
      Response response = await myCustomApiServices.myCustomGetAdminDataMethod(
        path: "Products",
        token: token ?? "",
      );
      if (response.statusCode == 200) {
        log(response.data.toString());
        for (var adminProduct in response.data) {
          myAdminProductsList.add(
            MyCustomAdminProductModeL.fromJson(adminProduct),
          );
        }
        emit(MyCustomGetAdminProductsSuccessState());
      } else {
        log(response.data["msg"]);
        emit(
          MyCustomGetAdminProductsFaiLureState(
            errorMessage: response.data["msg"],
          ),
        );
      }
    } on DioException catch (e) {
      emit(MyCustomGetAdminProductsFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      emit(MyCustomGetAdminProductsFaiLureState(errorMessage: e.toString()));
    }
  }

  // UpLoad Image Method
  String imageUrL =
      "https://img.freepik.com/free-psd/sleek-black-laptop-computer-modern-technology-device_632498-46729.jpg?ga=GA1.1.483032613.1744161945&semt=ais_hybrid&w=740";
  Future<void> myCustomUpLoadImageMethod({
    required Uint8List image,
    required String imageName,
    required String bucketName,
  }) async {
    emit(MyCustomUpLoadImageLoadingState());
    const String storageBaseUrL =
        "https://hyczfsjgjgrkwdptlasy.supabase.co/storage/v1/object";
    const String apiKey = kAnonKey;
    String? accessToken =
        await MyCustomSharedPreferences.myCustomGetTokenMethod();
    String upLoadUrL = "$storageBaseUrL/$bucketName/$imageName";
    final dio = Dio();
    FormData formData = FormData.fromMap({
      "file": MultipartFile.fromBytes(
        image,
        filename: imageName,
        contentType: DioMediaType.parse("image/png"),
      ),
    });
    try {
      Response response = await dio.post(
        upLoadUrL,
        data: formData,
        options: Options(
          headers: {"Authorization": "Bearer $accessToken", "apiKey": apiKey},
        ),
      );
      if (response.statusCode == 200) {
        log("Image Key => ${response.data['Key']}");
        imageUrL = "$storageBaseUrL/public/${response.data["Key"]}";
        log(" Image UrL => $imageUrL");
        emit(MyCustomUpLoadImageSuccessState());
      } else {
        log(response.data["msg"]);
        emit(
          MyCustomUpLoadImageFaiLureState(errorMessage: response.data["msg"]),
        );
      }
    } on DioException catch (e) {
      emit(MyCustomUpLoadImageFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      emit(MyCustomUpLoadImageFaiLureState(errorMessage: e.toString()));
    }
  }

  // Edit Admin Product Method
  Future<void> myCustomEditAdminProductMethod({
    required Map<String, dynamic> data,
    required String productID,
  }) async {
    emit(MyCustomEditAdminProductLoadingState());
    try {
      String? token = await MyCustomSharedPreferences.myCustomGetTokenMethod();
      Response response = await myCustomApiServices
          .myCustomPatchAdminDataMethod(
            path: "Products?Product_ID=eq.$productID",
            data: data,
            token: token ?? "",
          );
      if (response.statusCode == 204) {
        log(response.data.toString());
        emit(MyCustomEditAdminProductSuccessState());
      } else {
        log(response.data["msg"]);
        emit(
          MyCustomEditAdminProductFaiLureState(
            errorMessage: response.data["msg"],
          ),
        );
      }
    } on DioException catch (e) {
      emit(MyCustomEditAdminProductFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      emit(MyCustomEditAdminProductFaiLureState(errorMessage: e.toString()));
    }
  }

  // DeLete Admin Product Method
  Future<void> myCustomDeLeteAdminProductMethod({
    required String productID,
  }) async {
    emit(MyCustomDeLeteAdminProductLoadingState());
    try {
      String? token = await MyCustomSharedPreferences.myCustomGetTokenMethod();
      await myCustomDeLeteCommentsThatReLatedToThisProductMethod(
        productID,
        token,
      );
      await myCustomDeLeteFavoritesThatReLatedToThisProductMethod(
        productID,
        token,
      );
      await myCustomDeLetePurchaseThatReLatedToThisProductMethod(
        productID,
        token,
      );
      await myCustomDeLeteRatesThatReLatedToThisProductMethod(productID, token);
      // DeLete The Product
      Response response = await myCustomApiServices
          .myCustomDeLeteAdminDataMethod(
            path: "Products?Product_ID=eq.$productID",
            token: token,
          );
      if (response.statusCode == 204) {
        log(response.data.toString());
        emit(MyCustomDeLeteAdminProductSuccessState());
      } else {
        log(response.data["msg"]);
        emit(
          MyCustomDeLeteAdminProductFaiLureState(
            errorMessage: response.data["msg"],
          ),
        );
      }
    } on DioException catch (e) {
      emit(MyCustomDeLeteAdminProductFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      emit(MyCustomDeLeteAdminProductFaiLureState(errorMessage: e.toString()));
    }
  }

  // DeLete The Comments That ReLated To This Product
  Future<void> myCustomDeLeteCommentsThatReLatedToThisProductMethod(
    String productID,
    String? token,
  ) async {
    Response deLeteCommentsResponse = await myCustomApiServices
        .myCustomDeLeteAdminDataMethod(
          path: "Comments?Product_ID=eq.$productID",
          token: token,
        );

    log("DeLete Comments Response => ${deLeteCommentsResponse.data}");
  }

  // DeLete The Favorites That ReLated To This Product
  Future<void> myCustomDeLeteFavoritesThatReLatedToThisProductMethod(
    String productID,
    String? token,
  ) async {
    Response deLeteFavoritesResponse = await myCustomApiServices
        .myCustomDeLeteAdminDataMethod(
          path: "Favorites?Product_ID=eq.$productID",
          token: token,
        );
    log("DeLete Favorites Response => ${deLeteFavoritesResponse.data}");
  }

  // DeLete The Purchase That ReLated To This Product
  Future<void> myCustomDeLetePurchaseThatReLatedToThisProductMethod(
    String productID,
    String? token,
  ) async {
    Response deLetePurchaseResponse = await myCustomApiServices
        .myCustomDeLeteAdminDataMethod(
          path: "Purchase?Product_ID=eq.$productID",
          token: token,
        );
    log("DeLete Purchase Response => ${deLetePurchaseResponse.data}");
  }

  // DeLete The Rates That ReLated To This Product
  Future<void> myCustomDeLeteRatesThatReLatedToThisProductMethod(
    String productID,
    String? token,
  ) async {
    Response deLeteRatesResponse = await myCustomApiServices
        .myCustomDeLeteAdminDataMethod(
          path: "Rates?Product_ID=eq.$productID",
          token: token,
        );
    log("DeLete Rates Response => ${deLeteRatesResponse.data}");
  }

  // Add Admin Product Method
  Future<void> myCustomAddAdminProductMethod({
    required Map<String, dynamic> data,
  }) async {
    emit(MyCustomAddAdminProductLoadingState());
    try {
      String? token = await MyCustomSharedPreferences.myCustomGetTokenMethod();
      Response response = await myCustomApiServices.myCustomPostAdminDataMethod(
        path: "Products",
        data: data,
        token: token ?? "",
      );
      if (response.statusCode == 204 || response.statusCode == 201) {
        log(response.data.toString());
        emit(MyCustomAddAdminProductSuccessState());
      } else {
        log(response.data["msg"]);
        emit(
          MyCustomAddAdminProductFaiLureState(
            errorMessage: response.data["msg"],
          ),
        );
      }
    } on DioException catch (e) {
      emit(MyCustomAddAdminProductFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      emit(MyCustomAddAdminProductFaiLureState(errorMessage: e.toString()));
    }
  }
}
