import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/theme_helper.dart'; // Ensure this path is correct.

class ShimmerLine extends StatelessWidget {
  final double? width;
  final double? height;
  final double? borderRadius;

  const ShimmerLine({
    this.width,
    this.height,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: appTheme.grey300,
      highlightColor: appTheme.grey100,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          borderRadius: BorderRadius.circular(borderRadius ?? 0),
        ),
      ),
    );
  }
}

class ShimmerBox extends StatelessWidget {
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  const ShimmerBox({Key? key, this.width, this.height, this.borderRadius}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: appTheme.grey300,
      highlightColor: appTheme.grey100,
      child: Container(
        width: width ?? double.infinity,
        height: height ?? double.infinity,
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          borderRadius: borderRadius ?? BorderRadius.circular(8),
        ),
      ),
    );
  }
}

class ShimmerCircle extends StatelessWidget {
  final double size;

  const ShimmerCircle({required this.size, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: appTheme.grey300,
      highlightColor: appTheme.grey100,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: appTheme.whiteCustom,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
