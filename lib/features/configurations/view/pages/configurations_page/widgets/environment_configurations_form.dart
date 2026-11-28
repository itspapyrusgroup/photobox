import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/my_text_field.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/camera/web_gphoto2_camera.dart';
import 'package:papyrusphotobox/features/configurations/model/environment_model.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';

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

  @override
  void initState() {
    super.initState();
    final env =
        ref.read(configurationsViewmodelProvider.select((v) => v.environment));
    _deviceIpController.text = env.deviceIp;
    _bffApiUrlController.text = env.bffApiUrl;
    _bffApiKeyController.text = env.bffApiKey;
    _cameraApiUrlController.text =
        isWebPlatform ? Uri.base.origin : env.cameraApiUrl;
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
      final folderName = await const WebGPhoto2Camera().choosePhotosDirectory();
      if (mounted) _photosPathController.text = folderName;
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not select local folder: $error')),
      );
    }
  }

  Widget _photosPathField() {
    final field = MyTextField(
      controller: _photosPathController,
      readOnly: isWebPlatform,
      label: const Text('Photos Path'),
      showRequiredIndicator: true,
      hintText: isWebPlatform
          ? 'E.g., photobox (relative to the web photo folder)'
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
    if (!isWebPlatform) return field;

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
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Simpan foto di cloud'),
                subtitle: const Text(
                  'Foto diunggah ke server lewat BFF (S3) dan dibaca dari sana, '
                  'tanpa Local Server. Matikan untuk cabang yang masih memakai Local Server.',
                ),
                value: _cloudPhotos,
                onChanged: (v) => setState(() => _cloudPhotos = v),
              ),
            ],
          ),
        ),
        ThemedButton.primary(
          onPressed: !isSaving ? _onSave : null,
          title: isSaving ? 'SAVING...' : 'SAVE',
        ),
      ],
    );
  }
}
