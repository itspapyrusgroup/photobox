import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';

class MyTextField extends StatefulWidget {
  const MyTextField({
    super.key,
    this.label,
    this.labelText,
    this.hintText,
    this.controller,
    this.initialValue,
    this.maxLength,
    this.minLines,
    this.maxLines = 1,
    this.readOnly = false,
    this.enabled,
    this.obscureText = false,
    this.textInputAction = TextInputAction.next,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.labelStyle,
    this.valueStyle,
    this.autovalidateMode,
    this.validator,
    this.showRequiredIndicator = false,
    this.onChanged,
    this.onFieldSubmitted,
    this.focusNode,
    this.autofocus = false,
    this.showValidationIndicator = false,
    this.inputFormatters,
    this.prefixText,
  }) : assert(
          label == null || labelText == null,
          'Cannot provide both a [label] and a [labelText]. Use only one of them.',
        );

  final Widget? label;
  final String? labelText;
  final String? hintText;
  final TextEditingController? controller;
  final String? initialValue;
  final int? maxLength;
  final int? minLines;
  final int? maxLines;
  final bool readOnly;
  final bool? enabled;
  final bool obscureText;
  final TextInputAction? textInputAction;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final bool autocorrect;
  final bool enableSuggestions;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;
  final AutovalidateMode? autovalidateMode;
  final String? Function(String? value)? validator;
  final bool showRequiredIndicator;
  final void Function(String value)? onChanged;
  final void Function(String value)? onFieldSubmitted;
  final FocusNode? focusNode;
  final bool autofocus;

  /// Pemformat input kustom; bila null, keyboardType.number memakai digitsOnly seperti sebelumnya.
  final List<TextInputFormatter>? inputFormatters;

  /// Teks awalan tetap di depan nilai (mis. "CR-"), bukan bagian dari isi controller.
  final String? prefixText;

  /// Shows ✔️ or ❌ in the trailing according to [validator].
  ///
  /// Only applies to keyboardType: [TextInputType.emailAddress].
  final bool showValidationIndicator;

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  bool? _isValid;

  @override
  Widget build(BuildContext context) {
    final borderWidth = 1.0.h;
    final inputPadding = const EdgeInsets.symmetric(
      horizontal: 24,
      vertical: 18,
    ).h;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(6).h,
      borderSide: BorderSide(
        color: const Color(0xFFDCDCDC),
        width: borderWidth,
      ),
    );
    final labelTextStyle = TextStyle(
      color: const Color(0xFF5F5F5F),
      fontSize: 18.h,
      fontWeight: FontWeight.w400,
    );
    final valueTextStyle = TextStyle(
      color: MyColors.raisiniBlack,
      fontSize: 20.h,
      fontWeight: FontWeight.w500,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 15.h,
      children: [
        Row(children: [
          if (widget.label != null)
            DefaultTextStyle(
              style: labelTextStyle.merge(widget.labelStyle),
              child: widget.label!,
            ),
          if (widget.labelText != null)
            Text(
              widget.labelText!,
              style: labelTextStyle.merge(widget.labelStyle),
            ),
          if (widget.showRequiredIndicator)
            Text(
              ' *',
              style: labelTextStyle
                  .merge(widget.labelStyle)
                  .copyWith(color: Colors.red),
            ),
        ]),
        Stack(
          children: [
            TextFormField(
              controller: widget.controller,
              initialValue: widget.initialValue,
              keyboardType: widget.keyboardType,
              textCapitalization: widget.textCapitalization,
              textInputAction: widget.textInputAction,
              maxLength: widget.maxLength,
              minLines: widget.minLines,
              maxLines: widget.maxLines,
              readOnly: widget.readOnly,
              enabled: widget.enabled,
              obscureText: widget.obscureText,
              autocorrect: widget.autocorrect,
              enableSuggestions: widget.enableSuggestions,
              autovalidateMode: widget.autovalidateMode,
              validator: (value) {
                final error = widget.validator?.call(value);
                // setState(() => _isValid = error == null);
                return error;
              },
              inputFormatters: widget.inputFormatters ??
                  (widget.keyboardType == TextInputType.number
                      ? <TextInputFormatter>[
                          FilteringTextInputFormatter.digitsOnly
                        ]
                      : null),
              decoration: InputDecoration(
                hintText: widget.hintText,
                prefixText: widget.prefixText,
                prefixStyle: valueTextStyle.merge(widget.valueStyle),
                contentPadding: inputPadding,
                hintStyle: valueTextStyle.copyWith(
                  color: const Color(0xFFDCDCDC),
                ),
                enabledBorder: border,
                errorBorder: border,
                focusedBorder: border,
                focusedErrorBorder: border,
              ),
              style: valueTextStyle.merge(widget.valueStyle),
              onChanged: widget.onChanged,
              onFieldSubmitted: widget.onFieldSubmitted,
              focusNode: widget.focusNode,
              autofocus: widget.autofocus,
            ),
            if (widget.showValidationIndicator &&
                _isValid != null &&
                widget.keyboardType == TextInputType.emailAddress)
              Positioned.fill(
                left: null,
                right: inputPadding.right,
                child: Center(child: _buildValidationIndicator(_isValid!)),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildValidationIndicator(bool isValid) {
    return Container(
      width: 16.h,
      height: 16.h,
      padding: const EdgeInsets.all(4).h,
      decoration: BoxDecoration(
        color: (isValid ? MyColors.turquoiseBlue : Colors.red)
            .withValues(alpha: .2),
        borderRadius: BorderRadius.circular(16).h,
      ),
      child: Icon(
        isValid ? Icons.check : Icons.clear,
        size: 8.h,
        color: isValid ? MyColors.turquoiseBlue : Colors.red,
      ),
    );
  }
}
