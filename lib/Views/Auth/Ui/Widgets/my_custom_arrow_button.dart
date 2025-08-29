import 'package:flutter/material.dart';

class MyCustomArrowButton extends StatelessWidget {
  const MyCustomArrowButton({super.key, this.onPressed});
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
      child: const Icon(Icons.arrow_forward, size: 25),
    );
  }
}
