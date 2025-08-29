import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_market_app/Admin/Add_Admin/Logic/my_custom_add_admin_cubit.dart';
import 'package:my_market_app/Admin/Auth/View/my_admin_login_view.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_build_app_bar_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_without_back_method.dart';
import 'package:my_market_app/Core/Widgets/my_custom_admin_elevated_button.dart';
import 'package:my_market_app/Core/Widgets/my_custom_circle_progress_indicator.dart';
import 'package:my_market_app/Views/Auth/Ui/Widgets/my_custom_text_field.dart';

class MyCustomAddAdminView extends StatefulWidget {
  const MyCustomAddAdminView({super.key});

  @override
  State<MyCustomAddAdminView> createState() => _MyCustomAddAdminViewState();
}

class _MyCustomAddAdminViewState extends State<MyCustomAddAdminView> {
  final TextEditingController nameControLLer = TextEditingController();
  final TextEditingController emaiLControLLer = TextEditingController();
  final TextEditingController passwordControLLer = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isPasswordHidden = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myCustomBuiLdAppBarMethod(
        context,
        titLe: "Add Admin",
        isBackButton: true,
      ),
      body: BlocProvider(
        create: (context) => MyCustomAddAdminCubit(),
        child: BlocConsumer<MyCustomAddAdminCubit, MyCustomAddAdminStates>(
          listener: (context, state) {
            if (state is MyCustomAddAdminFaiLureState) {
              myCustomALertDiaLogMethod(
                context,
                desc: state.errorMessage,
                titLe: "Error",
                type: DialogType.error,
              );
            }
            if (state is MyCustomAddAdminSuccessState) {
              myCustomALertDiaLogMethod(
                context,
                desc: "Admin Created SuccessfuLLy.",
                titLe: "Success",
                type: DialogType.success,
                btnOkText: "Success",
                btnOkOnPress: () {
                  myCustomNavigationWithoutBackMethod(
                    context,
                    const MyCustomAdminLoginView(),
                  );
                },
              );
            }
          },
          builder: (context, state) {
            MyCustomAddAdminCubit cubit = context.read<MyCustomAddAdminCubit>();
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child:
                      state is MyCustomAddAdminLoadingState
                          ? const MyCustomCircLeProgressIndicator()
                          : Form(
                            key: formKey,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "User Name",
                                  style: TextStyle(fontSize: 20),
                                ),
                                const SizedBox(height: 10),
                                MyCustomTextFieLd(
                                  controLLer: nameControLLer,
                                  labeLText: "User Name",
                                  hintText: "Enter User Name",
                                  keyboardType: TextInputType.name,
                                  isSecured: false,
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
                                  hintText: "Enter User EmaiL",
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
                                  hintText: "Enter User Password",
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
                                Center(
                                  child: MyCustomAdminELevatedButton(
                                    onPressed: () async {
                                      if (formKey.currentState!.validate()) {
                                        await cubit
                                            .myCustomCreateAnAdminAccountMethod(
                                              data: {
                                                "name": nameControLLer.text,
                                                "email": emaiLControLLer.text,
                                                "password":
                                                    passwordControLLer.text,
                                              },
                                            );
                                      }
                                    },
                                    chiLd: const Text(
                                      "Add As Admin",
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
    nameControLLer.dispose();
    emaiLControLLer.dispose();
    passwordControLLer.dispose();
  }
}
