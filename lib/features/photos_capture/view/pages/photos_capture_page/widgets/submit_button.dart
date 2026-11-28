import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/http.dart';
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
    if (!await _ensureCloudUpload()) return;
    updateTransactionNextStatus(ref, NextStatus.editPhoto);
    if (!mounted) return;
    ref.context.goNamed(AppPaths.thankCustomer.path);
  }

  Future<void> _goToEditing() async {
    _endSession(ref);
    if (!await _ensureCloudUpload()) return;
    updateTransactionNextStatus(ref, NextStatus.editPhoto);
    if (!mounted) return;
    ref.context.goNamed(AppPaths.choosePhotos.path);
  }

  /// Mode cloud: unggah foto ke server sebelum lanjut, dengan indikator dan opsi coba lagi.
  /// Mengembalikan false bila pengguna membatalkan setelah gagal (tetap di halaman ini).
  Future<bool> _ensureCloudUpload() async {
    final isCloud =
        ref.read(configurationsNotifierProvider).environment.cloudPhotos;
    if (!isCloud) return true;

    while (mounted) {
      showDialog<void>(
        context: ref.context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()),
      );
      Either<Failure, int> res;
      try {
        res = await uploadCapturedPhotosToCloud(ref);
      } catch (e) {
        res = Left(AppFailure(e.toString()));
      }
      if (!mounted) return false;
      Navigator.of(ref.context, rootNavigator: true).pop();
      if (res.isRight()) return true;

      final message = res.fold((l) => l.message, (_) => '');
      final retry = await showConfirmationDialog<bool>(
        context: ref.context,
        barrierDismissible: false,
        title: 'Upload foto gagal',
        subtitle: message,
        proceedText: 'COBA LAGI',
        onProceed: (dialogContext) => dialogContext.pop(true),
        onCancel: (dialogContext) => dialogContext.pop(false),
      );
      if (retry != true) return false;
    }
    return false;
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

    final countdown =
        !isSessionActive || isPhotosQuotaReached ? ' ($_seconds)' : '';

    return ThemedButton.primary(
      onPressed: (photosQuota == null && photosNotEmpty) ||
              !isSessionActive ||
              isPhotosQuotaReached
          ? () => _onPressed(ref, directEdit)
          : null,
      title: '${directEdit ? 'CHOOSE IMAGES' : 'COMPLETE'}$countdown',
      iconBuilder: (_, size, color) => Icon(
        Icons.arrow_forward,
        size: size,
        color: color,
      ),
      iconAlignment: IconAlignment.end,
    );
  }
}
