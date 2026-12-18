import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/features/customer_home/model/home_theme.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/http.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/cloud_capture_upload.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class SubmitButton extends ConsumerStatefulWidget {
  const SubmitButton({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SubmitButtonState();
}

class _SubmitButtonState extends ConsumerState<SubmitButton> {
  Timer? _timer;
  int _seconds = 10;

  @override
  void initState() {
    super.initState();
    _startListener();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startListener() {
    ref.listenManual(
      photosCaptureViewmodelProvider,
      (_, next) {
        if (_timer?.isActive == true) return;

        final isSessionActive = next.isSessionActive;
        final isPhotosQuotaReached = next.isPhotosQuotaReached;

        if (!isSessionActive || isPhotosQuotaReached) {
          _startTimer();
        }
      },
    );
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
    final directEdit = ref.watch(deviceConfigurationsNotifierProvider
        .select((v) => v.serviceType?.directEdit == true));

    if (directEdit) {
      _goToEditing();
    } else {
      _completeSession();
    }
  }

  void _onPressed(WidgetRef ref, bool directEdit) {
    if (directEdit) {
      _showGoToEditingConfirmationDialog();
    } else {
      _showCompleteSessionConfirmationDialog();
    }
  }

  void _showCompleteSessionConfirmationDialog() {
    showConfirmationDialog(
      context: ref.context,
      title: 'Coution!',
      subtitle: 'Are you sure you want to complete your Take Pictures session?',
      proceedText: 'YES',
      onProceed: (dialogContext) {
        dialogContext.pop();
        _completeSession();
      },
      onCancel: (dialogContext) => dialogContext.pop(),
    );
  }

  void _showGoToEditingConfirmationDialog() {
    showConfirmationDialog(
      context: ref.context,
      title: 'Coution!',
      subtitle:
          'Are you sure you want to complete your Take Pictures session and continue to Editing Session?',
      proceedText: 'YES',
      onProceed: (dialogContext) {
        dialogContext.pop();
        _goToEditing();
      },
      onCancel: (dialogContext) => dialogContext.pop(),
    );
  }

  Future<void> _completeSession() async {
    _endSession(ref);
    _startUploadAndStatus();
    if (!mounted) return;
    ref.context.goNamed(AppPaths.thankCustomer.path);
  }

  Future<void> _goToEditing() async {
    _endSession(ref);
    _startUploadAndStatus();
    if (!mounted) return;
    ref.context.goNamed(AppPaths.choosePhotos.path);
  }

  /// Mode cloud: foto diunggah di latar belakang tanpa indikator dan tanpa menahan layar
  /// (status EDIT_PHOTO diubah setelah unggahan selesai). Mode lain: ubah status seperti biasa.
  void _startUploadAndStatus() {
    final isCloud =
        ref.read(configurationsNotifierProvider).environment.cloudPhotos;
    if (!isCloud) {
      updateTransactionNextStatus(ref, NextStatus.editPhoto);
      return;
    }
    final code = ref.read(photoboothWorkflowViewmodelProvider
        .select((v) => v.transaction.transactionCode));
    unawaited(startBackgroundCloudUpload(
      ProviderScope.containerOf(ref.context, listen: false),
      transactionCode: code,
    ));
  }

  void _endSession(WidgetRef ref) {
    _timer?.cancel();
    ref.read(photosCaptureViewmodelProvider.notifier).endSession();
  }

  @override
  Widget build(BuildContext context) {
    final (
      isSessionActive,
      isPhotosQuotaReached,
      photosQuota,
      photosNotEmpty,
    ) = ref.watch(photosCaptureViewmodelProvider.select((v) => (
          v.isSessionActive,
          v.isPhotosQuotaReached,
          v.photosQuota,
          v.capturedPhotoPaths.isNotEmpty
        )));
    final directEdit = ref.watch(deviceConfigurationsNotifierProvider
        .select((v) => v.serviceType?.directEdit == true));
    final branchId = ref.watch(
      branchNotifierProvider.select((branch) => branch?.branchId ?? 0),
    );
    final theme = (ref.watch(homeThemeProvider(branchId)).valueOrNull ??
            HomeTheme.defaults)
        .forPage('capture');

    final countdown =
        !isSessionActive || isPhotosQuotaReached ? ' ($_seconds)' : '';

    return ThemedButton.primary(
      onPressed: (photosQuota == null && photosNotEmpty) ||
              !isSessionActive ||
              isPhotosQuotaReached
          ? () => _onPressed(ref, directEdit)
          : null,
      title: '${directEdit ? 'CHOOSE IMAGES' : 'COMPLETE'}$countdown',
      overrideEnabledBackgroundColor: theme.button,
      overrideTextStyle: TextStyle(color: theme.buttonText),
      iconBuilder: (_, size, color) => Icon(
        Icons.arrow_forward,
        size: size,
        color: color,
      ),
      iconAlignment: IconAlignment.end,
    );
  }
}
