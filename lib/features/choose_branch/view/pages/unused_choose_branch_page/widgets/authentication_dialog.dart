import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/choose_branch/viewmodel/auth_viewmodel.dart';
import 'package:pinput/pinput.dart';

Future<T?> showAuthenticationDialog<T>(BuildContext context, int branchCode) {
  return showDialog<T>(
    context: context,
    builder: (ctx) => AuthenticationDialog(branchCode: branchCode),
    barrierColor: Colors.black.withValues(alpha: .2),
  );
}

class AuthenticationDialog extends ConsumerStatefulWidget {
  const AuthenticationDialog({
    super.key,
    required this.branchCode,
  });

  final int branchCode;

  @override
  ConsumerState<AuthenticationDialog> createState() =>
      _AuthenticationDialogState();
}

class _AuthenticationDialogState extends ConsumerState<AuthenticationDialog> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  final _codeLength = 6;

  String _code = '';

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() => _code = value);
  }

  Future<void> _onCompleted(String value) async {
    final verificationResult =
        await ref.read(authViewmodelProvider.notifier).activateDevice(
              branchCode: widget.branchCode,
              verificationCode: int.parse(_code),
            );

    verificationResult.fold(
      (l) => debugPrint('Verification error: $l'),
      (r) {
        debugPrint('Verification success. Should redirect page.');
        _focusNode.unfocus();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSubmitting =
        ref.watch(authViewmodelProvider.select((v) => v.isLoading));
    final error = ref.watch(authViewmodelProvider.select((v) => v.error));
    final isCodeCorrect = error == null;
    final showMessage = !isSubmitting && _code.length == _codeLength;

    const errorColor = Color(0xFFDF6969);
    final defaultTextStyle = TextStyle(
      color:
          !isCodeCorrect && showMessage ? errorColor : MyColors.lightWisteria,
      fontSize: 48.h,
      fontWeight: FontWeight.w700,
      height: 60 / 48,
      shadows: textShadow,
    );
    final errorTextStyle = TextStyle(
      color: errorColor,
      fontSize: 18.h,
      fontWeight: FontWeight.w400,
      shadows: textShadow,
    );
    final defaultPinTheme = PinTheme(
      width: 60.h,
      height: 60.h,
      decoration: const BoxDecoration(),
      textStyle: defaultTextStyle,
    );
    final cursor = Container(
      width: 17.h,
      height: 7.h,
      decoration: const BoxDecoration(color: MyColors.lightWisteria),
    );

    return SimpleDialog(
      titlePadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.zero,
      insetPadding: EdgeInsets.zero,
      elevation: 0,
      backgroundColor: Colors.transparent,
      children: [
        MyCard(
          padding: const EdgeInsets.symmetric(
            horizontal: 125.5,
            vertical: 50,
          ).h,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Enter Authentication Code',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyColors.oldLavender,
                  fontSize: 24.h,
                  fontWeight: FontWeight.w300,
                  shadows: textShadow,
                ),
              ),
              SizedBox(height: 50.h),
              Pinput(
                controller: _controller,
                focusNode: _focusNode,
                length: _codeLength,
                autofocus: true,
                defaultPinTheme: defaultPinTheme,
                cursor: cursor,
                preFilledWidget: cursor,
                closeKeyboardWhenCompleted: false,
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly
                ],
                onChanged: _onChanged,
                onCompleted: _onCompleted,
                separatorBuilder: (_) => SizedBox(width: 0.h),
              ),
              if (!isCodeCorrect && showMessage) ...[
                SizedBox(height: 15.h),
                Text(
                  error is Failure
                      ? switch (error) {
                          AppFailure() => error.message,
                          ParsingFailure() =>
                            '[ParsingFailure] ${error.message}',
                          NetworkFailure() =>
                            '[NetworkFailure] ${error.message}',
                          ServerFailure() => '[ServerFailure] ${error.message}',
                        }
                      : error.toString(),
                  style: errorTextStyle,
                  textAlign: TextAlign.center,
                ),
              ],
              SizedBox(height: 30.h),
              Text(
                '* Contact Admin to get the Authentication Code',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyColors.oldLavender,
                  fontSize: 18.h,
                  fontWeight: FontWeight.w300,
                  shadows: textShadow,
                ),
              ),
              SizedBox(height: 15.h),
              if (isSubmitting)
                const Center(
                  child: CircularProgressIndicator(
                    color: MyColors.turquoiseBlue,
                  ),
                )
              else
                ThemedButton.secondary(
                  title: 'VERIFY',
                  overrideTextStyle: TextStyle(
                    color: MyColors.turquoiseBlue,
                    fontSize: 24.h,
                    fontWeight: FontWeight.w500,
                  ),
                  onPressed: _code.length == _codeLength && !isSubmitting
                      ? () {}
                      : null,
                ),
            ],
          ),
        ),
      ],
    );
  }
}
