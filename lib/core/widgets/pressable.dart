import 'package:flutter/material.dart';
import 'package:hit_slop/hit_slop.dart';

/// A widget that wraps its child with gesture detection, allowing tap interactions
/// with customizable hit slop (expanded tap area).
///
/// The Pressable widget provides a convenient way to make any widget tappable while
/// offering control over the hit detection area. When [slop] is specified, it uses
/// [HitSlopBuilder] to create an expanded touch target. Otherwise, it uses a standard
/// [GestureDetector] widget.
///
/// Example usage:
/// ```dart
/// Pressable(
///   onTap: () => print('Item pressed'),
///   slop: const EdgeInsets.all(20),
///   child: const Text('Press me'),
/// )
/// ```
class Pressable extends StatelessWidget {
  /// Creates a Pressable widget.
  ///
  /// The [child] parameter is required and represents the widget to be made pressable.
  ///
  /// The [onTap] callback will be triggered when the user taps on the widget.
  ///
  /// The [slop] parameter defines the extra space around the child that should respond
  /// to touch events. When null, the default [GestureDetector] hit test behavior will be used.
  const Pressable({
    super.key,
    this.onTap,
    this.slop,
    required this.child,
  });

  /// Optional callback invoked when the widget is tapped.
  final void Function()? onTap;

  /// The extra space around the child that responds to touch events.
  ///
  /// When non-null, this uses the [HitSlopBuilder] widget to expand the touch area.
  /// When null, the default [GestureDetector] touch target will be used.
  final EdgeInsets? slop;

  /// The displayed widget.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: child,
      ),
    );

    // if (slop == null) {
    // }

    // return HitSlopBuilder(
    //   // The key is used to ensure the hit test area is updated when the widget's size changes.
    //   key: ValueKey(MediaQuery.sizeOf(context).height),
    //   slop: slop!,
    //   builder: (context, hitBox) => Material(
    //     color: Colors.transparent,
    //     child: InkWell(
    //       onTap: onTap,
    //       child: hitBox,
    //     ),
    //   ),
    //   child: child,
    // );
  }
}
