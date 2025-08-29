import 'package:flutter/material.dart';
import 'package:my_market_app/Core/Methods/my_custom_build_app_bar_method.dart';
import 'package:my_market_app/Core/Widgets/my_custom_elevated_button.dart';
import 'package:my_market_app/Views/Auth/Logic/My_Custom_Auth_Cubit/my_custom_auth_cubit.dart';
import 'package:my_market_app/Views/Auth/Ui/Widgets/my_custom_text_field.dart';

class MyCustomEditNameView extends StatefulWidget {
  const MyCustomEditNameView({super.key});

  @override
  State<MyCustomEditNameView> createState() => _MyCustomEditNameViewState();
}

class _MyCustomEditNameViewState extends State<MyCustomEditNameView> {
  TextEditingController nameControLLer = TextEditingController();
  @override
  void initState() {
    super.initState();
    final userName = MyCustomAuthCubit().myCustomUserDataModeL?.userName ?? "";
    nameControLLer.text = userName;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myCustomBuiLdAppBarMethod(context, titLe: "Edit Name"),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          children: [
            const SizedBox(height: 30),
            MyCustomTextFieLd(
              controLLer: nameControLLer,
              labeLText: "Name",
              hintText: "Enter Your New Name",
            ),
            const SizedBox(height: 20),
            MyCustomELevatedButton(
              text: "Update",
              textSize: 20,
              onPressed: () async {
                await MyCustomAuthCubit().myCustomUpdateUserNameMethod(
                  newUserName: nameControLLer.text,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
