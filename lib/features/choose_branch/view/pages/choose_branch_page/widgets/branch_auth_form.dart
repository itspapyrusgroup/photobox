import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/my_text_field.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/choose_branch/viewmodel/auth_viewmodel.dart';

class BranchAuthForm extends ConsumerStatefulWidget {
  const BranchAuthForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _BranchAuthFormFormState();
}

class _BranchAuthFormFormState extends ConsumerState<BranchAuthForm> {
  final _branchCodeLength = 4;
  final _verificationCodeLength = 6;

  final _formKey = GlobalKey<FormState>();
  late final _branchCodeController = TextEditingController();
  late final _verificationCodeController = TextEditingController();
  String _branchCode = '';
  String _verificationCode = '';

  @override
  void dispose() {
    _branchCodeController.dispose();
    _verificationCodeController.dispose();
    super.dispose();
  }

  void _onPressed() async {
    if (!_formKey.currentState!.validate()) return;

    FocusManager.instance.primaryFocus?.unfocus();
    final res = await ref.read(authViewmodelProvider.notifier).activateDevice(
          branchCode: int.parse(_branchCodeController.text),
          verificationCode: int.parse(_verificationCodeController.text),
        );
    if (!mounted) return;

    res.fold(
      (l) => showConfirmationDialog(
        context: context,
        title: 'Uhh ohh!',
        subtitle: l.message,
        proceedText: 'RETRY',
        onProceed: (dialogContext) => dialogContext.pop(),
      ),
      (r) => debugPrint('Verification success. Should redirect page.'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSubmitting =
        ref.watch(authViewmodelProvider.select((v) => v.isLoading));

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 30.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            spacing: 15.h,
            children: [
              MyTextField(
                controller: _branchCodeController,
                label: const Text('Branch Code'),
                hintText: 'E.g., 1234',
                keyboardType: TextInputType.number,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                showRequiredIndicator: true,
                maxLength: _branchCodeLength,
                onChanged: (value) => setState(() => _branchCode = value),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Cannot be empty';
                  } else if (value.length != _branchCodeLength) {
                    return 'Must be $_branchCodeLength digits';
                  }
                  return null;
                },
              ),
              MyTextField(
                controller: _verificationCodeController,
                label: const Text('Authentication Code'),
                hintText: 'E.g., 123456',
                keyboardType: TextInputType.number,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                showRequiredIndicator: true,
                maxLength: _verificationCodeLength,
                onChanged: (value) => setState(() => _verificationCode = value),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Cannot be empty';
                  } else if (value.length != _verificationCodeLength) {
                    return 'Must be $_verificationCodeLength digits';
                  }
                  return null;
                },
              ),
            ],
          ),
          ThemedButton.primary(
            onPressed: _branchCode.length == _branchCodeLength &&
                    _verificationCode.length == _verificationCodeLength &&
                    !isSubmitting
                ? _onPressed
                : null,
            title: isSubmitting ? 'VERIFYING...' : 'VERIFY',
          ),
        ],
      ),
    );
  }
}
