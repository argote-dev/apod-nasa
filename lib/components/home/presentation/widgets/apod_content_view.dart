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
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: ApodMedia(
                url: apod.url,
                hdUrl: apod.hdUrl,
                mediaType: apod.mediaType,
              ),
            ),
            Expanded(
              flex: 2,
              child: Scrollbar(
                thumbVisibility: true,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(32.0),
                  child: ApodDetails(
                    title: apod.title,
                    date: apod.date,
                    copyright: apod.copyright,
                    explanation: apod.explanation,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallLayout extends StatelessWidget {
  final Apod apod;
  const _SmallLayout({required this.apod});

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ApodMedia(
              url: apod.url,
              hdUrl: apod.hdUrl,
              mediaType: apod.mediaType,
            ),
            Padding(

              padding: const EdgeInsets.all(20.0),
              child: ApodDetails(
                title: apod.title,
                date: apod.date,
                copyright: apod.copyright,
                explanation: apod.explanation,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
