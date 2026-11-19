import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/core/widgets/qr_scanner_view/qr_scanner_view.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/transaction_scan/view/widgets/transaction_code_input_dialog.dart';
import 'package:papyrusphotobox/features/transaction_scan/viewmodel/transaction_scan_viewmodel.dart';

class Scanner<T> extends ConsumerStatefulWidget {
  const Scanner({
    super.key,
    this.initialTransactionCode,
    required this.transactionStatus,
    this.onCancelPressed,
    this.onTransactionStatusFound,
  });

  final String? initialTransactionCode;
  final TransactionStatus transactionStatus;
  final void Function()? onCancelPressed;
  final void Function(TransactionModel transaction)? onTransactionStatusFound;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ScanningSectionState();
}

class _ScanningSectionState extends ConsumerState<Scanner> {
  final _audio = AudioPlayer();

  bool _scannerActive = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.initialTransactionCode != null) {
        _getTransaction(widget.initialTransactionCode!);
      } else {
        setState(() => _scannerActive = true);
      }
    });
  }

  Future<void> _getTransaction(String value) async {
    setState(() => _scannerActive = false);

    try {
      final res = await ref
          .read(transactionGetterViewmodelProvider.notifier)
          .getTransaction(
            transactionCode: value.toUpperCase(),
            transactionStatus: widget.transactionStatus,
          );

      res.fold(
        (error) {
          debugPrint('Failed to get transaction: $error');
          setState(() => _scannerActive = true);
        },
        (transaction) {
          widget.onTransactionStatusFound?.call(transaction);
          _playGreetingSound(transaction.customerName);
        },
      );
    } catch (e, stack) {
      debugPrint('Exception during getTransaction: $e');
      debugPrint('Stack trace: $stack');
      setState(() => _scannerActive = true);
    }
  }

  Future<void> _playGreetingSound(String customerName) async {
    try {
      final bffApiUrl =
          ref.read(configurationsNotifierProvider).environment.bffApiUrl;
      await _audio.play(
        UrlSource('$bffApiUrl/printer/audio?text=welcome, $customerName'),
        mode: PlayerMode.lowLatency,
      );
    } catch (e) {
      debugPrint('[_playGreetingSound] $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = transactionGetterViewmodelProvider;

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () => ref.invalidate(provider),
      skipLoadingOnRefresh: true,
      loading: (_) => const FullscreenProgressIndicator(),
      error: (error, stackTrace, defaultWidget) => SingleChildScrollView(
        child: SizedBox(
          width: 700.h,
          child: Column(
            spacing: 30.h,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Oopss!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFFf48395),
                  fontSize: 40.h,
                  fontWeight: FontWeight.w700,
                  shadows: textShadow,
                ),
              ),
              Text(
                error is Failure
                    ? switch (error) {
                        AppFailure() => error.message,
                        ParsingFailure() => '[ParsingFailure] ${error.message}',
                        NetworkFailure() => '[NetworkFailure] ${error.message}',
                        ServerFailure() => '[ServerFailure] ${error.message}',
                      }
                    : error.toString(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyColors.oldLavender,
                  fontSize: 20.h,
                  fontWeight: FontWeight.w500,
                  shadows: textShadow,
                ),
              ),
              ThemedButton.primary(
                onPressed: () => ref.invalidate(provider),
                title: 'TRY AGAIN',
              ),
            ],
          ),
        ),
      ),
      data: (data) => Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text.rich(
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 64.h,
                  fontWeight: FontWeight.w700,
                  height: 56 / 64,
                  shadows: textShadow,
                ),
                const TextSpan(
                  children: [
                    TextSpan(
                      text: 'Scan ',
                      style: TextStyle(color: Color(0xFFf48395)),
                    ),
                    TextSpan(
                      text: 'QR Code',
                      style: TextStyle(color: Color(0xFF46A0DF)),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.h),
              if (!_scannerActive)
                SizedBox.square(dimension: 340.h)
              else ...[
                SizedBox.square(
                  dimension: 340.h,
                  child: Builder(builder: (_) {
                    try {
                      return QrScannerView(
                        onQrCodeFound: _getTransaction,
                        width: 340.h,
                        height: 340.h,
                      );
                    } catch (e) {
                      return _CameraError(error: e);
                    }
                  }),
                ),
                SizedBox(height: 10.h),
                Text(
                  'Point the QR code inside the box to start scanning',
                  style: TextStyle(
                    color: MyColors.mineSharft,
                    fontWeight: FontWeight.w400,
                    fontSize: 20.h,
                  ),
                ),
              ],
              ThemedButton.tertiary(
                title: 'ENTER MANUALLY',
                onPressed: () async {
                  final code =
                      await showTransactionCodeInputDialog(context: context);
                  if (code == null) return;
                  _getTransaction(code);
                },
              ),
              ThemedButton.secondary(
                title: 'CANCEL',
                onPressed: widget.onCancelPressed,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CameraError extends StatelessWidget {
  const _CameraError({required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const ErrorMessage(
          message: 'QR Scanner cannot be used. Please enter manually.',
        ),
        Pressable(
          onTap: () => showDialog(
            context: context,
            builder: (context) => AlertDialog(
              content: Text(error.toString()),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('CLOSE'),
                )
              ],
            ),
          ),
          child: const Text(
            'See details',
            style: TextStyle(decoration: TextDecoration.underline),
          ),
        ),
      ],
    );
  }
}
