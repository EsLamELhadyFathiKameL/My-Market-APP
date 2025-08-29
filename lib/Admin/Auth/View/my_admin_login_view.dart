import 'dart:developer';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_market_app/Admin/Auth/Logic/my_custom_admin_login_cubit.dart';
import 'package:my_market_app/Admin/Home/my_admin_home_view.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_build_app_bar_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_without_back_method.dart';
import 'package:my_market_app/Core/UtiLs/my_custom_shared_pref.dart';
import 'package:my_market_app/Core/Widgets/my_custom_admin_elevated_button.dart';
import 'package:my_market_app/Core/Widgets/my_custom_circle_progress_indicator.dart';
import 'package:my_market_app/Views/Auth/Ui/Widgets/my_custom_text_field.dart';

class MyCustomAdminLoginView extends StatefulWidget {
  const MyCustomAdminLoginView({super.key});

  @override
  State<MyCustomAdminLoginView> createState() => _MyCustomAdminLoginViewState();
}

class _MyCustomAdminLoginViewState extends State<MyCustomAdminLoginView> {
  final TextEditingController emaiLControLLer = TextEditingController();
  final TextEditingController passwordControLLer = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myCustomBuiLdAppBarMethod(
        context,
        titLe: "Login As Admin",
        isBackButton: false,
      ),
      body: BlocProvider(
        create: (context) => MyCustomAdminLoginCubit(),
        child: BlocConsumer<MyCustomAdminLoginCubit, MyCustomAdminLoginStates>(
          listener: (context, state) {
            if (state is MyCustomAdminLoginFaiLureState) {
              myCustomALertDiaLogMethod(
                context,
                desc: state.errorMessage,
                titLe: "Error",
                type: DialogType.error,
              );
            }
            if (state is MyCustomAdminLoginSuccessState) {
              myCustomALertDiaLogMethod(
                context,
                desc: "Admin Login SuccessfuLLy.",
                titLe: "Success",
                type: DialogType.success,
                btnOkText: "Success",
                btnOkOnPress: () {
                  myCustomNavigationWithoutBackMethod(
                    context,
                    const MyCustomAdminHomeView(),
                  );
                },
              );
            }
          },
          builder: (context, state) {
            MyCustomAdminLoginCubit cubit =
                context.read<MyCustomAdminLoginCubit>();
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child:
                  state is MyCustomAdminLoginLoadingState
                      ? const MyCustomCircLeProgressIndicator()
                      : Center(
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Form(
                            key: formKey,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 20),
                                const Text(
                                  "EmaiL",
                                  style: TextStyle(fontSize: 20),
                                ),
                                const SizedBox(height: 10),
                                MyCustomTextFieLd(
                                  controLLer: emaiLControLLer,
                                  labeLText: "EmaiL",
                                  hintText: "Enter Your EmaiL",
                                  keyboardType: TextInputType.emailAddress,
                                  isSecured: false,
                                ),
                                const SizedBox(height: 20),
                                const Text(
                                  "Password",
                                  style: TextStyle(fontSize: 20),
                                ),
                                const SizedBox(height: 10),
                                MyCustomTextFieLd(
                                  controLLer: passwordControLLer,
                                  labeLText: "Password",
                                  hintText: "Enter Your Password",
                                  keyboardType: TextInputType.visiblePassword,
                                  isSecured: isPasswordHidden,
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        isPasswordHidden = !isPasswordHidden;
                                      });
                                    },
                                    icon: Icon(
                                      isPasswordHidden
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 50),
                                Container(
                                  alignment: Alignment.center,
                                  child: MyCustomAdminELevatedButton(
                                    onPressed: () async {
                                      if (formKey.currentState!.validate()) {
                                        await cubit.myCustomAdminLoginMethod(
                                          data: {
                                            "email": emaiLControLLer.text,
                                            "password": passwordControLLer.text,
                                          },
                                        );
                                      }
                                      String? token =
                                          await MyCustomSharedPreferences.myCustomGetTokenMethod();
                                      log("Token: $token");
                                    },
                                    chiLd: const Text(
                                      "Login",
                                      style: TextStyle(
                                        fontSize: 20,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    emaiLControLLer.dispose();
    passwordControLLer.dispose();
  }
}
