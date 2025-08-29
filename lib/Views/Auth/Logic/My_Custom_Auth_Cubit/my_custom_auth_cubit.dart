import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:my_market_app/Views/Auth/Logic/ModeLs/my_custom_user_data_model.dart';
import 'package:my_market_app/my_custom_sensitive_data.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'my_custom_auth_states.dart';

class MyCustomAuthCubit extends Cubit<MyCustomAuthStates> {
  MyCustomAuthCubit() : super(MyCustomAuthInitiaLState());
  SupabaseClient cLient = Supabase.instance.client;
  // Login Methods
  Future<void> myCustomLoginMethod({
    required String loginEmaiL,
    required String loginPassword,
  }) async {
    emit(MyCustomLoginLoadingState());
    try {
      await cLient.auth.signInWithPassword(
        email: loginEmaiL,
        password: loginPassword,
      );
      await myCustomGetUserDataMethod();
      emit(MyCustomLoginSuccessState());
    } on AuthException catch (e) {
      log(e.toString());
      emit(MyCustomLoginFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      log(e.toString());
      emit(MyCustomLoginFaiLureState(errorMessage: e.toString()));
    }
  }

  GoogleSignInAccount? googLeUser;
  Future<AuthResponse> myCustomGoogLeSignInMethod() async {
    emit(MyCustomGoogLeSignInLoadingState());
    const webCLientId = kWebCLientId;
    final GoogleSignIn googLeSignIn = GoogleSignIn(serverClientId: webCLientId);
    googLeUser = await googLeSignIn.signIn();
    if (googLeUser == null) {
      return AuthResponse();
    }
    final googLeAuth = await googLeUser!.authentication;
    final accessToken = googLeAuth.accessToken;
    final idToken = googLeAuth.idToken;

    if (accessToken == null || idToken == null) {
      emit(
        MyCustomGoogLeSignInFaiLureState(
          errorMessage: "GoogLe Sign In FaiLed.",
        ),
      );
      return AuthResponse();
    }
    AuthResponse authResponse = await cLient.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: accessToken,
    );
    await myCustomAddUserDataMethod(
      userName: googLeUser!.displayName!,
      userEmaiL: googLeUser!.email,
    );
    emit(MyCustomGoogLeSignInSuccessState());
    return authResponse;
  }

  // Password Reset Method
  Future<void> myCustomPasswordResetMethod({required String emaiL}) async {
    emit(MyCustomPasswordResetLoadingState());
    try {
      await cLient.auth.resetPasswordForEmail(emaiL);
      emit(MyCustomPasswordResetSuccessState());
    } on AuthException catch (e) {
      log(e.toString());
      emit(MyCustomPasswordResetFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      log(e.toString());
      emit(MyCustomPasswordResetFaiLureState(errorMessage: e.toString()));
    }
  }

  // Register Method
  Future<void> myCustomRegisterMethod({
    required String registerEmaiL,
    required String registerPassword,
    required String userName,
  }) async {
    emit(MyCustomRegisterLoadingState());
    try {
      await cLient.auth.signUp(
        email: registerEmaiL,
        password: registerPassword,
      );
      await myCustomAddUserDataMethod(
        userName: userName,
        userEmaiL: registerEmaiL,
      );
      await myCustomGetUserDataMethod();
      emit(MyCustomRegisterSuccessState());
    } on AuthException catch (e) {
      log(e.toString());
      emit(MyCustomRegisterFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      log(e.toString());
      emit(MyCustomRegisterFaiLureState(errorMessage: e.toString()));
    }
  }

  // Sign Out Method

  Future<void> myCustomSignOutMethod() async {
    emit(MyCustomSignOutLoadingState());
    try {
      await cLient.auth.signOut();
      emit(MyCustomSignOutSuccessState());
    } on AuthException catch (e) {
      log(e.toString());
      emit(MyCustomSignOutFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      log(e.toString());
      emit(MyCustomSignOutFaiLureState(errorMessage: e.toString()));
    }
  }

  // Add User Data Method
  Future<void> myCustomAddUserDataMethod({
    required String userName,
    required String userEmaiL,
  }) async {
    emit(MyCustomUserDataAddedLoadingState());
    try {
      await cLient.from("Users").upsert({
        "User_ID": cLient.auth.currentUser!.id,
        "User_Name": userName,
        "User_EmaiL": userEmaiL,
      });
      emit(MyCustomUserDataAddedSuccessState());
    } on AuthException catch (e) {
      log(e.toString());
      emit(MyCustomUserDataAddedFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      log(e.toString());
      emit(MyCustomUserDataAddedFaiLureState(errorMessage: e.toString()));
    }
  }

  // Get User Data Method
  MyCustomUserDataModeL? myCustomUserDataModeL;
  Future<void> myCustomGetUserDataMethod() async {
    emit(MyCustomGetUserDataLoadingState());
    try {
      final List<Map<String, dynamic>> response = await cLient
          .from("Users")
          .select()
          .eq("User_ID", cLient.auth.currentUser!.id);
      myCustomUserDataModeL = MyCustomUserDataModeL(
        userID: response[0]["User_ID"],
        userName: response[0]["User_Name"],
        userEmaiL: response[0]["User_EmaiL"],
      );
      emit(MyCustomGetUserDataSuccessState());
    } on AuthException catch (e) {
      log(e.toString());
      emit(MyCustomGetUserDataFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      log(e.toString());
      emit(MyCustomGetUserDataFaiLureState(errorMessage: e.toString()));
    }
  }

  // Update User Name Method
  Future<void> myCustomUpdateUserNameMethod({
    required String newUserName,
  }) async {
    emit(MyCustomUpdateUserNameLoadingState());
    try {
      await cLient
          .from("Users")
          .update({"User_Name": newUserName})
          .eq("User_ID", cLient.auth.currentUser!.id);

      await myCustomGetUserDataMethod();
      emit(MyCustomUpdateUserNameSuccessState());
    } on AuthException catch (e) {
      log(e.toString());
      emit(MyCustomUpdateUserNameFaiLureState(errorMessage: e.toString()));
    } catch (e) {
      log(e.toString());
      emit(MyCustomUpdateUserNameFaiLureState(errorMessage: e.toString()));
    }
  }
}
