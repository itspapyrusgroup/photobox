import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/printing/viewmodel/printing_viewmodel.dart';

class PrinterUnavailableMessage extends ConsumerStatefulWidget {
  const PrinterUnavailableMessage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PrinterUnavailableMessageState();
}

class _PrinterUnavailableMessageState
    extends ConsumerState<PrinterUnavailableMessage> {
  final _initialSeconds = 30;

  Timer? _timer;
  late int _seconds = _initialSeconds;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startTimer();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() => _seconds--);
      } else {
        _onTimeIsUp();
      }
    });
  }

  Future<void> _onTimeIsUp() async {
    _timer?.cancel();

    if (mounted) {
      context.goNamed(AppPaths.printingInstruction.path);
    }
  }

  Future<void> _onRefresh() async {
    try {
      setState(() => _seconds = _initialSeconds);
      final printerName =
          ref.read(configurationsNotifierProvider.select((v) => v.usedPrinter));
      return await ref
          .refresh(getIsPrinterAvailableProvider(printerName ?? ''));
    } catch (e) {
      debugPrint('[_onRefresh] catch: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 30.h,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Uhh ohh!',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: MyColors.lightWisteria,
            fontSize: 40.h,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          'The printer is currently unavailable. But don\'t worry, you can print via the cashier.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: MyColors.mineSharft,
            fontSize: 20.h,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(
          width: 400.h,
          child: Column(
            spacing: 15.h,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ThemedButton.primary(
                onPressed: _onRefresh,
                title: 'REFRESH',
              ),
              ThemedButton.secondary(
                onPressed: _onTimeIsUp,
                title: 'NEXT ($_seconds)',
              ),
            ],
          ),
        ),
      ],
    );
  }
}
