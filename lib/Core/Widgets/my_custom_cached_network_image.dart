import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:my_market_app/Core/Widgets/my_custom_circle_progress_indicator.dart';

class MyCustomCachedNetworkImage extends StatelessWidget {
  const MyCustomCachedNetworkImage({super.key, required this.imageUrL});
  final String imageUrL;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrL,
      fit: BoxFit.cover,
      height: 250,
      width: double.infinity,
      placeholder: (context, url) => const MyCustomCircLeProgressIndicator(),
      errorWidget:
          (context, url, error) =>
              const Icon(Icons.error, color: Colors.red, size: 50),
    );
  }
}
