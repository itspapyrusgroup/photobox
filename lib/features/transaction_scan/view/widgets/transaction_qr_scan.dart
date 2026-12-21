import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/widgets/animated_multi_cross_fade.dart';
import 'package:papyrusphotobox/features/transaction_scan/view/widgets/greeting.dart';
import 'package:papyrusphotobox/features/transaction_scan/view/widgets/instruction.dart';
import 'package:papyrusphotobox/features/transaction_scan/view/widgets/scanner.dart';
import 'package:papyrusphotobox/features/transaction_scan/view/widgets/transaction_code_input_dialog.dart';

enum Step { instruction, scanner, greeting }

class TransactionQrScan<T> extends StatefulWidget {
  const TransactionQrScan({
    super.key,
    this.transactionCode,
    required this.transactionStatus,
    this.onTransactionStatusFound,
    this.onStartSessionButtonPressed,
    this.onBackButtonPressed,
    this.intsructionAdditionalWidget,
  });

  final String? transactionCode;
  final TransactionStatus transactionStatus;
  final void Function(TransactionModel transaction)? onTransactionStatusFound;
  final void Function()? onStartSessionButtonPressed;
  final void Function()? onBackButtonPressed;
  final Widget? intsructionAdditionalWidget;

  @override
  State<TransactionQrScan> createState() => _TransactionQrScanState();
}

class _TransactionQrScanState extends State<TransactionQrScan> {
  late Step _step =
      widget.transactionCode == null ? Step.instruction : Step.scanner;
  String customerName = '';

  /// Kode yang diketik dari layar awal. Scanner dibuat ulang dengan kode ini sehingga langsung diperiksa.
  String? _typedCode;

  Future<void> _typeCode() async {
    final code = await showTransactionCodeInputDialog(context: context);
    if (code == null || code.trim().isEmpty || !mounted) return;
    setState(() {
      _typedCode = code.trim();
      _step = Step.scanner;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedMultiCrossFade(
      duration: const Duration(seconds: 1),
      currentIndex: _step.index,
      children: [
        Instruction(
          onScanButtonPressed: () => setState(() {
            _typedCode = null;
            _step = Step.scanner;
          }),
          onTypeCodePressed: _typeCode,
          additionalWidget: widget.intsructionAdditionalWidget,
        ),
        Scanner(
          key: ValueKey('scanner-${_typedCode ?? widget.transactionCode ?? ''}'),
          initialTransactionCode: _typedCode ?? widget.transactionCode,
          transactionStatus: widget.transactionStatus,
          onCancelPressed: () => setState(() {
            _typedCode = null;
            _step = Step.instruction;
          }),
          onTransactionStatusFound: (transaction) async {
            widget.onTransactionStatusFound?.call(transaction);
            setState(() {
              _step = Step.greeting;
              customerName = transaction.customerName;
            });
          },
        ),
        Greeting(
          customerName: customerName,
          onStartButtonPressed: widget.onStartSessionButtonPressed,
          onBackButtonPressed: widget.onBackButtonPressed ??
              () => setState(() => _step = Step.instruction),
        ),
      ],
    );
  }
}
