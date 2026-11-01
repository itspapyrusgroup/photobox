import 'package:flutter/material.dart';

/// A widget that smoothly cross-fades between multiple children with implicit animations.
///
/// This widget automatically animates between different child widgets using
/// a fade transition when the [currentIndex] changes.
///
/// ```dart
/// AnimatedMultiCrossFade(
///   currentIndex: _currentStage,
///   children: [
///     LoadingWidget(),
///     ContentWidget(),
///     ErrorWidget(),
///   ],
/// )
/// ```
class AnimatedMultiCrossFade extends StatelessWidget {
  /// The list of widgets to animate between
  ///
  /// Must contain at least one widget and currentIndex must be within bounds
  final List<Widget> children;

  /// The currently visible child index
  ///
  /// When changed, triggers an automatic cross-fade animation
  final int currentIndex;

  /// The duration of the cross-fade animation
  ///
  /// Defaults to 300 milliseconds
  final Duration duration;

  /// The animation curve for both in and out transitions
  ///
  /// Defaults to [Curves.easeInOut]
  final Curve curve;

  /// Creates an animated cross-fade widget that transitions between multiple children
  ///
  /// - [children] must not be empty
  /// - [currentIndex] must be valid for the children list
  AnimatedMultiCrossFade({
    super.key,
    required this.children,
    required this.currentIndex,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.easeInOut,
  })  : assert(children.isNotEmpty, 'Must provide at least one child'),
        assert(currentIndex >= 0 && currentIndex < children.length,
            'currentIndex $currentIndex is out of range (0-${children.length - 1})');

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: duration,
      switchInCurve: curve,
      switchOutCurve: curve,
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      child: _KeyedChildWrapper(
        key: ValueKey<int>(currentIndex),
        child: children[currentIndex],
      ),
    );
  }
}

/// Ensures proper key handling for animated transitions
class _KeyedChildWrapper extends StatelessWidget {
  final Widget child;

  const _KeyedChildWrapper({
    required super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return child;
  }
}
