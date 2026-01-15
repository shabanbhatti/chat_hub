import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerLoading extends StatelessWidget {
  final double? height;
  final double? width;
  final BorderRadius? borderRadius;
  final Widget child;
  const ShimmerLoading({
    super.key,
    this.height,
    required this.child,
    this.width,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey,

      highlightColor: Colors.white,
      child: child,
    );
  }
}
