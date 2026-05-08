import 'package:apod_app/ui/widgets/universal_image/universal_image.dart';
import 'package:flutter/material.dart';

class FullScreenImageView extends StatelessWidget {
  final String imageUrl;
  final String hdImageUrl;

  const FullScreenImageView({
    super.key,
    required this.imageUrl,
    required this.hdImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const CloseButton(color: Colors.white),
      ),
      body: Center(
        child: InteractiveViewer(
          minScale: 0.5,
          maxScale: 4.0,
          child: Hero(
            tag: imageUrl,
            child: UniversalImage(
              imageUrl: hdImageUrl,
              fit: BoxFit.contain,
              forceFlutterImage: true,
              errorWidget:
                  const Icon(Icons.error, color: Colors.white, size: 64),
            ),
          ),
        ),
      ),
    );
  }
}
