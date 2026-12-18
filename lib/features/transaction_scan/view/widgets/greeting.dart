import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/studio/motion.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';

class Greeting extends StatefulWidget {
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
  State<Greeting> createState() => _GreetingState();
}

class _GreetingState extends State<Greeting> {
  OverlayEntry? _confetti;

  @override
  void didUpdateWidget(Greeting oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Widget ini sudah dibangun sejak awal (tersembunyi); rayakan saat nama pelanggan baru saja ditemukan.
    if (widget.customerName.isNotEmpty &&
        widget.customerName != oldWidget.customerName) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _celebrate());
    }
  }

  void _celebrate() {
    if (!mounted) return;
    _confetti?.remove();
    final entry = OverlayEntry(
      builder: (_) => const Positioned.fill(child: PaperConfetti()),
    );
    _confetti = entry;
    Overlay.of(context).insert(entry);
    Future.delayed(const Duration(milliseconds: 3400), () {
      if (_confetti == entry) {
        entry.remove();
        _confetti = null;
      }
    });
  }

  @override
  void dispose() {
    _confetti?.remove();
    _confetti = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customerName = widget.customerName;
    final onStartButtonPressed = widget.onStartButtonPressed;
    final onBackButtonPressed = widget.onBackButtonPressed;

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
