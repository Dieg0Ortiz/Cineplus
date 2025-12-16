import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerLoading extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const ShimmerLoading({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Shimmer.fromColors(
      baseColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
      highlightColor: isDark ? Colors.grey[700]! : Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

class MovieCardShimmer extends StatelessWidget {
  const MovieCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShimmerLoading(width: 140, height: 210),
        SizedBox(height: 8),
        ShimmerLoading(width: 120, height: 14),
        SizedBox(height: 4),
        ShimmerLoading(width: 80, height: 12),
      ],
    );
  }
}

class MovieGridShimmer extends StatelessWidget {
  final int count;

  const MovieGridShimmer({super.key, this.count = 6});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: count,
      itemBuilder: (context, index) => const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: ShimmerLoading(width: double.infinity, height: 200)),
          SizedBox(height: 8),
          ShimmerLoading(width: 120, height: 14),
          SizedBox(height: 4),
          ShimmerLoading(width: 80, height: 12),
        ],
      ),
    );
  }
}

class CastCardShimmer extends StatelessWidget {
  const CastCardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        ShimmerLoading(width: 80, height: 80, borderRadius: 40),
        SizedBox(height: 8),
        ShimmerLoading(width: 70, height: 12),
        SizedBox(height: 4),
        ShimmerLoading(width: 50, height: 10),
      ],
    );
  }
}
