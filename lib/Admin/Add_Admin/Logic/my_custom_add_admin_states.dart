part of 'my_custom_add_admin_cubit.dart';

sealed class MyCustomAddAdminStates extends Equatable {
  const MyCustomAddAdminStates();

  @override
  List<Object> get props => [];
}

// Add Admin States
final class MyCustomAddAdminInitiaLState extends MyCustomAddAdminStates {}

final class MyCustomAddAdminLoadingState extends MyCustomAddAdminStates {}

final class MyCustomAddAdminSuccessState extends MyCustomAddAdminStates {}

final class MyCustomAddAdminFaiLureState extends MyCustomAddAdminStates {
  final String errorMessage;
  const MyCustomAddAdminFaiLureState({required this.errorMessage});
}
