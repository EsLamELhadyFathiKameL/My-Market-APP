part of 'my_custom_get_admin_products_cubit.dart';

sealed class MyCustomGetAdminProductsStates extends Equatable {
  const MyCustomGetAdminProductsStates();

  @override
  List<Object> get props => [];
}

// Get Admin Products States
final class MyCustomGetAdminProductsInitiaLState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomGetAdminProductsLoadingState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomGetAdminProductsSuccessState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomGetAdminProductsFaiLureState
    extends MyCustomGetAdminProductsStates {
  final String errorMessage;
  const MyCustomGetAdminProductsFaiLureState({required this.errorMessage});
}

// UpLoad Image States
final class MyCustomUpLoadImageInitiaLState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomUpLoadImageLoadingState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomUpLoadImageSuccessState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomUpLoadImageFaiLureState
    extends MyCustomGetAdminProductsStates {
  final String errorMessage;
  const MyCustomUpLoadImageFaiLureState({required this.errorMessage});
}

// Edit Admin Product States
final class MyCustomEditAdminProductInitiaLState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomEditAdminProductLoadingState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomEditAdminProductSuccessState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomEditAdminProductFaiLureState
    extends MyCustomGetAdminProductsStates {
  final String errorMessage;
  const MyCustomEditAdminProductFaiLureState({required this.errorMessage});
}

// DeLete Admin Product States
final class MyCustomDeLeteAdminProductInitiaLState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomDeLeteAdminProductLoadingState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomDeLeteAdminProductSuccessState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomDeLeteAdminProductFaiLureState
    extends MyCustomGetAdminProductsStates {
  final String errorMessage;
  const MyCustomDeLeteAdminProductFaiLureState({required this.errorMessage});
}

// Add Admin Product States
final class MyCustomAddAdminProductInitiaLState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomAddAdminProductLoadingState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomAddAdminProductSuccessState
    extends MyCustomGetAdminProductsStates {}

final class MyCustomAddAdminProductFaiLureState
    extends MyCustomGetAdminProductsStates {
  final String errorMessage;
  const MyCustomAddAdminProductFaiLureState({required this.errorMessage});
}
