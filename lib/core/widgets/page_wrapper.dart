import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:papyrusphotobox/core/widgets/rotating_gradient_background.dart';

class PageWrapper extends StatelessWidget {
  const PageWrapper({
    super.key,
    required this.child,
    this.bodyDecoration,
    this.backgroundColor,
    this.gradientColor,
    this.gradientRange = 0.65,
    this.overlay,
    this.padding,
    this.safeArea = true,
  });

  final Widget child;
  final Decoration? bodyDecoration;
  final Color? backgroundColor;
  final Color? gradientColor;
  final double gradientRange;
  final Widget? overlay;
  final EdgeInsetsGeometry? padding;
  final bool? safeArea;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;

    final body = Padding(
      padding: padding ?? EdgeInsets.zero,
      child: child,
    );

    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Fills the entire screen height with a vertically top-aligned background
            Positioned.fill(
              bottom: null,
              child: SizedBox(
                height: screenHeight,
                child: backgroundColor == null
                    ? const RotatingGradientBackground()
                    : Transform.scale(
                        scale: 2.3,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                backgroundColor!,
                                gradientColor ?? const Color(0xFFDCEBF4),
                              ],
                              stops: [0, gradientRange.clamp(0.01, 1).toDouble()],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                        ),
                      ).animate(
                        onPlay: (controller) => controller.repeat(),
                      ).rotate(
                        alignment: Alignment.center,
                        duration: const Duration(seconds: 16),
                      ),
              ),
            ),
            if (overlay != null) Positioned.fill(child: overlay!),
            safeArea == true ? SafeArea(child: body) : body,
          ],
        ),
      ),
    );
  }
}
