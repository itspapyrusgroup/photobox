import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/features/camera/viewmodel/camera_viewmodel.dart';
import 'package:papyrusphotobox/features/customer_home/model/home_theme.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/camera_disconnected.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/regular_capture_page.dart';
import 'package:papyrusphotobox/features/photos_capture/view/pages/photos_capture_page/widgets/selfie_studio_capture_page.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class PhotosCapturePage extends ConsumerStatefulWidget {
  const PhotosCapturePage({super.key});

  @override
  ConsumerState<PhotosCapturePage> createState() => _PhotosCapturePageState();
}

class _PhotosCapturePageState extends ConsumerState<PhotosCapturePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(photosCaptureViewmodelProvider.notifier)
        ..startSessionTimer()
        ..startCameraListener();
    });
  }

  @override
  Widget build(BuildContext context) {
    _startListener(context);
    final branchId = ref.watch(
      branchNotifierProvider.select((branch) => branch?.branchId ?? 0),
    );
    final theme = (ref.watch(homeThemeProvider(branchId)).valueOrNull ??
            HomeTheme.defaults)
        .forPage('capture');

    final isSelfieStudio = ref.watch(photoboothWorkflowViewmodelProvider
        .select((v) => v.transaction.serviceSettings.maxPhotos == null));

    final capturePage = isSelfieStudio
        ? const SelfieStudioCapturePage()
        : const RegularCapturePage();
    if (isLinuxPlatform) {
      final localCameraStatus = ref.watch(linuxGPhoto2CameraStatusProvider);
      if (localCameraStatus.isLoading) {
        return PageWrapper(
          backgroundColor: theme.background,
          gradientColor: theme.backgroundGradientColor,
          gradientRange: theme.backgroundGradientRange,
          gradientAngle: 160,
          child: FullscreenProgressIndicator(
            text: 'Checking local camera...',
          ),
        );
      }
      if (localCameraStatus.valueOrNull == true) {
        return _themedCapturePage(capturePage, theme);
      }
    }

    // Web cameras connect directly through WebUSB and do not use the
    // dedicated camera API's /api/camera/status endpoint.
    if (isWebPlatform) {
      return _themedCapturePage(capturePage, theme);
    }

    final provider = getCameraStatusProvider;

    return PageWrapper(
      backgroundColor: theme.background,
      gradientColor: theme.backgroundGradientColor,
      gradientRange: theme.backgroundGradientRange,
      gradientAngle: 160,
      child: AsyncValueWidget(
        value: ref.watch(provider),
        refreshAction: () => ref.invalidate(provider),
        skipLoadingOnRefresh: true,
        error: (error, _, defaultWidget) =>
            error is NetworkFailure || error is ServerFailure
                ? const Center(child: CameraDisconnected())
                : defaultWidget,
        data: (data) => capturePage,
      ),
    );
  }

  Widget _themedCapturePage(Widget child, ThemePageStyle theme) => PageWrapper(
        backgroundColor: theme.background,
        gradientColor: theme.backgroundGradientColor,
        gradientRange: theme.backgroundGradientRange,
        gradientAngle: 160,
        child: child,
      );

  void _startListener(BuildContext context) {
    ref.listen(
      photosCaptureViewmodelProvider.select((v) => v.isSessionActive),
      (_, isSessionActive) {
        if (!isSessionActive) {
          showConfirmationDialog(
            context: context,
            title: 'Uhh ohh!',
            subtitle: 'Your take photo session has ended.',
            proceedText: 'OK',
            onProceed: (dialogContext) => dialogContext.pop(),
          );
        }
      },
    );
  }
}
