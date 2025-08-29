import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:my_market_app/Core/UtiLs/my_custom_api_services.dart';
import 'package:my_market_app/Core/UtiLs/my_custom_shared_pref.dart';
part 'my_custom_admin_login_states.dart';

class MyCustomAdminLoginCubit extends Cubit<MyCustomAdminLoginStates> {
  MyCustomAdminLoginCubit() : super(MyCustomAdminLoginInitiaLState());
  final MyCustomApiServices myCustomApiServices = MyCustomApiServices();
  // Admin Login Method
  Future<void> myCustomAdminLoginMethod({
    required Map<String, dynamic> data,
  }) async {
    emit(MyCustomAdminLoginLoadingState());
    try {
      Response response = await myCustomApiServices.myCustomSignInMethod(
        endPoint: "token",
        data: data,
      );
      if (response.statusCode == 200) {
        MyCustomSharedPreferences.myCustomSaveTokenMethod(
          response.data["access_token"],
        );
        emit(MyCustomAdminLoginSuccessState());
      } else {
        emit(
          MyCustomAdminLoginFaiLureState(errorMessage: response.data["msg"]),
        );
      }
    } on DioException catch (e) {
      emit(MyCustomAdminLoginFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      emit(MyCustomAdminLoginFaiLureState(errorMessage: e.toString()));
    }
  }
}
