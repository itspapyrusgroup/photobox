import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/my_text_field.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/device_configurations/viewmodel/device_configurations_viewmodel.dart';

class BoothConfigurationForm extends ConsumerStatefulWidget {
  const BoothConfigurationForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _FormState();
}

class _FormState extends ConsumerState<BoothConfigurationForm> {
  final _formKey = GlobalKey<FormState>();
  late final _boothNameController = TextEditingController();

  @override
  void dispose() {
    _boothNameController.dispose();
    super.dispose();
  }

  void _onSave() async {
    if (!_formKey.currentState!.validate()) return;

    FocusManager.instance.primaryFocus?.unfocus();
    final result = await ref
        .read(boothNameSubmissionViewmodelProvider.notifier)
        .saveBoothName(_boothNameController.text);
    if (!mounted) return;

    result.fold(
      (l) => debugPrint('Save error: $l'),
      (r) => debugPrint('Save success. Should redirect page.'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSaving = ref
        .watch(boothNameSubmissionViewmodelProvider.select((v) => v.isLoading));

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 30.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MyTextField(
            controller: _boothNameController,
            label: const Text('Booth Name'),
            hintText: 'E.g., Booth 1',
            keyboardType: TextInputType.name,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            showRequiredIndicator: true,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Cannot be empty';
              }
              return null;
            },
          ),
          ThemedButton.primary(
            onPressed: !isSaving ? _onSave : null,
            title: isSaving ? 'SAVING...' : 'SAVE',
          ),
        ],
      ),
    );
  }
}
