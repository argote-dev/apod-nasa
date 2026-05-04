import 'package:apod_app/components/home/presentation/widgets/home_shimmer_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ApodMedia extends StatelessWidget {
  final String imageUrl;
  final String mediaType;

  const ApodMedia({
    super.key,
    required this.imageUrl,
    required this.mediaType,
  });

  @override
  Widget build(BuildContext context) {
    if (mediaType == 'video') {
      return AspectRatio(
        aspectRatio: 16 / 9,
        child: Container(
          color: Colors.black,
          child: const Center(
            child: Text(
              'Video content available at NASA APOD',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      );
    }

    if (imageUrl.isEmpty) {
      return const AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(
          child: Icon(Icons.image_not_supported, size: 64),
        ),
      );
    }

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: GestureDetector(
        onTap: () => context.push('/image?url=$imageUrl'),
        child: Hero(
          tag: imageUrl,
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const Center(child: Icon(Icons.error, size: 64)),
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const ShimmerBox(height: double.infinity);
            },
          ),
        ),
      ),
    );
  }
}
