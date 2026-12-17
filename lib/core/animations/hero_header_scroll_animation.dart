import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// Drives smooth scroll-based collapse and sticky toolbar reveal for a hero header.
class HeroHeaderScrollController extends ChangeNotifier {
  final ScrollController scrollController;
  final double collapseDistance;
  final double maxOverlap;

  double _rawProgress = 0.0;

  HeroHeaderScrollController({
    required this.scrollController,
    this.collapseDistance = 240.0,
    this.maxOverlap = 24.0,
  }) : assert(collapseDistance > 0, 'collapseDistance must be positive') {
    scrollController.addListener(_syncFromOffset);
    _syncFromOffset();
  }

  /// Curved collapse progress in `[0.0, 1.0]` (`0.0` = expanded, `1.0` = collapsed).
  double get progress => Curves.easeInOutCubic.transform(_rawProgress);

  /// Fraction of the header height remaining (`1.0` -> `0.0`).
  double get heightFactor => (1.0 - progress).clamp(0.0, 1.0);

  /// Gradual header opacity (`1.0` -> `0.0`) so the header fades smoothly.
  double get opacity =>
      (1.0 - Curves.easeInOut.transform(_rawProgress)).clamp(0.0, 1.0);

  /// Interpolated overlap offset for an overlapping body sheet (`maxOverlap` -> `0.0`).
  double get overlapOffset => lerpDouble(maxOverlap, 0.0, progress) ?? 0.0;

  /// Gradual background opacity (`0.0` -> `1.0`) for the sticky toolbar.
  double get toolbarBackgroundOpacity =>
      Curves.easeInOut.transform((_rawProgress * 1.15).clamp(0.0, 1.0));

  /// Smooth toolbar elevation (`0.0` -> `4.0`) when scrolled.
  double get toolbarElevation => lerpDouble(0.0, 4.0, progress) ?? 0.0;

  /// Smoothly reserves [toolbarHeight] below the sticky toolbar as the hero collapses.
  double bodyTopInset(double toolbarHeight) =>
      lerpDouble(0.0, toolbarHeight, progress) ?? 0.0;

  void _syncFromOffset() {
    if (!scrollController.hasClients) return;
    final next = (scrollController.offset / collapseDistance).clamp(0.0, 1.0);
    if ((next - _rawProgress).abs() > 0.0005) {
      _rawProgress = next;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    scrollController.removeListener(_syncFromOffset);
    super.dispose();
  }
}

/// Reusable scroll-collapse wrapper that animates height and opacity without
/// rebuilding [child] on scroll frames.
class HeroHeaderScrollAnimation extends StatelessWidget {
  final HeroHeaderScrollController controller;
  final Widget child;

  const HeroHeaderScrollAnimation({
    super.key,
    required this.controller,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      child: child,
      builder: (context, staticChild) {
        final factor = controller.heightFactor;
        return ClipRect(
          clipBehavior: factor < 1.0 ? Clip.hardEdge : Clip.none,
          child: Align(
            alignment: Alignment.topCenter,
            heightFactor: factor,
            child: Opacity(
              opacity: controller.opacity,
              child: staticChild,
            ),
          ),
        );
      },
    );
  }
}

/// Reusable sticky toolbar container that gradually reveals a solid background
/// and elevation shadow as [controller] collapses on scroll.
class StickyHeroToolbar extends StatelessWidget {
  final HeroHeaderScrollController controller;
  final Color backgroundColor;
  final Color shadowColor;
  final Color expandedForegroundColor;
  final Color collapsedForegroundColor;
  final Widget Function(
    BuildContext context,
    double backgroundOpacity,
    Color foregroundColor,
  ) builder;

  const StickyHeroToolbar({
    super.key,
    required this.controller,
    required this.backgroundColor,
    required this.shadowColor,
    required this.builder,
    this.expandedForegroundColor = Colors.white,
    this.collapsedForegroundColor = Colors.black87,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final bgOpacity = controller.toolbarBackgroundOpacity;
        final fgColor = Color.lerp(
              expandedForegroundColor,
              collapsedForegroundColor,
              bgOpacity,
            ) ??
            expandedForegroundColor;

        return Material(
          color: backgroundColor.withValues(alpha: bgOpacity),
          elevation: controller.toolbarElevation,
          shadowColor: shadowColor.withValues(alpha: 0.16 * bgOpacity),
          child: SafeArea(
            bottom: false,
            child: builder(context, bgOpacity, fgColor),
          ),
        );
      },
    );
  }
}
