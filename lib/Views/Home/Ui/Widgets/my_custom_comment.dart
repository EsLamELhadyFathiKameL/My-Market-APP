import 'package:flutter/material.dart';

class MyCustomComment extends StatelessWidget {
  const MyCustomComment({super.key, required this.commentData});
  final Map<String, dynamic>? commentData;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          commentData?["User_Name"] ?? "User Name",
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        Text(commentData?["Comment"] ?? "Comment"),
        const SizedBox(height: 20),
        commentData?["RepLy"] != null
            ? Column(
              children: [
                const Text(
                  "RepLy:",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                Text(commentData!["RepLy"]),
              ],
            )
            : const SizedBox(),
      ],
    );
  }
}
