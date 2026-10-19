import 'package:flutter/widgets.dart';
import 'package:flutter_base_project/core/resources/app_colors.dart';
import 'package:shimmer/shimmer.dart';

/// App-wide shimmer wrapper so every loading skeleton uses the same colors.
class AppShimmer extends StatelessWidget {
  final Widget child;

  const AppShimmer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      child: child,
    );
  }
}
