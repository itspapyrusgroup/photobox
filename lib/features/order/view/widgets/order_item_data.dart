import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/core/widgets/my_checkbox.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

/// A customizable order item widget with optional checkbox, pricing,
/// subtitle, and quantity controls.
///
/// {@tool snippet}
/// Typical usage examples:
///
/// Basic required item:
/// ```dart
/// OrderItemData(title: 'Basic Paper')
/// ```
///
/// Priced item with checkbox:
/// ```dart
/// OrderItemData(
///   title: 'Premium Frame',
///   nominal: 150000,
///   checked: true,
///   onCheckedChange: (checked) => print('Checked: $checked'),
/// )
/// ```
///
/// Subtitle item with quantity control:
/// ```dart
/// OrderItemData(
///   title: 'Special Edition',
///   subtitle: 'Limited Stock',
///   qty: 2,
///   onQtyChange: (qty) => print('Quantity: $qty'),
/// )
/// ```
/// {@end-tool}
class OrderItemData extends StatefulWidget {
  const OrderItemData({
    super.key,
    required this.title,
    this.nominal,
    this.subtitle,
    this.checked,
    this.checkedIcon,
    this.onCheckedChange,
    this.qty,
    this.onQtyChange,
  }) : assert(
          !(nominal != null && subtitle != null),
          'Cannot provide both nominal and subtitle.',
        );

  /// The primary title text displayed on the left side of the row.
  final String title;

  /// The price value to display (formatted as IDR).
  /// Mutually exclusive with [subtitle].
  /// - 0: shows "FREE"
  /// - Positive: shows "+ RpX,XXX"
  /// - Negative: shows "- RpX,XXX"
  final num? nominal;

  /// Optional subtitle text to display on the right side.
  /// Mutually exclusive with [nominal].
  final String? subtitle;

  /// Controls the checked state of the checkbox.
  /// If null, no checkbox will be displayed.
  final bool? checked;

  /// Shows a topic specific Material icon instead of the standard checkbox.
  final IconData? checkedIcon;

  /// Callback when checkbox state changes.
  /// Required for checkbox interactivity.
  final Function(bool checked)? onCheckedChange;

  /// Current quantity value.
  /// When set, displays quantity controls (+/- buttons).
  final int? qty;

  /// Callback when quantity changes.
  /// Required for quantity controls interactivity.
  final void Function(int qty)? onQtyChange;

  @override
  State<OrderItemData> createState() => _OrderItemDataState();
}

class _OrderItemDataState extends State<OrderItemData> {
  @override
  Widget build(BuildContext context) {
    final activeTextStyle = TextStyle(
      color: const Color(0xFF252525),
      fontSize: 20.h,
      fontWeight: FontWeight.w500,
    );
    final inactiveTextStyle =
        activeTextStyle.copyWith(color: const Color(0xFF5F5F5F));
    final priceTextStyle = widget.checked == null || widget.checked == true
        ? activeTextStyle
        : inactiveTextStyle;

    return Column(
      spacing: 15.h,
      children: [
        Pressable(
          onTap: widget.onCheckedChange != null
              ? () => widget.onCheckedChange?.call(!(widget.checked ?? false))
              : null,
          child: Row(
            children: [
              if (widget.checked != null) ...[
                if (widget.checkedIcon != null)
                  Icon(
                    widget.checkedIcon!,
                    size: 30.h,
                    color: widget.checked!
                        ? Theme.of(context).colorScheme.primary
                        : const Color(0xFF9E9E9E),
                  )
                else
                  MyCheckbox(value: widget.checked!),
                SizedBox(width: 5.h),
              ],
              Expanded(
                child: Text(
                  widget.title,
                  style: TextStyle(
                    color: const Color(0xFF5F5F5F),
                    fontSize: 18.h,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              if (widget.subtitle != null)
                Text(widget.subtitle!, style: priceTextStyle),
              if (widget.nominal != null)
                Builder(builder: (context) {
                  final isFree = widget.nominal == 0;
                  final plusOrMinus =
                      !isFree && (widget.nominal ?? 0) > 0 ? '+' : '-';
                  final nominal = (widget.nominal ?? 0) < 0
                      ? (-widget.nominal!)
                      : widget.nominal!;
                  final nominalText =
                      (isFree ? 'GRATIS' : '$plusOrMinus ${nominal.toIdr}');
                  return Text(nominalText, style: priceTextStyle);
                }),
            ],
          ),
        ),
        if (widget.qty != null)
          Padding(
            padding: widget.checked == null
                ? EdgeInsets.zero
                : const EdgeInsets.only(left: 28 + 5).h,
            child: Row(
              spacing: 15.h,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Jumlah',
                    style: TextStyle(
                      color: const Color(0xFF5F5F5F),
                      fontSize: 18.h,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                if (widget.onQtyChange != null)
                  Pressable(
                    onTap: () => widget.onQtyChange!(widget.qty! - 1),
                    slop: const EdgeInsets.all(15).h,
                    child: SvgPicture.asset(
                      SvgAssets.minusSquare,
                      width: 30.h,
                    ),
                  ),
                Text('${widget.qty}', style: priceTextStyle),
                if (widget.onQtyChange != null)
                  Pressable(
                    onTap: () => widget.onQtyChange!(widget.qty! + 1),
                    slop: const EdgeInsets.all(15).h,
                    child: SvgPicture.asset(
                      SvgAssets.plusSquare,
                      width: 30.h,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
