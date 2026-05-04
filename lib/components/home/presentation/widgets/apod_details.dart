import 'package:flutter/material.dart';

class ApodDetails extends StatelessWidget {
  final String title;
  final String date;
  final String copyright;
  final String explanation;

  const ApodDetails({
    super.key,
    required this.title,
    required this.date,
    required this.copyright,
    required this.explanation,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          '$date ${copyright.isNotEmpty ? "© $copyright" : ""}',
          style: textTheme.titleMedium?.copyWith(color: Colors.grey),
        ),
        const SizedBox(height: 16),
        Text(
          explanation,
          style: textTheme.bodyLarge?.copyWith(height: 1.5),
        ),
      ],
    );
  }
}
