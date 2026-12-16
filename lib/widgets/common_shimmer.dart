
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CommonShimmer extends StatelessWidget {
  final int itemCount;
  final double spacing;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final bool shrinkWrap;

  const CommonShimmer({
    super.key,
    this.itemCount = 6,
    this.spacing = 12,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = 14,
    this.shrinkWrap = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    final baseColor = isDark
        ? Colors.grey.shade800
        : Colors.grey.shade300;

    final highlightColor = isDark
        ? Colors.grey.shade700
        : Colors.grey.shade100;

    final shimmer = Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: ListView.separated(
        shrinkWrap: shrinkWrap,
        padding: padding,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: itemCount,
          separatorBuilder: (_, _) => Divider(
            height: 1,
            thickness: 1,
            color: Theme.of(context)
                .colorScheme
                .outline
                .withValues(alpha: 0.15),
          ),
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: spacing),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  const SizedBox(width: 14),

                  // Text placeholders (3 staggered lines)
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final w = constraints.maxWidth.isFinite
                            ? constraints.maxWidth
                            : 200.0;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 12,
                              width:double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              height: 10,
                              width: w * 0.68,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              height: 10,
                              width: w * 0.78,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 14),

                ],
              ),
            );
          },
        ),
      );

    return shrinkWrap ? shimmer : SizedBox.expand(child: shimmer);
  }
}
