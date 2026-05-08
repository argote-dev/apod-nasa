import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

class UniversalImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;
  final Widget? placeholder;
  final Widget? errorWidget;
  final bool forceFlutterImage;

  const UniversalImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.errorWidget,
    this.forceFlutterImage = false,
  });

  @override
  Widget build(BuildContext context) {
    if (forceFlutterImage) {
      return Image.network(
        imageUrl,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return placeholder ??
              const Center(child: CircularProgressIndicator());
        },
        errorBuilder: (context, error, stackTrace) {
          return errorWidget ?? const Center(child: Icon(Icons.error));
        },
      );
    }

    final String viewID = 'img-${imageUrl.hashCode}';

    // Register the image element
    // Note: In modern Flutter, we use platformViewRegistry from dart:ui_web
    ui_web.platformViewRegistry.registerViewFactory(viewID, (int viewId) {
      final web.HTMLImageElement img = web.HTMLImageElement()
        ..src = imageUrl
        ..loading = 'lazy'
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.objectFit = _getFit(fit);
      return img;
    });

    return HtmlElementView(viewType: viewID);
  }

  String _getFit(BoxFit fit) {
    switch (fit) {
      case BoxFit.cover:
        return 'cover';
      case BoxFit.contain:
        return 'contain';
      case BoxFit.fill:
        return 'fill';
      default:
        return 'contain';
    }
  }
}
