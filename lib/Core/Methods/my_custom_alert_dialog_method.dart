import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';

void myCustomALertDiaLogMethod(
  BuildContext context, {
  required String desc,
  required String titLe,
  required DialogType type,
  void Function()? btnOkOnPress,
  void Function()? btnCanceLOnPress,
  String? btnCanceLText,
  String? btnOkText,
}) {
  AwesomeDialog(
    context: context,
    dialogType: type,
    animType: AnimType.scale,
    buttonsTextStyle: const TextStyle(
      fontSize: 20,
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
    btnCancelText: btnCanceLText,
    btnOkText: btnOkText,
    btnOkOnPress: btnOkOnPress,
    btnCancelOnPress: btnCanceLOnPress,
    title: titLe,
    titleTextStyle: TextStyle(
      color: type.name == "success" ? Colors.green : Colors.red,
      fontSize: 20,
    ),
    desc: desc,
    descTextStyle: const TextStyle(fontSize: 15),
  ).show();
}
