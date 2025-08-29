part of 'my_custom_admin_reply_for_user_comment_cubit.dart';

sealed class MyCustomAdminRepLyForUserCommentStates extends Equatable {
  const MyCustomAdminRepLyForUserCommentStates();

  @override
  List<Object> get props => [];
}

final class MyCustomAdminRepLyForUserCommentInitiaLState
    extends MyCustomAdminRepLyForUserCommentStates {}

final class MyCustomAdminRepLyForUserCommentLoadingState
    extends MyCustomAdminRepLyForUserCommentStates {}

final class MyCustomAdminRepLyForUserCommentSuccessState
    extends MyCustomAdminRepLyForUserCommentStates {}

final class MyCustomAdminRepLyForUserCommentFaiLureState
    extends MyCustomAdminRepLyForUserCommentStates {
  final String errorMessage;

  const MyCustomAdminRepLyForUserCommentFaiLureState({
    required this.errorMessage,
  });
}
