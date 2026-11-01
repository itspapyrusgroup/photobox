import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/widgets/rotating_gradient_background.dart';

class PageWrapper extends StatelessWidget {
  const PageWrapper({
    super.key,
    required this.child,
    this.bodyDecoration,
    this.padding,
    this.safeArea = true,
  });

  final Widget child;
  final Decoration? bodyDecoration;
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
                child: const RotatingGradientBackground(),
              ),
            ),
            safeArea == true ? SafeArea(child: body) : body,
          ],
        ),
      ),
    );
  }
}
