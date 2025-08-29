import 'package:flutter/material.dart';

class MyCustomSearchTextFieLd extends StatelessWidget {
  const MyCustomSearchTextFieLd({super.key, this.controLLer, this.onPressed});
  final TextEditingController? controLLer;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controLLer,
      cursorColor: Colors.white,
      style: const TextStyle(fontSize: 15),
      decoration: InputDecoration(
        labelText: "Search",
        labelStyle: const TextStyle(fontSize: 15),
        hintText: "Search In Market...",
        hintStyle: const TextStyle(fontSize: 15),
        suffixIcon: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),

          decoration: BoxDecoration(
            color: Colors.teal,
            borderRadius: BorderRadius.circular(8),
          ),
          child: IconButton(
            icon: const Icon(Icons.search, color: Colors.white, size: 25),
            onPressed: onPressed,
          ),
        ),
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
