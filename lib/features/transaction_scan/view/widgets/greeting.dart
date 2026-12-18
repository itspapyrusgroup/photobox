import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';

class Greeting extends StatelessWidget {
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
  Widget build(BuildContext context) {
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
        Text('Halo,', style: StudioText.body(26.h)),
        SizedBox(height: 24.h),
        Text.rich(
          textAlign: TextAlign.center,
          style: StudioText.display(96.h),
          TextSpan(
            children: [
              TextSpan(text: firstName),
              TextSpan(text: lastName.isEmpty ? '!' : ' $lastName!'),
            ],
          ),
        ),
        SizedBox(height: 24.h),
        Text(
          'Kode ditemukan. Tekan Mulai kalau sudah siap.',
          textAlign: TextAlign.center,
          style: StudioText.body(24.h),
        ),
        SizedBox(height: 50.h),
        ThemedButton.primary(
          title: 'Mulai',
          onPressed: onStartButtonPressed,
        ),
        SizedBox(height: 16.h),
        TextButton.icon(
          onPressed: onBackButtonPressed,
          icon: const Icon(Icons.arrow_back_rounded),
          label: const Text('Kembali'),
        ),
      ],
    );
  }
}
