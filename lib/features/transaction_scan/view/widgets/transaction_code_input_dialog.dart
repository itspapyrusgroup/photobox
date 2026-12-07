import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/base_dialog.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/widgets/my_text_field.dart';
import 'package:papyrusphotobox/core/widgets/on_screen_keypad.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';

/// Displays a transaction code input dialog with a text field and submit button.
///
/// Returns a [Future<String?>] that completes when the dialog is closed.
/// - Returns the entered transaction code as a string if submitted
/// - Returns `null` if dialog was dismissed or canceled
///
/// ## Example
/// ```dart
/// final transactionCode = await showTransactionCodeInputDialog(
///   context: context,
/// );
///
/// if (transactionCode != null) {
///   // Use the transaction code
///   print('Transaction code: $transactionCode');
/// }
/// ```
Future<String?> showTransactionCodeInputDialog({
  required BuildContext context,
  String title = 'Enter Transaction Code',
  String hintText = 'Transaction Code',
  String submitText = 'SUBMIT',
  String cancelText = 'CANCEL',
}) async {
  return await showDialog<String>(
    context: context,
    builder: (c) => TransactionCodeInputDialog(
      title: title,
      hintText: hintText,
      submitText: submitText,
      cancelText: cancelText,
    ),
  );
}

/// A dialog widget for inputting transaction codes.
///
/// Provides a text field for entering a transaction code and buttons
/// for submitting or canceling the operation.
///
/// See also:
/// - [showTransactionCodeInputDialog] for a convenient way to display this dialog
class TransactionCodeInputDialog extends StatefulWidget {
  /// Creates a transaction code input dialog
  const TransactionCodeInputDialog({
    super.key,
    required this.title,
    required this.hintText,
    required this.submitText,
    required this.cancelText,
  });

  /// The title displayed at the top of the dialog
  final String title;

  /// The hint text for the transaction code input field
  final String hintText;

  /// The text for the submit button
  final String submitText;

  /// The text for the cancel button
  final String cancelText;

  @override
  State<TransactionCodeInputDialog> createState() =>
      _TransactionCodeInputDialogState();
}

class _TransactionCodeInputDialogState
    extends State<TransactionCodeInputDialog> {
  static const _prefix = 'CR';
  final TextEditingController _controller = TextEditingController();
  String? _inputError;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseDialog(
      children: [
        MyCard(
          child: Padding(
            padding: EdgeInsets.all(20.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: 24.h,
                    fontWeight: FontWeight.bold,
                    color: MyColors.mineSharft,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20.h),
                MyTextField(
                  controller: _controller,
                  autofocus: true,
                  hintText: widget.hintText,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.done,
                  // Desktop (PC booth Linux/Windows): keypad angka di aplikasi, awalan "CR-" tetap. Keyboard
                  // fisik/pemindai tetap bisa mengetik (huruf dibuang, "CR075840" menjadi 075840).
                  keyboardType: isDesktopPlatform ? TextInputType.none : null,
                  prefixText: isDesktopPlatform ? '$_prefix-' : null,
                  inputFormatters: isDesktopPlatform
                      ? [FilteringTextInputFormatter.digitsOnly]
                      : null,
                  onFieldSubmitted: (_) => _submitCode(),
                ),
                if (_inputError != null) ...[
                  SizedBox(height: 8.h),
                  Text(
                    _inputError!,
                    style: TextStyle(
                      color: const Color(0xFFf48395),
                      fontSize: 14.h,
                    ),
                  ),
                ],
                if (isDesktopPlatform) ...[
                  SizedBox(height: 16.h),
                  OnScreenKeypad(
                    controller: _controller,
                    numericOnly: true,
                    keyHeight: 64.h,
                  ),
                ],
                SizedBox(height: 20.h),
                Row(
                  spacing: 10.h,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: ThemedButton.secondary(
                        onPressed: Navigator.of(context).pop,
                        title: widget.cancelText,
                      ),
                    ),
                    Expanded(
                      child: ThemedButton.primary(
                        onPressed: _submitCode,
                        title: widget.submitText,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _submitCode() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      setState(() => _inputError = 'Masukkan kode transaksi terlebih dahulu.');
      return;
    }
    // Desktop: field hanya berisi angka; kode lengkap = "CR" + angka (mis. CR075840, tanpa tanda minus).
    Navigator.of(context).pop(isDesktopPlatform ? '$_prefix$text' : text);
  }
}
