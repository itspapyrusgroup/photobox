import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/photo_file_model.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/header.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_photos_page/widgets/body.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_photos_page/widgets/footer.dart';
import 'package:papyrusphotobox/features/editing/view/widget/editor_page_wrapper.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';
import 'package:papyrusphotobox/features/order_editing_addons/viewmodel/order_editing_addons_viewmodel.dart';

class ChoosePhotosPage extends ConsumerStatefulWidget {
  const ChoosePhotosPage({super.key});

  @override
  ConsumerState<ChoosePhotosPage> createState() => _ChoosePhotosPageState();
}

class _ChoosePhotosPageState extends ConsumerState<ChoosePhotosPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setupSession();
      _startSessionListener();
      _downloadPhotos();
      _prefetchTimerAddons();
    });
  }

  void _setupSession() {
    final transaction =
        ref.read(photoboothWorkflowViewmodelProvider).transaction;
    ref.read(editingViewmodelProvider.notifier).setupSession(transaction);
  }

  Future<void> _downloadPhotos() async {
    await Future.delayed(const Duration(milliseconds: 100));

    final hasPhotos = ref.read(photoboothWorkflowViewmodelProvider
        .select((v) => v.capturedPhoto.isNotEmpty));
    if (hasPhotos) {
      final photos = ref.read(
          photoboothWorkflowViewmodelProvider.select((v) => v.capturedPhoto));
      _startEditingSession(photos);
      return;
    }

    final res = await ref
        .read(photoDownloadViewmodelProvider.notifier)
        .downloadPhotos();
    res.fold((l) => null, (r) => _startEditingSession(r));
  }

  void _startEditingSession(List<PhotoFileModel> photo) {
    ref
        .read(photoboothWorkflowViewmodelProvider.notifier)
        .setCapturedPhotos(photo);
    ref.read(editingViewmodelProvider.notifier)
      ..addCapturedPhotos(photo)
      ..startSessionTimer();
  }

  ProviderSubscription<bool> _startSessionListener() {
    return ref.listenManual(
      editingViewmodelProvider.select((v) => v.isSessionActive),
      (_, isSessionActive) {
        if (!isSessionActive) {
          _applyFreeAdditionalTime(ref);
        }
      },
    );
  }

  Future<void> _applyFreeAdditionalTime(WidgetRef ref) async {
    final hasFreeTimeExtension =
        ref.read(editingViewmodelProvider).hasFreeAdditionalSessionTime;
    if (!hasFreeTimeExtension) return;

    final timerExtensionSeconds =
        ref.read(editingViewmodelProvider).freeAdditionalSessionTimerSeconds;

    await showConfirmationDialog(
      context: ref.context,
      barrierDismissible: false,
      title: 'Yeay, bonus waktu!',
      subtitle: Duration(seconds: timerExtensionSeconds).inMinutes > 0
          ? 'Kamu dapat tambahan ${Duration(seconds: timerExtensionSeconds).inMinutes} menit gratis. Selamat mengedit!'
          : 'Kamu dapat tambahan ${Duration(seconds: timerExtensionSeconds).inSeconds} detik gratis. Selamat mengedit!',
      proceedText: 'Lanjut',
      onProceed: (dialogContext) => dialogContext.pop(),
    );

    ref
        .read(editingViewmodelProvider.notifier)
        .startSessionTimerWithFreeTimerExtension();
  }

  Future<void> _prefetchTimerAddons() async {
    try {
      await ref.read(getEditingTimerAddonsProvider.future);
    } on ServerFailure catch (_) {
    } catch (e) {
      debugPrint('[ChoosePhotosPage] Failed to prefetch addons. Retrying...');
      _prefetchTimerAddons();
    }
  }

  @override
  Widget build(BuildContext context) {
    return EditorPageWrapper(
      child: PageWrapper(
        child: Column(
          spacing: 30.h,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Header(),
            const Expanded(child: Body()),
            const Footer(),
          ],
        ),
      ),
    );
  }
}
