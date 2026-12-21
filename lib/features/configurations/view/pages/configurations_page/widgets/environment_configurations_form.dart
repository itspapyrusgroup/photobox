import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:file_picker/file_picker.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/photos_folder.dart';
import 'package:papyrusphotobox/core/repositories/photobooth_workflow_repository.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/my_text_field.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/camera/web_gphoto2_camera.dart';
import 'package:papyrusphotobox/features/configurations/model/environment_model.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/cloud_capture_upload.dart';

class EnvironmentConfigurationsForm extends ConsumerStatefulWidget {
  const EnvironmentConfigurationsForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EnvironmentConfigurationsFormState();
}

class _EnvironmentConfigurationsFormState
    extends ConsumerState<EnvironmentConfigurationsForm> {
  final _formKey = GlobalKey<FormState>();
  late final _deviceIpController = TextEditingController();
  late final _bffApiUrlController = TextEditingController();
  late final _bffApiKeyController = TextEditingController();
  late final _cameraApiUrlController = TextEditingController();
  late final _cameraApiKeyController = TextEditingController();
  late final _photosPathController = TextEditingController();
  bool _cloudPhotos = false;
  bool _isRetryingCloudUpload = false;

  @override
  void initState() {
    super.initState();
    final env =
        ref.read(configurationsViewmodelProvider.select((v) => v.environment));
    _deviceIpController.text = env.deviceIp;
    _bffApiUrlController.text = env.bffApiUrl;
    _bffApiKeyController.text = env.bffApiKey;
    _cameraApiUrlController.text = env.cameraApiUrl;
    _cameraApiKeyController.text = env.cameraApiKey;
    _photosPathController.text = env.photosPath;
    _cloudPhotos = env.cloudPhotos;
  }

  @override
  void dispose() {
    _deviceIpController.dispose();
    _bffApiUrlController.dispose();
    _bffApiKeyController.dispose();
    _cameraApiUrlController.dispose();
    _cameraApiKeyController.dispose();
    _photosPathController.dispose();
    super.dispose();
  }

  void _onSave() async {
    if (!_formKey.currentState!.validate()) return;

    final res = await ref
        .read(environmentSubmissionViewmodelProvider.notifier)
        .saveEnvironment(EnvironmentModel(
          deviceIp: _deviceIpController.text,
          bffApiUrl: _bffApiUrlController.text,
          bffApiKey: _bffApiKeyController.text,
          cameraApiUrl: _cameraApiUrlController.text,
          cameraApiKey: _cameraApiKeyController.text,
          photosPath: _photosPathController.text,
          cloudPhotos: _cloudPhotos,
        ));
    if (!mounted) return;

    res.fold(
      (l) => debugPrint('Save error: $l'),
      (r) => showConfirmationDialog(
        context: context,
        title: 'Yippii!!',
        subtitle: 'Environment saved successfully.',
        proceedText: 'OK',
        onProceed: (dialogContext) => dialogContext.pop(),
      ),
    );
  }

  Future<void> _browsePhotosPath() async {
    try {
      if (isWindowsPlatform) {
        final selectedPath = await FilePicker.platform.getDirectoryPath();
        if (selectedPath != null && mounted) {
          _photosPathController.text = selectedPath;
        }
        return;
      }
      final folderName = await const WebGPhoto2Camera().choosePhotosDirectory();
      if (mounted) _photosPathController.text = folderName;
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not select local folder: $error')),
      );
    }
  }

  Future<void> _retryCloudUpload() async {
    final container = ProviderScope.containerOf(context, listen: false);
    if (!container
        .read(configurationsNotifierProvider)
        .environment
        .cloudPhotos) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Simpan konfigurasi cloud terlebih dahulu.'),
        ),
      );
      return;
    }

    setState(() => _isRetryingCloudUpload = true);
    try {
      await pendingCloudUpload;
      final savedFailure = container.read(cloudUploadFailureProvider);
      final folderPath = savedFailure != null
          ? null
          : isWebPlatform || isWindowsPlatform
              ? _activeTransactionPhotoFolder(container)
              : await _chooseLocalPhotosFolder();
      if (!mounted || (savedFailure == null && folderPath == null)) {
        return;
      }
      final result = savedFailure != null
          ? await uploadCapturedPhotosToCloud(
              container,
              transactionId: savedFailure.transactionId,
              localPaths: savedFailure.localPaths,
            )
          : await uploadLocalTransactionPhotosToCloud(
              container,
              folderPath: folderPath!,
            );
      if (!mounted) return;
      var uploadedCount = 0;
      final failure = result.fold((failure) => failure, (count) {
        uploadedCount = count;
        return null;
      });
      if (failure != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Upload ulang ke S3 gagal: ${failure.message}')),
        );
        return;
      }

      final transactionCode = savedFailure?.transactionCode ??
          container
              .read(photoboothWorkflowViewmodelProvider)
              .transaction
              .transactionCode;
      final statusUpdate = await container
          .read(photoboothWorkflowRepositoryProvider)
          .updateNextStatus(
            transactionCode: transactionCode,
            nextStatus: NextStatus.editPhoto,
          );
      if (!mounted) return;
      statusUpdate.fold(
        (failure) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Foto sudah diunggah, tetapi status admin gagal diperbarui: ${failure.message}',
            ),
          ),
        ),
        (_) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Upload S3 berhasil untuk $uploadedCount foto. Status transaksi diperbarui.',
            ),
          ),
        ),
      );
      if (statusUpdate.isRight()) {
        container.read(cloudUploadFailureProvider.notifier).state = null;
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Upload ulang ke S3 gagal: $error')),
      );
    } finally {
      if (mounted) setState(() => _isRetryingCloudUpload = false);
    }
  }

  Future<String?> _chooseLocalPhotosFolder() async {
    if (!isLinuxPlatform) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Pilih folder lokal hanya tersedia di Linux.')),
      );
      return null;
    }

    for (final command in [
      (
        'zenity',
        ['--file-selection', '--directory', '--title=Pilih folder foto']
      ),
      ('kdialog', ['--getexistingdirectory', '.', 'Pilih folder foto']),
    ]) {
      try {
        final result = await Process.run(command.$1, command.$2);
        if (result.exitCode == 0) {
          final path = (result.stdout as String).trim();
          return path.isEmpty ? null : path;
        }
        // Kode 1 berarti dialog dibatalkan. Kode lain mencoba pemilih berikutnya.
        if (result.exitCode == 1) return null;
      } on ProcessException {
        // Coba pemilih folder lain yang mungkin terpasang.
      }
    }

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
              'Pemilih folder tidak tersedia (pasang zenity atau kdialog).'),
        ),
      );
    }
    return null;
  }

  String? _activeTransactionPhotoFolder(ProviderContainer container) {
    final transactionCode = container
        .read(photoboothWorkflowViewmodelProvider)
        .transaction
        .transactionCode
        .trim();
    if (transactionCode.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaksi aktif tidak tersedia.')),
      );
      return null;
    }
    return container.read(photosFolderProvider(transactionCode));
  }

  Widget _photosPathField() {
    final canBrowsePhotosPath = isWindowsPlatform ||
        (isWebPlatform &&
            const WebGPhoto2Camera().supportsPhotosDirectoryPicker);
    final field = MyTextField(
      controller: _photosPathController,
      readOnly: canBrowsePhotosPath,
      label: const Text('Photos Path'),
      showRequiredIndicator: true,
      hintText: isWebPlatform
          ? 'E.g., photobox (relative to the web photo folder)'
          : isWindowsPlatform
              ? r'E.g., C:\Users\Name\Pictures\Photobox'
              : 'E.g., /photobox (home-relative on Linux)',
      keyboardType: TextInputType.url,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Cannot be empty';
        }
        return null;
      },
    );
    if (!isWindowsPlatform && !isWebPlatform) return field;
    if (!canBrowsePhotosPath) return field;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: field),
        FilledButton.icon(
          onPressed: _browsePhotosPath,
          icon: const Icon(Icons.folder_open),
          label: const Text('BROWSE'),
          style: FilledButton.styleFrom(
            backgroundColor: MyColors.lightWisteria,
            foregroundColor: MyColors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ).h,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6).h,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSaving = ref.watch(
        environmentSubmissionViewmodelProvider.select((v) => v.isLoading));

    return Column(
      spacing: 30.h,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Form(
          key: _formKey,
          child: Column(
            spacing: 15.h,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MyTextField(
                controller: _deviceIpController,
                label: const Text('Device IP (leave empty for auto detect)'),
                hintText: 'E.g., 192.168.1.23',
                keyboardType: TextInputType.text,
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              MyTextField(
                controller: _bffApiUrlController,
                label: const Text('BFF API URL'),
                showRequiredIndicator: true,
                hintText: 'E.g., http://192.168.1.1:3000/bff',
                keyboardType: TextInputType.url,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Cannot be empty';
                  }
                  return null;
                },
              ),
              MyTextField(
                controller: _bffApiKeyController,
                label: const Text('BFF API Key'),
                hintText: 'E.g., 123456789',
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              MyTextField(
                controller: _cameraApiUrlController,
                label: const Text('Camera API URL'),
                showRequiredIndicator: true,
                hintText: 'E.g., http://192.168.1.1:3000/camera',
                keyboardType: TextInputType.url,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Cannot be empty';
                  }
                  return null;
                },
              ),
              MyTextField(
                controller: _cameraApiKeyController,
                label: const Text('Camera API Key'),
                hintText: 'E.g., 123456789',
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
              _photosPathField(),
              Material(
                color: Colors.transparent,
                child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Simpan foto di cloud'),
                  subtitle: const Text(
                    'Foto diunggah ke server lewat BFF (S3) dan dibaca dari sana, '
                    'tanpa Local Server. Matikan untuk cabang yang masih memakai Local Server.',
                  ),
                  value: _cloudPhotos,
                  onChanged: (v) => setState(() => _cloudPhotos = v),
                ),
              ),
            ],
          ),
        ),
        ThemedButton.primary(
          onPressed: !isSaving ? _onSave : null,
          title: isSaving ? 'SAVING...' : 'SAVE',
        ),
        if (_cloudPhotos)
          ThemedButton.secondary(
            onPressed: _isRetryingCloudUpload ? null : _retryCloudUpload,
            title:
                _isRetryingCloudUpload ? 'UPLOADING...' : 'UPLOAD ULANG KE S3',
          ),
      ],
    );
  }
}
