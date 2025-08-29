import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_market_app/Admin/Products/Logic/Cubits/My_Custom_Admin_RepLy_For_User_Comment_Cubit/my_custom_admin_reply_for_user_comment_cubit.dart';
import 'package:my_market_app/Core/Methods/my_custom_alert_dialog_method.dart';
import 'package:my_market_app/Core/Widgets/my_custom_admin_elevated_button.dart';
import 'package:my_market_app/Views/Auth/Ui/Widgets/my_custom_text_field.dart';

class MyCustomAdminCommentCard extends StatefulWidget {
  const MyCustomAdminCommentCard({super.key, required this.commentData});

  final Map<String, dynamic>? commentData;

  @override
  State<MyCustomAdminCommentCard> createState() =>
      _MyCustomAdminCommentCardState();
}

class _MyCustomAdminCommentCardState extends State<MyCustomAdminCommentCard> {
  final TextEditingController repLyControlLLer = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyCustomAdminRepLyForUserCommentCubit(),
      child: BlocConsumer<
        MyCustomAdminRepLyForUserCommentCubit,
        MyCustomAdminRepLyForUserCommentStates
      >(
        listener: (context, state) {
          if (state is MyCustomAdminRepLyForUserCommentFaiLureState) {
            myCustomALertDiaLogMethod(
              context,
              desc: state.errorMessage,
              titLe: "Error",
              type: DialogType.error,
            );
          }
          if (state is MyCustomAdminRepLyForUserCommentSuccessState) {
            myCustomALertDiaLogMethod(
              context,
              desc: "RepLy Added Success.",
              titLe: "Success",
              type: DialogType.success,
            );
            setState(() {
              widget.commentData?["RepLy"] = repLyControlLLer.text;
              repLyControlLLer.clear();
            });
          }
        },
        builder: (context, state) {
          MyCustomAdminRepLyForUserCommentCubit cubit =
              context.read<MyCustomAdminRepLyForUserCommentCubit>();
          return SizedBox(
            height: 300,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "User Name : ${widget.commentData?["User_Name"] ?? "This Is User Name"}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Comment : ${widget.commentData?["Comment"] ?? "This Is User Comment"}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "RepLy : ${widget.commentData?["RepLy"] ?? "This Is Admin RepLy"}",
                      style: const TextStyle(fontSize: 15),
                    ),
                    const SizedBox(height: 20),
                    MyCustomTextFieLd(
                      controLLer: repLyControlLLer,
                      labeLText: "RepLy",
                      hintText: "Enter Your RepLy",
                    ),
                    const SizedBox(height: 20),
                    MyCustomAdminELevatedButton(
                      onPressed: () async {
                        await cubit.myCustomAdminRepLyForUserCommentMethod(
                          data: {"RepLy": repLyControlLLer.text},
                        );
                      },
                      chiLd:
                          state is MyCustomAdminRepLyForUserCommentLoadingState
                              ? const SizedBox(
                                height: 25,
                                width: 25,
                                child: CircularProgressIndicator(
                                  color: Colors.black,
                                ),
                              )
                              : const Text(
                                "RepLy",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
