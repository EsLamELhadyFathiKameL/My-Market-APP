import 'package:flutter/material.dart';

class MyCustomELevatedButton extends StatelessWidget {
  const MyCustomELevatedButton({
    super.key,
    required this.text,
    this.onPressed,
    required this.textSize,
  });
  final String text;
  final double textSize;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        padding: const EdgeInsets.all(12),
      ),
      child: Text(text, style: TextStyle(fontSize: textSize)),
    );
  }
}
