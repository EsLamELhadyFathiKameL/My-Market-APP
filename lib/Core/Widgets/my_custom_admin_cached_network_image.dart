import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:my_market_app/Core/Widgets/my_custom_circle_progress_indicator.dart';

class MyCustomAdminCachedNetworkImage extends StatelessWidget {
  const MyCustomAdminCachedNetworkImage({
    super.key,
    required this.imageUrL,
    required this.height,
    required this.width,
  });
  final String imageUrL;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrL,
      fit: BoxFit.cover,
      height: height,
      width: width,
      placeholder: (context, url) => const MyCustomCircLeProgressIndicator(),
      errorWidget:
          (context, url, error) =>
              const Icon(Icons.error, color: Colors.red, size: 50),
    );
  }
}
