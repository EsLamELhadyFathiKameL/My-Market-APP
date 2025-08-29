import 'package:flutter/material.dart';

class MyCustomAdminELevatedButton extends StatelessWidget {
  const MyCustomAdminELevatedButton({
    super.key,
    this.onPressed,
    this.height,
    this.width,
    required this.chiLd,
  });
  final Widget chiLd;
  final Function()? onPressed;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          padding: const EdgeInsets.all(12),
        ),
        child: chiLd,
      ),
    );
  }
}
