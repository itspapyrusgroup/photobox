import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

enum ThemedButtonVariant { primary, secondary, tertiary }

class _BaseThemedButton extends StatelessWidget {
  const _BaseThemedButton({
    this.onPressed,
    required this.variant,
    required this.title,
    this.overrideEnabledBackgroundColor,
    this.overrideTextStyle,
    this.iconBuilder,
    this.iconAlignment,
    this.padding,
    this.spacing,
  });

  final void Function()? onPressed;
  final ThemedButtonVariant variant;
  final String title;
  final Color? overrideEnabledBackgroundColor;
  final TextStyle? overrideTextStyle;
  final Widget? Function(BuildContext context, double size, Color color)?
      iconBuilder;
  final IconAlignment? iconAlignment;
  final EdgeInsetsGeometry? padding;
  final double? spacing;

  @override
  Widget build(BuildContext context) {
    final enabledbackgroundColor = overrideEnabledBackgroundColor ??
        switch (variant) {
          // Konsep "Studio Kertas": tombol utama tinta hitam, sekunder putih bergaris tinta.
          ThemedButtonVariant.primary => StudioColors.ink,
          ThemedButtonVariant.secondary => MyColors.white,
          ThemedButtonVariant.tertiary => Colors.transparent,
        };
    final disabledBackgroundColor = switch (variant) {
      ThemedButtonVariant.tertiary => Colors.transparent,
      _ => StudioColors.line,
    };
    final backgroundColor =
        onPressed != null ? enabledbackgroundColor : disabledBackgroundColor;
    final textColor = onPressed == null
        ? StudioColors.muted
        : switch (variant) {
            ThemedButtonVariant.primary => StudioColors.paper,
            ThemedButtonVariant.secondary => StudioColors.ink,
            ThemedButtonVariant.tertiary => StudioColors.ink,
          };
    final List<BoxShadow> shadow =
        variant == ThemedButtonVariant.secondary && onPressed != null
            ? boxShadow
            : const [];

    final content = <Widget>[
      if (iconBuilder?.call(context, 32.h, textColor) != null)
        iconBuilder!(context, 32.h, textColor)!,
      Text(
        title,
        style: (overrideTextStyle ??
                TextStyle(
                  color: textColor,
                  fontSize: 24.h,
                  fontWeight: FontWeight.w700,
                ))
            .copyWith(
          color: overrideTextStyle?.color ?? textColor,
          fontSize: overrideTextStyle?.fontSize ?? 24.h,
          fontWeight: overrideTextStyle?.fontWeight ?? FontWeight.w700,
        ),
      ),
    ];

    return Pressable(
      onTap: onPressed,
      child: Container(
        padding: padding ??
            const EdgeInsets.symmetric(
              horizontal: 50,
              vertical: 24,
            ).h,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(999),
          border: variant == ThemedButtonVariant.secondary && onPressed != null
              ? Border.all(color: StudioColors.ink, width: 2.h)
              : null,
          boxShadow: shadow,
        ),
        child: Row(
          spacing: spacing ?? 15.h,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: iconAlignment == IconAlignment.start
              ? content
              : content.reversed.toList(),
        ),
      ),
    );
  }
}

class ThemedButton extends _BaseThemedButton {
  const ThemedButton._({
    super.onPressed,
    required super.variant,
    required super.title,
    super.overrideEnabledBackgroundColor,
    super.overrideTextStyle,
    super.iconBuilder,
    super.iconAlignment,
    super.padding,
    super.spacing,
  });

  factory ThemedButton.primary({
    void Function()? onPressed,
    required String title,
    Color? overrideEnabledBackgroundColor,
    TextStyle? overrideTextStyle,
    Widget? Function(BuildContext context, double size, Color color)?
        iconBuilder,
    IconAlignment? iconAlignment,
    EdgeInsetsGeometry? padding,
    double? spacing,
  }) {
    return ThemedButton._(
      onPressed: onPressed,
      variant: ThemedButtonVariant.primary,
      title: title,
      overrideEnabledBackgroundColor: overrideEnabledBackgroundColor,
      overrideTextStyle: overrideTextStyle,
      iconBuilder: (context, size, color) =>
          iconBuilder?.call(context, size, color),
      iconAlignment: iconAlignment ?? IconAlignment.start,
      padding: padding,
      spacing: spacing,
    );
  }

  factory ThemedButton.secondary({
    void Function()? onPressed,
    required String title,
    Color? overrideEnabledBackgroundColor,
    TextStyle? overrideTextStyle,
    Widget? Function(BuildContext context, double size, Color color)?
        iconBuilder,
    IconAlignment? iconAlignment,
    EdgeInsetsGeometry? padding,
    double? spacing,
  }) {
    return ThemedButton._(
      onPressed: onPressed,
      variant: ThemedButtonVariant.secondary,
      title: title,
      overrideEnabledBackgroundColor: overrideEnabledBackgroundColor,
      overrideTextStyle: overrideTextStyle,
      iconBuilder: (context, size, color) =>
          iconBuilder?.call(context, size, color),
      iconAlignment: iconAlignment ?? IconAlignment.start,
      padding: padding,
      spacing: spacing,
    );
  }

  factory ThemedButton.tertiary({
    void Function()? onPressed,
    required String title,
    Color? overrideEnabledBackgroundColor,
    TextStyle? overrideTextStyle,
    Widget? Function(BuildContext context, double size, Color color)?
        iconBuilder,
    IconAlignment? iconAlignment,
    EdgeInsetsGeometry? padding,
    double? spacing,
  }) {
    return ThemedButton._(
      onPressed: onPressed,
      variant: ThemedButtonVariant.tertiary,
      title: title,
      overrideEnabledBackgroundColor: overrideEnabledBackgroundColor,
      overrideTextStyle: overrideTextStyle,
      iconBuilder: (context, size, color) =>
          iconBuilder?.call(context, size, color),
      iconAlignment: iconAlignment ?? IconAlignment.start,
      padding: padding,
      spacing: spacing,
    );
  }
}
