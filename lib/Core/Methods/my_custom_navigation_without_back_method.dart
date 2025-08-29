import 'package:flutter/material.dart';

Future<dynamic> myCustomNavigationWithoutBackMethod(
  BuildContext context,
  Widget view,
) {
  return Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => view),
  );
}
