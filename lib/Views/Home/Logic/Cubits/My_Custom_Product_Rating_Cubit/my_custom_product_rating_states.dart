part of 'my_custom_product_rating_cubit.dart';

sealed class MyCustomProductRatingStates extends Equatable {
  const MyCustomProductRatingStates();

  @override
  List<Object> get props => [];
}

final class MyCustomProductRatingInitiaLState
    extends MyCustomProductRatingStates {}

// Get Product Rating States
final class MyCustomGetProductRatingLoadingState
    extends MyCustomProductRatingStates {}

final class MyCustomGetProductRatingSuccessState
    extends MyCustomProductRatingStates {}

final class MyCustomGetProductRatingFaiLureState
    extends MyCustomProductRatingStates {
  final String errorMessage;

  const MyCustomGetProductRatingFaiLureState({required this.errorMessage});
}

// Add or Update User Rating States
final class MyCustomAddOrUpdateUserRatingLoadingState
    extends MyCustomProductRatingStates {}

final class MyCustomAddOrUpdateUserRatingSuccessState
    extends MyCustomProductRatingStates {}

final class MyCustomAddOrUpdateUserRatingFaiLureState
    extends MyCustomProductRatingStates {
  final String errorMessage;

  const MyCustomAddOrUpdateUserRatingFaiLureState({required this.errorMessage});
}

// Add Comment States
final class MyCustomAddCommentLoadingState
    extends MyCustomProductRatingStates {}

final class MyCustomAddCommentSuccessState
    extends MyCustomProductRatingStates {}

final class MyCustomAddCommentFaiLureState extends MyCustomProductRatingStates {
  final String errorMessage;

  const MyCustomAddCommentFaiLureState({required this.errorMessage});
}
