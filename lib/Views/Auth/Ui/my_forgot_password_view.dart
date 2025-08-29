import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/Widgets/my_custom_circle_progress_indicator.dart';
import 'package:my_market_app/Core/Widgets/my_custom_elevated_button.dart';
import 'package:my_market_app/Views/Auth/Logic/My_Custom_Auth_Cubit/my_custom_auth_cubit.dart';
import 'package:my_market_app/Views/Auth/Ui/Widgets/my_custom_text_field.dart';

class MyCustomForgotPasswordView extends StatefulWidget {
  const MyCustomForgotPasswordView({super.key});

  @override
  State<MyCustomForgotPasswordView> createState() =>
      _MyCustomForgotPasswordViewState();
}

class _MyCustomForgotPasswordViewState
    extends State<MyCustomForgotPasswordView> {
  final formKey = GlobalKey<FormState>();

  final TextEditingController emaiLControLLer = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MyCustomAuthCubit, MyCustomAuthStates>(
      listener: (context, state) {
        if (state is MyCustomPasswordResetFaiLureState) {
          myCustomALertDiaLogMethod(
            context,
            desc: state.errorMessage,
            titLe: "Error",
            type: DialogType.error,
          );
        }
        if (state is MyCustomPasswordResetSuccessState) {
          myCustomALertDiaLogMethod(
            context,
            desc: "Password Reset EmaiL Sent SuccessfuLLy.",
            titLe: "Success",
            type: DialogType.success,
            btnOkText: "Success",
            btnOkOnPress: () {
              Navigator.pop(context);
            },
          );
        }
      },
      builder: (context, state) {
        return SafeArea(
          child:
              state is MyCustomPasswordResetLoadingState
                  ? const MyCustomCircLeProgressIndicator()
                  : Scaffold(
                    body: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Form(
                        key: formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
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
                              "PLease Enter Your EmaiL \n To Reset Your Password",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 20),
                            MyCustomTextFieLd(
                              controLLer: emaiLControLLer,
                              labeLText: "EmaiL",
                              hintText: "Enter Your EmaiL",
                              keyboardType: TextInputType.emailAddress,
                              isSecured: false,
                            ),
                            const SizedBox(height: 20),
                            MyCustomELevatedButton(
                              text: "Submit",
                              textSize: 15,
                              onPressed: () async {
                                if (formKey.currentState!.validate()) {
                                  await BlocProvider.of<MyCustomAuthCubit>(
                                    context,
                                  ).myCustomPasswordResetMethod(
                                    emaiL: emaiLControLLer.text,
                                  );
                                }
                              },
                            ),
                          ],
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
  }
}
