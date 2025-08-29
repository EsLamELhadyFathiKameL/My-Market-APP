import 'package:flutter/material.dart';
import 'package:my_market_app/Views/Auth/Ui/Widgets/my_custom_arrow_button.dart';

class MyCustomRowWithArrow extends StatelessWidget {
  const MyCustomRowWithArrow({super.key, required this.text, this.onPressed});
  final String text;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: const TextStyle(fontSize: 20)),
        MyCustomArrowButton(onPressed: onPressed),
      ],
    );
  }
}
