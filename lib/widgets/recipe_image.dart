import 'package:flutter/material.dart';

/// Shows a picture from a URL. If the URL is empty, still loading, or fails,
/// a grey placeholder is shown instead, so the app never shows a red error.
class RecipeImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;

  const RecipeImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      width: width,
      height: height,
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Icon(Icons.restaurant, color: Colors.grey.shade500),
    );

    if (url.isEmpty) return placeholder;

    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        return progress == null ? child : placeholder;
      },
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }
}
