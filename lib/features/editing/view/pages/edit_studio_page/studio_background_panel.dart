import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/core/widgets/selectable_box.dart';
import 'package:papyrusphotobox/core/widgets/toggle_button.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/features/editing/model/background_option.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_background_page/widgets/background_card.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/background_catalog.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

/// Panel tab "Latar": pelanggan hanya memilih latar. Latar yang dipilih sekaligus menentukan
/// layout kanvas (template slot foto) yang dipakai latar tersebut, lalu foto terpilih diisi ke
/// slot secara otomatis — tidak ada lagi langkah memilih layout terpisah.
class StudioBackgroundPanel extends ConsumerStatefulWidget {
  const StudioBackgroundPanel({
    super.key,
    required this.applyLayout,
  });

  /// True bila latar juga menentukan layout + mengisi foto ke slot (alur pelanggan).
  /// False untuk layanan lama yang hanya mengaktifkan tab latar tanpa layout.
  final bool applyLayout;

  @override
  ConsumerState<StudioBackgroundPanel> createState() =>
      _StudioBackgroundPanelState();
}

class _StudioBackgroundPanelState extends ConsumerState<StudioBackgroundPanel> {
  String? _applyingKey;

  String _optionKey(BackgroundOption option) =>
      '${option.layout.layoutId}:${option.background.layoutBackgroundId}';

  Future<void> _select(BackgroundOption option) async {
    if (_applyingKey != null) return;

    if (widget.applyLayout && !await _confirmPhotoCount(option)) return;
    if (!mounted) return;

    final canvasIndex = ref
        .read(editingViewmodelProvider.select((v) => v.ui.selectedCanvasIndex));
    setState(() => _applyingKey = _optionKey(option));
    try {
      final notifier = ref.read(editingViewmodelProvider.notifier);
      if (widget.applyLayout) {
        await notifier.applyBackgroundWithLayout(
          canvasIndex: canvasIndex,
          layout: option.layout,
          background: option.background,
        );
      } else {
        await notifier.setCanvasBackground(canvasIndex, option.background);
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menerapkan latar: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _applyingKey = null);
    }
  }

  /// Bila jumlah slot foto layout latar tidak sama dengan jumlah foto terpilih, pelanggan diberi
  /// tahu dulu: berapa foto yang akan tampil (atau bahwa sebagian foto dipakai berulang) sebelum
  /// latar diterapkan. Mengembalikan true bila boleh lanjut.
  Future<bool> _confirmPhotoCount(BackgroundOption option) async {
    final state = ref.read(editingViewmodelProvider);
    final selectedPhotos =
        (state.filteredSelectedPhotos ?? state.selectedPhotos).length;
    if (selectedPhotos == 0) return true;

    final canvasIndex = state.ui.selectedCanvasIndex;
    final currentSlots = totalPhotoSlots(
      state.canvases.map((canvas) => canvas.layout),
    );
    final layoutsWithOption = <LayoutModel>[
      for (var i = 0; i < state.canvases.length; i++)
        i == canvasIndex ? option.layout : state.canvases[i].layout,
    ];
    final totalSlots = totalPhotoSlots(layoutsWithOption);
    // Ganti latar dengan jumlah slot yang sama tidak mengubah foto yang tampil: tidak perlu
    // konfirmasi ulang.
    if (totalSlots == currentSlots) return true;
    if (totalSlots == selectedPhotos) return true;

    final fewerSlots = totalSlots < selectedPhotos;
    final confirmed = await showConfirmationDialog<bool>(
      context: context,
      title: fewerSlots
          ? 'Hanya $totalSlots foto yang tampil'
          : 'Foto akan dipakai berulang',
      subtitle: fewerSlots
          ? 'Latar ini punya $totalSlots slot foto, sedangkan kamu memilih '
              '$selectedPhotos foto. Hanya $totalSlots foto yang akan tampil '
              'di kanvas.'
          : 'Latar ini punya $totalSlots slot foto, sedangkan kamu memilih '
              '$selectedPhotos foto. Beberapa foto akan dipakai berulang untuk '
              'mengisi semua slot.',
      proceedText: 'Pakai Latar Ini',
      cancelText: 'Batal',
      onProceed: (dialogContext) => Navigator.of(dialogContext).pop(true),
      onCancel: (dialogContext) => Navigator.of(dialogContext).pop(false),
    );
    return confirmed == true;
  }

  @override
  Widget build(BuildContext context) {
    final catalog = ref.watch(backgroundCatalogProvider);
    final selectedPhotosCount = ref.watch(editingViewmodelProvider
        .select((v) => (v.filteredSelectedPhotos ?? v.selectedPhotos).length));
    final canvasCount = ref
        .watch(editingViewmodelProvider.select((v) => v.canvases.length));
    final canvasSize = ref.watch(
        photoboothWorkflowViewmodelProvider.select(
            (v) => v.transaction.serviceSettings.canvasSize));
    final selectedCategoryId = ref.watch(
        editingViewmodelProvider.select((v) => v.ui.selectedBackgroundCategoryId));
    final selectedLayoutId = ref.watch(editingViewmodelProvider.select(
        (v) => v.canvases
            .elementAtOrNull(v.ui.selectedCanvasIndex)
            ?.layout
            .layoutId));
    final selectedBackgroundId = ref.watch(editingViewmodelProvider.select(
        (v) => v.canvases
            .elementAtOrNull(v.ui.selectedCanvasIndex)
            ?.background
            ?.layoutBackground
            .backgroundId));

    return AsyncValueWidget<List<LayoutBackgroundOffer>>(
      value: catalog,
      refreshAction: () => ref.invalidate(backgroundCatalogProvider),
      skipLoadingOnRefresh: true,
      data: (offers) {
        final options = resolveBackgroundOptions(
          offers: offers,
          selectedPhotos: selectedPhotosCount,
          canvasCount: canvasCount,
          canvasSize: canvasSize,
        );

        final categories = <int, String>{};
        for (final option in options) {
          final background = option.background;
          final id = background.backgroundCategoryId;
          if (id <= 0) continue;
          categories.putIfAbsent(
            id,
            () => background.categoryName.isEmpty
                ? 'Kategori $id'
                : background.categoryName,
          );
        }
        final effectiveCategoryId = categories.containsKey(selectedCategoryId)
            ? selectedCategoryId
            : categories.keys.firstOrNull;
        final visible = effectiveCategoryId == null
            ? options
            : [
                for (final option in options)
                  if (option.background.backgroundCategoryId ==
                      effectiveCategoryId)
                    option,
              ];

        return MyCard(
          padding: const EdgeInsets.symmetric(vertical: 30).h,
          child: Column(
            spacing: 20.h,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 30).h,
                child: Row(
                  spacing: 30.h,
                  children: [
                    Text(
                      'Latar',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 24.h,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (categories.isNotEmpty)
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.only(right: 30).h,
                          child: Row(
                            spacing: 14.h,
                            children: [
                              for (final entry in categories.entries)
                                ToggleButton(
                                  onTap: () => ref
                                      .read(editingViewmodelProvider.notifier)
                                      .setUiSelectedBackgroundCategoryId(
                                          entry.key),
                                  title: entry.value,
                                  isActive: entry.key == effectiveCategoryId,
                                ),
                            ],
                          ),
                        ),
                      )
                    else
                      const Spacer(),
                  ],
                ),
              ),
              if (widget.applyLayout)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30).h,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 12)
                            .h,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: .04),
                      borderRadius: BorderRadius.circular(12.h),
                    ),
                    child: Row(
                      spacing: 10.h,
                      children: [
                        Icon(
                          Icons.swap_horiz_rounded,
                          size: 22.h,
                          color: Colors.black54,
                        ),
                        Expanded(
                          child: Text.rich(
                            TextSpan(
                              children: [
                                const TextSpan(
                                  text: 'Tarik foto ke kolom lain untuk '
                                      'memindahkan/menukar posisi. ',
                                ),
                                TextSpan(
                                  text: 'Ketuk foto',
                                  style: TextStyle(color: Colors.blue.shade700),
                                ),
                                const TextSpan(
                                  text: ' untuk menggeser atau pinch-zoom '
                                      'agar pas dengan latar, lalu tekan Selesai.',
                                ),
                              ],
                            ),
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 14.h,
                              height: 1.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              Expanded(
                child: visible.isEmpty
                    ? Center(
                        child: Text(
                          'Belum ada latar untuk dipilih.',
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 18.h,
                          ),
                        ),
                      )
                    : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 30).h,
                        itemCount: visible.length,
                        separatorBuilder: (_, __) => SizedBox(width: 14.h),
                        itemBuilder: (context, index) {
                          final option = visible[index];
                          final applyingKey = _optionKey(option);
                          final isSelected =
                              option.layout.layoutId == selectedLayoutId &&
                                  option.background.backgroundId ==
                                      selectedBackgroundId;
                          return Pressable(
                            onTap: _applyingKey != null
                                ? null
                                : () => _select(option),
                            child: SelectableBox(
                              isSelected: isSelected,
                              useBoxShadowOnSelected: true,
                              child: Stack(
                                children: [
                                  BackgroundCard(
                                      imagePath: option.background.imageUrl),
                                  if (_applyingKey == applyingKey)
                                    const Positioned.fill(
                                      child: ColoredBox(
                                        color: Colors.black38,
                                        child: Center(
                                          child: CircularProgressIndicator(
                                              color: Colors.white),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
