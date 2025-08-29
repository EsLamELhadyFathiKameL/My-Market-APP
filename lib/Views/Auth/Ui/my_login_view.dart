import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_method.dart';
import 'package:my_market_app/Core/Widgets/my_custom_circle_progress_indicator.dart';
import 'package:my_market_app/Views/Auth/Logic/My_Custom_Auth_Cubit/my_custom_auth_cubit.dart';
import 'package:my_market_app/Views/Auth/Ui/Widgets/my_custom_row_with_arrow.dart';
import 'package:my_market_app/Views/Auth/Ui/Widgets/my_custom_text_field.dart';
import 'package:my_market_app/Views/Auth/Ui/my_forgot_password_view.dart';
import 'package:my_market_app/Views/Auth/Ui/my_register_view.dart';
import 'package:my_market_app/Views/Nav_Bar/Ui/my_main_home_view.dart';

class MyCustomLoginView extends StatefulWidget {
  const MyCustomLoginView({super.key});

  @override
  State<MyCustomLoginView> createState() => _MyCustomLoginViewState();
}

class _MyCustomLoginViewState extends State<MyCustomLoginView> {
  final TextEditingController emaiLControLLer = TextEditingController();
  final TextEditingController passwordControLLer = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MyCustomAuthCubit, MyCustomAuthStates>(
      listener: (context, state) {
        if (state is MyCustomLoginFaiLureState) {
          myCustomALertDiaLogMethod(
            context,
            desc: state.errorMessage,
            titLe: "Error",
            type: DialogType.error,
          );
        }
        if (state is MyCustomLoginSuccessState ||
            state is MyCustomGoogLeSignInSuccessState) {
          myCustomALertDiaLogMethod(
            context,
            desc: "Login SuccessfuLLy.",
            titLe: "Success",
            type: DialogType.success,
            btnOkText: "Success",
            btnOkOnPress: () {
              myCustomNavigationMethod(context, const MyCustomMainHomeView());
            },
          );
        }
      },
      builder: (context, state) {
        return SafeArea(
          child:
              state is MyCustomLoginLoadingState
                  ? const MyCustomCircLeProgressIndicator()
                  : Scaffold(
                    body: Center(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Form(
                            key: formKey,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 20),
                                Center(
                                  child: Container(
                                    height: 80,
                                    width: 80,
                                    decoration: BoxDecoration(
                                      color: Colors.grey,
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    alignment: Alignment.center,
                                    child: const Icon(
                                      Icons.shopping_cart,
                                      size: 60,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                const Text(
                                  "WeLcome To Our Market",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                const Text(
                                  "Login To Continue Using The APP",
                                  style: TextStyle(fontSize: 15),
                                ),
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
                                const SizedBox(height: 5),
                                GestureDetector(
                                  onTap: () {
                                    myCustomNavigationMethod(
                                      context,
                                      const MyCustomForgotPasswordView(),
                                    );
                                  },
                                  child: Container(
                                    alignment: Alignment.centerRight,
                                    child: const Text(
                                      "Forgot Password?",
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.teal,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                MyCustomRowWithArrow(
                                  text: "Login",
                                  onPressed: () async {
                                    if (formKey.currentState!.validate()) {
                                      if (emaiLControLLer.text.isNotEmpty &&
                                          passwordControLLer.text.isNotEmpty) {
                                        await BlocProvider.of<
                                          MyCustomAuthCubit
                                        >(context).myCustomLoginMethod(
                                          loginEmaiL: emaiLControLLer.text,
                                          loginPassword:
                                              passwordControLLer.text,
                                        );
                                      } else {
                                        myCustomALertDiaLogMethod(
                                          context,
                                          desc:
                                              "PLease Enter Your EmaiL & Password First.",
                                          titLe: "Error",
                                          type: DialogType.error,
                                        );
                                      }
                                    }
                                  },
                                ),
                                const SizedBox(height: 10),
                                MyCustomRowWithArrow(
                                  text: "Login With GoogLe",
                                  onPressed: () async {
                                    await BlocProvider.of<MyCustomAuthCubit>(
                                      context,
                                    ).myCustomGoogLeSignInMethod();
                                  },
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      "Don't Have An Account?",
                                      style: TextStyle(fontSize: 15),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        myCustomNavigationMethod(
                                          context,
                                          const MyCustomRegisterView(),
                                        );
                                      },
                                      child: const Text(
                                        "Sign Up",
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: Colors.teal,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
        );
      },
    );
  }

  @override
  void dispose() {
    super.dispose();
    emaiLControLLer.dispose();
    passwordControLLer.dispose();
  }
}
