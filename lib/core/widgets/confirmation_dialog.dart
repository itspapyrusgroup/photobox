import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/base_dialog.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';

/// Displays a confirmation dialog with customizable title, content, and actions.
///
/// This function creates and shows a modal dialog that prompts the user for confirmation
/// before proceeding with an action.
///
/// Parameters:
/// - [context]: The build context in which the dialog should be displayed.
/// - [barrierDismissible]: Whether the dialog can be dismissed by tapping outside it. Defaults to true.
/// - [title]: The main title text displayed at the top of the dialog.
/// - [subtitle]: The descriptive text explaining what the user is confirming.
/// - [proceedText]: Optional custom text for the proceed button. Defaults to 'PROCEED'.
/// - [cancelText]: Optional custom text for the cancel button. Defaults to 'CANCEL'.
/// - [onProceed]: Callback function executed when the user confirms the action.
/// - [onCancel]: Optional callback function executed when the user cancels the action.
///   If null, no cancel button will be shown.
///
/// Returns:
/// A [Future] that completes with the value passed to [Navigator.pop] when the dialog is closed.
/// Typically returns null unless a specific value is provided when closing the dialog.
///
/// Example usage:
/// ```dart
/// final shouldDelete = await showConfirmationDialog(
///   context: context,
///   title: 'Delete Item',
///   subtitle: 'Are you sure you want to delete this item? This action cannot be undone.',
///   onProceed: (context) {
///     // Perform deletion
///     Navigator.of(context).pop(true);
///   },
///   onCancel: (context) => Navigator.of(context).pop(false),
/// );
/// ```
Future<T?> showConfirmationDialog<T>({
  required BuildContext context,
  bool barrierDismissible = true,
  required String title,
  required String subtitle,
  String? proceedText,
  String? cancelText,
  required FutureOr<void> Function(BuildContext dialogContext) onProceed,
  FutureOr<void> Function(BuildContext dialogContext)? onCancel,
}) async {
  return await showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (dialogContext) => ConfirmationDialog(
      title: Text(title),
      content: Text(subtitle),
      actions: [
        ThemedButton.primary(
          onPressed: () async => await onProceed(dialogContext),
          title: proceedText ?? 'PROCEED',
        ),
        if (onCancel != null)
          ThemedButton.secondary(
            onPressed: () async => await onCancel(dialogContext),
            title: cancelText ?? 'CANCEL',
          ),
      ],
    ),
  );
}

/// A customizable dialog widget for confirmation scenarios.
///
/// Takes a [title] and [content] widget for display, along with [actions]
/// typically containing primary and secondary buttons. The dialog is built
/// using [BaseDialog] and [MyCard] for consistent styling.
///
/// See also:
/// - [showConfirmationDialog] for a convenient way to display this dialog
class ConfirmationDialog extends StatelessWidget {
  /// Creates a confirmation dialog
  const ConfirmationDialog({
    super.key,
    required this.title,
    required this.content,
    required this.actions,
  });

  /// The main title widget displayed at the top of the dialog
  final Widget title;

  /// The primary content widget displayed below the title
  final Widget content;

  /// List of action widgets (typically buttons) displayed at the bottom
  ///
  /// These are arranged vertically in a column with spacing
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return BaseDialog(
      children: [
        SizedBox(
          width: 800.h,
          child: MyCard(
            padding: const EdgeInsets.all(50).h,
            child: Column(
              spacing: 30.h,
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  spacing: 24.h,
                  children: [
                    DefaultTextStyle(
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: MyColors.lightWisteria,
                        fontSize: 48.h,
                        fontWeight: FontWeight.w700,
                      ),
                      child: title,
                    ),
                    DefaultTextStyle(
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: MyColors.oldLavender,
                        fontSize: 24.h,
                        fontWeight: FontWeight.w300,
                        height: 35 / 24,
                      ),
                      child: content,
                    ),
                  ],
                ),
                Column(
                  spacing: 15.h,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: actions,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
