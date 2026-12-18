import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/printing/viewmodel/printing_viewmodel.dart';

class PrintingInstructionPage extends ConsumerStatefulWidget {
  const PrintingInstructionPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PrintingInstructionPageState();
}

class _PrintingInstructionPageState
    extends ConsumerState<PrintingInstructionPage> {
  int pendingDefaultPhotoPaperPrintsCount = 0;
  int pendingAddonPhotoPaperPrintsCount = 0;
  int pendingAddonStickerPrintsCount = 0;
  int pendingAddonKeyChainPrintsCount = 0;
  int pendingAddonPosterPrintsCount = 0;

  List<String> pendingPrintTypes = [];
  String pendingPrintTypesMessage = '';

  bool isReady = false;

  Timer? _timer;
  int _seconds = 30;

  @override
  void initState() {
    super.initState();

    final printingViewmodel = ref.read(printingViewmodelProvider);
    pendingDefaultPhotoPaperPrintsCount =
        printingViewmodel.pendingDefaultPhotoPaperPrints.length;
    pendingAddonPhotoPaperPrintsCount =
        printingViewmodel.pendingAddonPhotoPaperPrints.length;
    pendingAddonStickerPrintsCount =
        printingViewmodel.pendingAddonStickerPrints.length;
    pendingAddonKeyChainPrintsCount =
        printingViewmodel.pendingAddonKeyChainPrints.length;
    pendingAddonPosterPrintsCount =
        printingViewmodel.pendingAddonPosterPrints.length;

    pendingPrintTypes = [
      if (pendingDefaultPhotoPaperPrintsCount +
              pendingAddonPhotoPaperPrintsCount >
          0)
        'Kertas foto',
      if (pendingAddonStickerPrintsCount > 0) 'Add-on stiker',
      if (pendingAddonKeyChainPrintsCount > 0) 'Add-on gantungan kunci',
      if (pendingAddonPosterPrintsCount > 0) 'Add-on poster',
    ];
    pendingPrintTypesMessage =
        pendingPrintTypes.isNotEmpty ? pendingPrintTypes.join(', ') : '';

    isReady = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final hasPendingPrints = pendingPrintTypes.isNotEmpty;
      if (hasPendingPrints) {
        _startTimer();
      } else {
        context.goNamed(AppPaths.thankCustomer.path);
      }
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
      context.goNamed(AppPaths.thankCustomer.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWrapper(
      padding: const EdgeInsets.all(85).h,
      child: !isReady
          ? const FullscreenProgressIndicator()
          : Column(
              spacing: 30.h,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Coution!",
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: MyColors.oldLavender,
                    fontSize: 40.h,
                    fontWeight: FontWeight.w700,
                    shadows: textShadow,
                  ),
                ),
                Text(
                  'Masih ada cetakan yang belum selesai ($pendingPrintTypesMessage). Silakan ke kasir untuk mencetaknya.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: MyColors.mineSharft,
                    fontSize: 20.h,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                ThemedButton.primary(
                  onPressed: _onTimeIsUp,
                  title: 'Lanjut ($_seconds)',
                ),
              ],
            ),
    );
  }
}
