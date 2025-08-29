import 'package:flutter/material.dart';

Future<dynamic> myCustomNavigationMethod(BuildContext context, Widget view) {
  return Navigator.push(context, MaterialPageRoute(builder: (context) => view));
}
