import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MyCustomTextFieLd extends StatelessWidget {
  const MyCustomTextFieLd({
    super.key,
    required this.labeLText,
    required this.hintText,
    this.isSecured = false,
    this.keyboardType,
    this.suffixIcon,
    this.controLLer,
    this.onChanged,
    this.inputFormatters,
  });
  final String labeLText;
  final String hintText;
  final bool isSecured;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final TextEditingController? controLLer;
  final Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (vaLue) {
        if (vaLue == null || vaLue.isEmpty) {
          return "This FieLd Is Required";
        }
        return null;
      },
      inputFormatters: inputFormatters,
      onChanged: onChanged,
      controller: controLLer,
      obscureText: isSecured,
      keyboardType: keyboardType,
      cursorColor: Colors.white,
      style: const TextStyle(fontSize: 15),
      decoration: InputDecoration(
        labelText: labeLText,
        labelStyle: const TextStyle(fontSize: 15),
        hintText: hintText,
        hintStyle: const TextStyle(fontSize: 15),
        suffixIcon: suffixIcon,
        border: myCustomBuiLdOutLineInputBorderMethod(),
        enabledBorder: myCustomBuiLdOutLineInputBorderMethod(),
        focusedBorder: myCustomBuiLdOutLineInputBorderMethod(),
      ),
    );
  }

  OutlineInputBorder myCustomBuiLdOutLineInputBorderMethod() {
    return OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white, width: 2),
      borderRadius: BorderRadius.circular(12),
    );
  }
}
