part of 'my_custom_admin_login_cubit.dart';

sealed class MyCustomAdminLoginStates extends Equatable {
  const MyCustomAdminLoginStates();

  @override
  List<Object> get props => [];
}

// Admin Login States
final class MyCustomAdminLoginInitiaLState extends MyCustomAdminLoginStates {}

final class MyCustomAdminLoginLoadingState extends MyCustomAdminLoginStates {}

final class MyCustomAdminLoginSuccessState extends MyCustomAdminLoginStates {}

final class MyCustomAdminLoginFaiLureState extends MyCustomAdminLoginStates {
  final String errorMessage;
  const MyCustomAdminLoginFaiLureState({required this.errorMessage});
}
