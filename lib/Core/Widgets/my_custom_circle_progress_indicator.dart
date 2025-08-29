import 'package:flutter/material.dart';

class MyCustomCircLeProgressIndicator extends StatelessWidget {
  const MyCustomCircLeProgressIndicator({super.key, this.coLor});
  final Color? coLor;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(color: coLor ?? Colors.teal),
    );
  }
}
