import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_method.dart';
import 'package:my_market_app/Core/Methods/my_custom_navigation_without_back_method.dart';
import 'package:my_market_app/Core/Widgets/my_custom_circle_progress_indicator.dart';
import 'package:my_market_app/Views/Auth/Logic/ModeLs/my_custom_user_data_model.dart';
import 'package:my_market_app/Views/Auth/Logic/My_Custom_Auth_Cubit/my_custom_auth_cubit.dart';
import 'package:my_market_app/Views/Auth/Ui/my_login_view.dart';
import 'package:my_market_app/Views/Home/Ui/Widgets/my_custom_button.dart';
import 'package:my_market_app/Views/Home/Ui/my_edit_name_view.dart';
import 'package:my_market_app/Views/Home/Ui/my_orders_view.dart';

class MyCustomProfiLeView extends StatelessWidget {
  const MyCustomProfiLeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyCustomAuthCubit()..myCustomGetUserDataMethod(),
      child: BlocConsumer<MyCustomAuthCubit, MyCustomAuthStates>(
        listener: (context, state) {
          if (state is MyCustomSignOutFaiLureState) {
            myCustomALertDiaLogMethod(
              context,
              desc: state.errorMessage,
              titLe: "Error",
              type: DialogType.error,
            );
          }
          if (state is MyCustomSignOutSuccessState) {
            myCustomALertDiaLogMethod(
              context,
              desc: "SignOut SuccessfuLLy.",
              titLe: "Success",
              type: DialogType.success,
              btnOkText: "Success",
              btnOkOnPress: () {
                myCustomNavigationWithoutBackMethod(
                  context,
                  const MyCustomLoginView(),
                );
              },
            );
          }
        },
        builder: (context, state) {
          MyCustomUserDataModeL? userData =
              BlocProvider.of<MyCustomAuthCubit>(context).myCustomUserDataModeL;
          return state is MyCustomSignOutLoadingState ||
                  state is MyCustomGetUserDataLoadingState
              ? const MyCustomCircLeProgressIndicator()
              : Center(
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.65,
                  child: Card(
                    color: Colors.white,
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 8,
                        right: 8,
                        top: 20,
                      ),
                      child: Column(
                        children: [
                          const CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.teal,
                            child: Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 65,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            userData?.userName ?? "User Name",
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            userData?.userEmaiL ?? "User EmaiL",
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 30),
                          MyCustomButton(
                            onTap:
                                () => myCustomNavigationMethod(
                                  context,
                                  const MyCustomEditNameView(),
                                ),
                            icon: Icons.person,
                            text: "Edit Name",
                          ),
                          const SizedBox(height: 15),
                          MyCustomButton(
                            onTap:
                                () => myCustomNavigationMethod(
                                  context,
                                  const MyCustomOrdersView(),
                                ),
                            icon: Icons.shopping_basket,
                            text: "My Orders",
                          ),
                          const SizedBox(height: 15),
                          MyCustomButton(
                            onTap: () async {
                              await BlocProvider.of<MyCustomAuthCubit>(
                                context,
                              ).myCustomSignOutMethod();
                            },
                            icon: Icons.logout,
                            text: "Logout",
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
        },
      ),
    );
  }
}
