import 'package:apod_app/components/home/domain/model/apod.dart';
import 'package:apod_app/components/home/presentation/widgets/apod_details.dart';
import 'package:apod_app/components/home/presentation/widgets/apod_media.dart';
import 'package:flutter/material.dart';

class ApodContentView extends StatelessWidget {
  final Apod apod;

  const ApodContentView({super.key, required this.apod});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 800) {
          return _LargeLayout(apod: apod);
        } else {
          return _SmallLayout(apod: apod);
        }
      },
    );
  }
}

class _LargeLayout extends StatelessWidget {
  final Apod apod;
  const _LargeLayout({required this.apod});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: ApodMedia(
            imageUrl: apod.imageUrl,
            mediaType: apod.mediaType,
          ),
        ),
        Expanded(
          flex: 1,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: ApodDetails(
              title: apod.title,
              date: apod.date,
              copyright: apod.copyright,
              explanation: apod.explanation,
            ),
          ),
        ),
      ],
    );
  }
}

class _SmallLayout extends StatelessWidget {
  final Apod apod;
  const _SmallLayout({required this.apod});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ApodMedia(
            imageUrl: apod.imageUrl,
            mediaType: apod.mediaType,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ApodDetails(
              title: apod.title,
              date: apod.date,
              copyright: apod.copyright,
              explanation: apod.explanation,
            ),
          ),
        ],
      ),
    );
  }
}
