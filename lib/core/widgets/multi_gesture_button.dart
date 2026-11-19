import 'dart:async';

import 'package:flutter/material.dart';

class MultiGestureButton extends StatefulWidget {
  const MultiGestureButton({
    super.key,
    required this.child,
    this.onLongPress,
    this.onRapidTaps,
    this.longPressDuration = const Duration(seconds: 5),
    this.requiredTaps = 5,
    this.tapResetDuration = const Duration(seconds: 3),
  });

  final Widget child;
  final VoidCallback? onLongPress;
  final VoidCallback? onRapidTaps;
  final Duration longPressDuration;
  final int requiredTaps;

  /// Time allowed between taps before a multi-tap sequence resets.
  final Duration tapResetDuration;

  @override
  State<MultiGestureButton> createState() => _MultiGestureButtonState();
}

class _MultiGestureButtonState extends State<MultiGestureButton> {
  Timer? _longPressTimer;
  Timer? _tapResetTimer;
  int _tapCount = 0;
  bool _longPressFired = false;

  void _onTapDown(TapDownDetails details) {
    _tapResetTimer?.cancel();
    _longPressFired = false;
    _tapCount++;
    _longPressTimer?.cancel();
    _longPressTimer = Timer(widget.longPressDuration, () {
      _tapCount = 0;
      _longPressFired = true;
      widget.onLongPress?.call();
    });
  }

  void _onTapUp(TapUpDetails details) {
    _longPressTimer?.cancel();
    if (_longPressFired) return;

    if (_tapCount >= widget.requiredTaps) {
      _tapCount = 0;
      widget.onRapidTaps?.call();
      return;
    }

    _tapResetTimer = Timer(widget.tapResetDuration, () {
      if (mounted) _tapCount = 0;
    });
  }

  void _onTapCancel() {
    _longPressTimer?.cancel();
    _tapResetTimer?.cancel();
    _tapCount = 0;
  }

  @override
  void dispose() {
    _longPressTimer?.cancel();
    _tapResetTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        child: widget.child,
      );
}
