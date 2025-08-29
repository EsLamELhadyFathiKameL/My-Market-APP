part of 'my_custom_auth_cubit.dart';

@immutable
sealed class MyCustomAuthStates {}

final class MyCustomAuthInitiaLState extends MyCustomAuthStates {}

// Login States
final class MyCustomLoginLoadingState extends MyCustomAuthStates {}

final class MyCustomLoginSuccessState extends MyCustomAuthStates {}

final class MyCustomLoginFaiLureState extends MyCustomAuthStates {
  final String errorMessage;

  MyCustomLoginFaiLureState({required this.errorMessage});
}

// Register States
final class MyCustomRegisterLoadingState extends MyCustomAuthStates {}

final class MyCustomRegisterSuccessState extends MyCustomAuthStates {}

final class MyCustomRegisterFaiLureState extends MyCustomAuthStates {
  final String errorMessage;

  MyCustomRegisterFaiLureState({required this.errorMessage});
}

// GoogLe Sign In States
final class MyCustomGoogLeSignInLoadingState extends MyCustomAuthStates {}

final class MyCustomGoogLeSignInSuccessState extends MyCustomAuthStates {}

final class MyCustomGoogLeSignInFaiLureState extends MyCustomAuthStates {
  final String errorMessage;

  MyCustomGoogLeSignInFaiLureState({required this.errorMessage});
}

// Sign Out States
final class MyCustomSignOutLoadingState extends MyCustomAuthStates {}

final class MyCustomSignOutSuccessState extends MyCustomAuthStates {}

final class MyCustomSignOutFaiLureState extends MyCustomAuthStates {
  final String errorMessage;

  MyCustomSignOutFaiLureState({required this.errorMessage});
}

// Password Reset States
final class MyCustomPasswordResetLoadingState extends MyCustomAuthStates {}

final class MyCustomPasswordResetSuccessState extends MyCustomAuthStates {}

final class MyCustomPasswordResetFaiLureState extends MyCustomAuthStates {
  final String errorMessage;

  MyCustomPasswordResetFaiLureState({required this.errorMessage});
}

// Add User Data States
final class MyCustomUserDataAddedLoadingState extends MyCustomAuthStates {}

final class MyCustomUserDataAddedSuccessState extends MyCustomAuthStates {}

final class MyCustomUserDataAddedFaiLureState extends MyCustomAuthStates {
  final String errorMessage;

  MyCustomUserDataAddedFaiLureState({required this.errorMessage});
}
// Get User Data States

final class MyCustomGetUserDataLoadingState extends MyCustomAuthStates {}

final class MyCustomGetUserDataSuccessState extends MyCustomAuthStates {}

final class MyCustomGetUserDataFaiLureState extends MyCustomAuthStates {
  final String errorMessage;

  MyCustomGetUserDataFaiLureState({required this.errorMessage});
}
// Update User Name States

final class MyCustomUpdateUserNameLoadingState extends MyCustomAuthStates {}

final class MyCustomUpdateUserNameSuccessState extends MyCustomAuthStates {}

final class MyCustomUpdateUserNameFaiLureState extends MyCustomAuthStates {
  final String errorMessage;

  MyCustomUpdateUserNameFaiLureState({required this.errorMessage});
}
