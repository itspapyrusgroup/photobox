import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';

enum SelectableBoxVariant { outline, overlay }

const _animationDuration = Duration(milliseconds: 100);
const _selectedColor = MyColors.lightWisteria;
final _defaultBorderWidth = 1.0.h;

class SelectableBox extends StatelessWidget {
  const SelectableBox({
    super.key,
    required this.child,
    this.isSelected,
    this.variant = SelectableBoxVariant.outline,
    this.borderWidth,
    this.useBoxShadowOnSelected = false,
    this.overrideBoxShadowOnSelected,
  });

  final Widget child;
  final bool? isSelected;
  final SelectableBoxVariant? variant;
  final double? borderWidth;
  final bool? useBoxShadowOnSelected;
  final List<BoxShadow>? overrideBoxShadowOnSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: _animationDuration,
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected == true ? _selectedColor : Colors.transparent,
          width: borderWidth ?? _defaultBorderWidth,
          strokeAlign: BorderSide.strokeAlignInside,
        ),
        boxShadow: isSelected == true &&
                (useBoxShadowOnSelected == true ||
                    overrideBoxShadowOnSelected != null)
            ? overrideBoxShadowOnSelected ?? boxShadow
            : null,
      ),
      child: variant == SelectableBoxVariant.overlay
          ? Stack(
              children: [
                child,
                Positioned.fill(
                  child: AnimatedContainer(
                    duration: _animationDuration,
                    color: _selectedColor.withValues(
                      alpha: isSelected == true ? .3 : 0,
                    ),
                  ),
                ),
              ],
            )
          : child,
    );
  }
}
