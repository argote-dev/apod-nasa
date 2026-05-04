import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class HomeShimmerView extends StatelessWidget {
  const HomeShimmerView({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 800) {
          return _LargeShimmerLayout();
        } else {
          return _SmallShimmerLayout();
        }
      },
    );
  }
}

class _LargeShimmerLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: ShimmerBox(height: double.infinity),
        ),
        Expanded(
          flex: 1,
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: _ShimmerDetails(),
          ),
        ),
      ],
    );
  }
}

class _SmallShimmerLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ShimmerBox(height: 300),
          Padding(
            padding: EdgeInsets.all(16.0),
            child: _ShimmerDetails(),
          ),
        ],
      ),
    );
  }
}

class _ShimmerDetails extends StatelessWidget {
  const _ShimmerDetails();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShimmerBox(height: 32, width: 250),
        SizedBox(height: 12),
        ShimmerBox(height: 20, width: 150),
        SizedBox(height: 24),
        ShimmerBox(height: 16, width: double.infinity),
        SizedBox(height: 8),
        ShimmerBox(height: 16, width: double.infinity),
        SizedBox(height: 8),
        ShimmerBox(height: 16, width: double.infinity),
        SizedBox(height: 8),
        ShimmerBox(height: 16, width: 200),
      ],
    );
  }
}

class ShimmerBox extends StatelessWidget {
  final double height;
  final double width;

  const ShimmerBox({
    super.key,
    required this.height,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[800]!,
      highlightColor: Colors.grey[700]!,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
