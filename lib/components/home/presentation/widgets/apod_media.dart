import 'package:apod_app/components/home/presentation/widgets/home_shimmer_view.dart';
import 'package:apod_app/ui/widgets/universal_image/universal_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ApodMedia extends StatelessWidget {
  final String url;
  final String? hdUrl;
  final String mediaType;

  const ApodMedia({
    super.key,
    required this.url,
    this.hdUrl,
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

    if (url.isEmpty) {
      return const AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(
          child: Icon(Icons.image_not_supported, size: 64),
        ),
      );
    }

    final fullScreenUrl = hdUrl ?? url;

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: GestureDetector(
        onTap: () => context.push('/image?url=$url&hdUrl=$fullScreenUrl'),
        child: Hero(
          tag: url,
          child: UniversalImage(
            imageUrl: url,
            fit: BoxFit.cover,
            errorWidget: const Center(child: Icon(Icons.error, size: 64)),
            placeholder: const ShimmerBox(height: double.infinity),
          ),
        ),
      ),
    );
  }
}
