import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/http.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';

class PrintingDone extends ConsumerStatefulWidget {
  const PrintingDone({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PrintingDoneState();
}

class _PrintingDoneState extends ConsumerState<PrintingDone> {
  Timer? _timer;
  int _seconds = 30;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      updateTransactionNextStatus(ref, NextStatus.completed);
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

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 30.h,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Printing Completed!',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: MyColors.lightWisteria,
            fontSize: 40.h,
            fontWeight: FontWeight.w700,
          ),
        ),
        ThemedButton.primary(
          onPressed: _onTimeIsUp,
          title: 'NEXT ($_seconds)',
        ),
      ],
    );
  }
}
