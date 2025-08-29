import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:my_market_app/Core/UtiLs/my_custom_api_services.dart';

part 'my_custom_add_admin_states.dart';

class MyCustomAddAdminCubit extends Cubit<MyCustomAddAdminStates> {
  MyCustomAddAdminCubit() : super(MyCustomAddAdminInitiaLState());
  final MyCustomApiServices myCustomApiServices = MyCustomApiServices();
  // Create An Admin Account Method
  Future<void> myCustomCreateAnAdminAccountMethod({
    required Map<String, dynamic> data,
  }) async {
    emit(MyCustomAddAdminLoadingState());
    try {
      Response response = await myCustomApiServices.myCustomSignUpMethod(
        endPoint: "signup",
        data: data,
      );
      if (response.statusCode == 200) {
        emit(MyCustomAddAdminSuccessState());
      } else {
        emit(MyCustomAddAdminFaiLureState(errorMessage: response.data["msg"]));
      }
    } on DioException catch (e) {
      emit(MyCustomAddAdminFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      emit(MyCustomAddAdminFaiLureState(errorMessage: e.toString()));
    }
  }
}
