part of 'my_custom_home_cubit.dart';

@immutable
sealed class MyCustomHomeStates {}

final class MyCustomHomeInitiaLState extends MyCustomHomeStates {}

// Get Products States
final class MyCustomGetProductsLoadingState extends MyCustomHomeStates {}

final class MyCustomGetProductsSuccessState extends MyCustomHomeStates {}

final class MyCustomGetProductsFaiLureState extends MyCustomHomeStates {
  final String errorMessage;
  MyCustomGetProductsFaiLureState({required this.errorMessage});
}

// Add Product To Favorites States
final class MyCustomAddProductToFavoritesLoadingState
    extends MyCustomHomeStates {}

final class MyCustomAddProductToFavoritesSuccessState
    extends MyCustomHomeStates {}

final class MyCustomAddProductToFavoritesFaiLureState
    extends MyCustomHomeStates {
  final String errorMessage;
  MyCustomAddProductToFavoritesFaiLureState({required this.errorMessage});
}

// Remove Product From Favorites States
final class MyCustomRemoveProductFromFavoritesLoadingState
    extends MyCustomHomeStates {}

final class MyCustomRemoveProductFromFavoritesSuccessState
    extends MyCustomHomeStates {}

final class MyCustomRemoveProductFromFavoritesFaiLureState
    extends MyCustomHomeStates {
  final String errorMessage;
  MyCustomRemoveProductFromFavoritesFaiLureState({required this.errorMessage});
}

// Buy Product States
final class MyCustomBuyProductLoadingState extends MyCustomHomeStates {}

final class MyCustomBuyProductSuccessState extends MyCustomHomeStates {}

final class MyCustomBuyProductFaiLureState extends MyCustomHomeStates {
  final String errorMessage;
  MyCustomBuyProductFaiLureState({required this.errorMessage});
}
