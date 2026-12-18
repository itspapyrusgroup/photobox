import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/layout.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';

/// A customizable card widget with optional header and footer.
///
/// The [MyCard] widget allows you to include optional header and footer
/// widgets along with the main content and adjust the gaps individually.
///
/// Example usage:
/// ```dart
/// MyCard(
///   header: Text('Header'),
///   child: Text('Content'),
///   footer: Text('Footer'),
///   headerChildGap: 20.h,
///   childFooterGap: 10.h,
///   expandChild: false,
/// )
/// ```
class MyCard extends StatelessWidget {
  /// Creates a [MyCard] widget.
  ///
  /// - [child]: The main content of the card (required).
  /// - [header]: An optional widget to display above the content.
  /// - [footer]: An optional widget to display below the content.
  /// - [headerChildGap]: An optional vertical gap between header and child. Defaults to 30.h.
  /// - [childFooterGap]: An optional vertical gap between child and footer. Defaults to 30.h.
  /// - [expandChild]: Whether the child should expand to fill available space. Defaults to true.
  /// - [clipBehavior]: Clipping behavior for the card. Defaults to [Clip.hardEdge].
  /// - [padding]: Padding around the card content. Defaults to `EdgeInsets.all(30).h`.
  /// - [backgroundColor]: Background color of the card. Defaults to [MyColors.white].
  /// - [borderRadius]: Border radius for the card. Defaults to [radiiMedium].
  /// - [overrideBoxShadow]: Custom shadows for the card. Defaults to a subtle shadow.
  const MyCard({
    super.key,
    required this.child,
    this.header,
    this.footer,
    this.headerChildGap,
    this.childFooterGap,
    this.expandChild = true,
    this.clipBehavior = Clip.hardEdge,
    this.padding,
    this.backgroundColor = MyColors.white,
    this.borderRadius,
    this.overrideBoxShadow,
  });

  final Widget child;
  final Widget? header;
  final Widget? footer;
  final double? headerChildGap;
  final bool expandChild;
  final double? childFooterGap;
  final Clip clipBehavior;
  final EdgeInsetsGeometry? padding;
  final Color backgroundColor;
  final BorderRadiusGeometry? borderRadius;
  final List<BoxShadow>? overrideBoxShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: clipBehavior,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: borderRadius ?? radiiMedium,
        border: Border.all(color: StudioColors.line, width: 1.5),
        boxShadow: overrideBoxShadow ?? const [],
      ),
      padding: padding ?? const EdgeInsets.all(30).h,
      child: header == null && footer == null
          ? child
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (header != null) ...[
                  header!,
                  SizedBox(height: headerChildGap ?? 30.h),
                ],
                Expanded(flex: expandChild ? 1 : 0, child: child),
                if (footer != null) ...[
                  SizedBox(height: childFooterGap ?? 30.h),
                  footer!,
                ],
              ],
            ),
    );
  }
}
