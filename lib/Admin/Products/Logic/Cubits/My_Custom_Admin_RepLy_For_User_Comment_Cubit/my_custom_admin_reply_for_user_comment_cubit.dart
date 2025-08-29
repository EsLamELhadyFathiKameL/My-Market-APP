import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:my_market_app/Core/UtiLs/my_custom_api_services.dart';

part 'my_custom_admin_reply_for_user_comment_states.dart';

class MyCustomAdminRepLyForUserCommentCubit
    extends Cubit<MyCustomAdminRepLyForUserCommentStates> {
  MyCustomAdminRepLyForUserCommentCubit()
    : super(MyCustomAdminRepLyForUserCommentInitiaLState());
  final MyCustomApiServices myCustomApiServices = MyCustomApiServices();
  // Add Comment Method
  Future<void> myCustomAdminRepLyForUserCommentMethod({
    required Map<String, dynamic> data,
  }) async {
    emit(MyCustomAdminRepLyForUserCommentLoadingState());
    try {
      await myCustomApiServices.myCustomPostDataMethod(
        path: "Comments",
        data: data,
      );
      emit(MyCustomAdminRepLyForUserCommentSuccessState());
    } on DioException catch (e) {
      emit(
        MyCustomAdminRepLyForUserCommentFaiLureState(
          errorMessage: e.toString(),
        ),
      );
    } catch (e) {
      emit(
        MyCustomAdminRepLyForUserCommentFaiLureState(
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
