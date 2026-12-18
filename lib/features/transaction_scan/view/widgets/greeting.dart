import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/customer_home/model/home_theme.dart';

class Greeting extends ConsumerWidget {
  const Greeting({
    super.key,
    required this.customerName,
    required this.onStartButtonPressed,
    required this.onBackButtonPressed,
  });

  final String customerName;
  final void Function()? onStartButtonPressed;
  final VoidCallback onBackButtonPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branchId = ref.watch(
      branchNotifierProvider.select((branch) => branch?.branchId ?? 0),
    );
    final theme = (ref.watch(homeThemeProvider(branchId)).valueOrNull ??
            HomeTheme.defaults)
        .forPage('greeting');
    final isNameOneWord = customerName.split(' ').length == 1;
    final firstName = customerName.split(' ').first;
    final lastName = isNameOneWord
        ? ''
        : customerName
            .split(' ')
            .getRange(1, customerName.split(' ').length)
            .join(' ');

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Hola,',
          style: TextStyle(
            color: theme.text,
            fontWeight: FontWeight.w300,
            fontSize: 24.h,
            shadows: textShadow,
          ),
        ),
        SizedBox(height: 24.h),
        Text.rich(
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 96.h,
            fontWeight: FontWeight.w700,
            height: 90 / 96,
            shadows: textShadow,
          ),
          TextSpan(
            children: [
              TextSpan(
                text: firstName,
                style: TextStyle(color: theme.headlineSelfie),
              ),
              TextSpan(
                text: ' $lastName',
                style: TextStyle(color: theme.headlineEdit),
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),
        Text(
          'Prepare yourself and\ntap below to start your session!',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: theme.text,
            fontWeight: FontWeight.w300,
            fontSize: 24.h,
            shadows: textShadow,
          ),
        ),
        SizedBox(height: 50.h),
        ThemedButton.primary(
          title: 'START',
          onPressed: onStartButtonPressed,
          overrideEnabledBackgroundColor: theme.button,
          overrideTextStyle: TextStyle(color: theme.buttonText),
        ),
        SizedBox(height: 16.h),
        TextButton.icon(
          onPressed: onBackButtonPressed,
          icon: const Icon(Icons.arrow_back_rounded),
          label: const Text('BACK'),
        ),
      ],
    );
  }
}
