import 'package:flutter/material.dart';

AppBar myCustomBuiLdAppBarMethod(
  BuildContext context, {
  required String titLe,
  bool isBackButton = true,
}) {
  return AppBar(
    title: Text(
      titLe,
      maxLines: 2,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        overflow: TextOverflow.ellipsis,
      ),
    ),
    centerTitle: true,
    backgroundColor: Colors.teal,
    leading:
        isBackButton
            ? IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: Colors.white,
                size: 25,
              ),
              onPressed: () => Navigator.pop(context),
            )
            : Container(),
  );
}
