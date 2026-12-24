import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/widgets/canvas_view.dart';
import 'package:papyrusphotobox/core/widgets/editor_header.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/features/editing/model/editing_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/editing/model/edit_studio_tool.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/filter_selector.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/canvas_photo_settings.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_stickers_page/widgets/sticker_selector.dart';
import 'package:papyrusphotobox/features/editing/view/pages/edit_studio_page/studio_background_panel.dart';
import 'package:papyrusphotobox/features/editing/view/pages/edit_studio_page/studio_panels.dart';
import 'package:papyrusphotobox/features/editing/view/widget/editor_page_wrapper.dart';
import 'package:papyrusphotobox/features/editing/view/widget/next_button.dart';
import 'package:papyrusphotobox/features/editing/view/widget/prev_button.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

/// Satu layar edit dengan tab Filter / Latar / Stiker (konsep "Studio Kertas").
///
/// Menggantikan 4 halaman terpisah: pelanggan bisa bolak-balik antar alat tanpa pindah halaman, pratinjau selalu
/// terlihat di kiri. Tab Latar menggabungkan layout & background: memilih latar sekaligus menentukan layout
/// (susunan slot foto) dan mengisi foto terpilih ke slot secara otomatis, sehingga tahapannya menjadi
/// Pilih Foto -> Filter -> Latar -> Stiker -> selesai. Hanya isi tab yang sedang aktif yang dibangun, supaya
/// memori tab tidak menampung semua alat sekaligus.
class EditStudioPage extends ConsumerStatefulWidget {
  const EditStudioPage({super.key});

  @override
  ConsumerState<EditStudioPage> createState() => _EditStudioPageState();
}

class _EditStudioPageState extends ConsumerState<EditStudioPage> {
  EditStudioTool? _active;
  final Set<EditStudioTool> _started = {};
  bool _layoutsStarted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final tools = ref.read(editStudioToolsProvider);
      // Kanvas (layout bawaan) dibutuhkan tab Latar & Stiker: pasang listener layout sekali.
      if (tools.any((tool) => tool != EditStudioTool.filter)) {
        _ensureLayoutsListener();
      }
      if (tools.isNotEmpty) _activate(tools.first);
    });
  }

  void _ensureLayoutsListener() {
    if (_layoutsStarted) return;
    ref.read(editingViewmodelProvider.notifier).startLayoutsListener();
    _layoutsStarted = true;
  }

  void _activate(EditStudioTool tool) {
    if (tool != EditStudioTool.filter) _ensureLayoutsListener();

    if (!_started.contains(tool)) {
      final notifier = ref.read(editingViewmodelProvider.notifier);
      switch (tool) {
        case EditStudioTool.filter:
          notifier.startFilterCategoriesListener();
          _started.add(tool);
        case EditStudioTool.stickers:
          notifier.startStickerCategoriesListener();
          _started.add(tool);
        case EditStudioTool.background:
          // Latar memakai katalog gabungan; listener kategori per layout tidak diperlukan lagi.
          break;
      }
    }

    if (_active != tool) setState(() => _active = tool);
  }

  /// Arahkan ke tab Latar tanpa konfirmasi bila latar atau slot foto belum lengkap.
  Future<bool> _handleNext({
    required bool canProceed,
    required bool needsBackground,
    required bool needsLayout,
  }) async {
    if (canProceed) {
      final tools = ref.read(editStudioToolsProvider);
      final currentTool = _active ?? (tools.isEmpty ? null : tools.first);
      final currentIndex =
          currentTool == null ? -1 : tools.indexOf(currentTool);
      if (currentIndex >= 0 && currentIndex + 1 < tools.length) {
        _activate(tools[currentIndex + 1]);
        return false;
      }
      return true;
    }

    if (needsBackground || needsLayout) {
      _activate(EditStudioTool.background);
      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    final tools = ref.watch(editStudioToolsProvider);
    final service = ref.watch(
        deviceConfigurationsNotifierProvider.select((v) => v.serviceType));
    final active = _active ?? (tools.isEmpty ? null : tools.first);
    final nextTool = _nextToolAfter(tools, active);

    bool activeForCustomer(bool? flag) => isCustomerPlatform || (flag ?? false);
    final layoutActive = activeForCustomer(service?.layoutPageActive);
    final backgroundActive = activeForCustomer(service?.backgroundPageActive);

    final (layoutDone, backgroundDone, hasCanvas, hasSelectedCanvasPhoto) =
        ref.watch(editingViewmodelProvider.select((v) => (
              v.isLayoutPageCompleted,
              v.isBackgroundPageCompleted,
              v.canvases.isNotEmpty,
              v.ui.selectedCanvasPhoto != null,
            )));

    final needsLayout = layoutActive && !layoutDone;
    final needsBackground = backgroundActive && !backgroundDone;
    final screenWidth = MediaQuery.sizeOf(context).width.h;

    return EditorPageWrapper(
      child: PageWrapper(
        padding: const EdgeInsets.all(30).h,
        child: Column(
          spacing: 24.h,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const EditorHeader(),
            Expanded(
              child: active == null
                  ? const _Hint(
                      text: 'Tidak ada alat edit yang aktif untuk layanan ini.')
                  : Row(
                      spacing: 24.h,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Filter: pratinjau diberi lebih banyak ruang (±55%) agar semua foto terlihat utuh.
                        if (active == EditStudioTool.filter)
                          Expanded(
                            flex: 11,
                            child: _Preview(
                              tool: active,
                              backgroundActive: backgroundActive,
                            ),
                          )
                        else
                          LimitedBox(
                            maxWidth: screenWidth / 3,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                _Preview(
                                  tool: active,
                                  backgroundActive: backgroundActive,
                                ),
                                if (active == EditStudioTool.background &&
                                    backgroundActive &&
                                    hasSelectedCanvasPhoto)
                                  Positioned(
                                    left: 0,
                                    right: 0,
                                    bottom: 10.h,
                                    child: const Center(
                                      child: _PhotoAdjustBar(),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        // Fallback layanan lama yang hanya punya tab layout (tanpa latar):
                        // tetap tampilkan pengaturan foto kanvas.
                        if (active == EditStudioTool.background &&
                            !backgroundActive &&
                            hasSelectedCanvasPhoto)
                          SizedBox(
                            width: 300.h,
                            child: const CanvasPhotoSettings(),
                          ),
                        Expanded(
                          flex: active == EditStudioTool.filter ? 9 : 1,
                          child: Column(
                            spacing: 20.h,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _ToolTabs(
                                tools: tools,
                                active: active,
                                incomplete: {
                                  if (needsLayout || needsBackground)
                                    EditStudioTool.background,
                                },
                                onSelected: _activate,
                              ),
                              Expanded(
                                child: _ToolPanel(
                                  tool: active,
                                  hasCanvas: hasCanvas,
                                  backgroundActive: backgroundActive,
                                  applyLayoutFromBackground: layoutActive,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
            _Footer(
              activeTool: active,
              tools: tools,
              onSelectTool: _activate,
              hint: needsBackground
                  ? 'Pilih latar di tab Latar'
                  : needsLayout
                      ? 'Lengkapi semua slot foto di tab Latar'
                      : 'Semua siap. Lanjutkan kalau sudah puas.',
              hintIsWarning: needsLayout || needsBackground,
              nextButtonTitle: needsLayout || needsBackground
                  ? 'Lanjut: Edit Latar'
                  : nextTool == null
                      ? null
                      : 'Lanjut: ${nextTool.label}',
              onPressedBeforeProceed: () => _handleNext(
                canProceed: !needsLayout && !needsBackground,
                needsBackground: needsBackground,
                needsLayout: needsLayout,
              ),
            ),
          ],
        ),
      ),
    );
  }

  EditStudioTool? _nextToolAfter(
    List<EditStudioTool> tools,
    EditStudioTool? current,
  ) {
    if (current == null) return null;
    final index = tools.indexOf(current);
    return index >= 0 && index + 1 < tools.length ? tools[index + 1] : null;
  }
}

/// Pratinjau di kiri. Filter: foto terpilih dengan filter aktif (layout belum tentu terisi).
/// Latar: kanvas dengan latar hasil pilihan (atau kanvas layout pada layanan lama tanpa latar).
/// Alat lain: kanvas.
class _Preview extends StatelessWidget {
  const _Preview({required this.tool, required this.backgroundActive});

  final EditStudioTool tool;
  final bool backgroundActive;

  @override
  Widget build(BuildContext context) {
    return switch (tool) {
      EditStudioTool.filter => const FilterPreviewGrid(),
      EditStudioTool.background => backgroundActive
          ? const CanvasView(
              showStickers: false,
              enablePhotoSwitch: true,
              enablePhotoSetting: true,
            )
          : const CanvasView(
              showBackground: false,
              showPlaceholder: true,
              showStickers: false,
              enablePhotoSetting: true,
              enablePhotoRemove: true,
            ),
      EditStudioTool.stickers => const CanvasView(),
    };
  }
}

class _ToolPanel extends StatelessWidget {
  const _ToolPanel({
    required this.tool,
    required this.hasCanvas,
    required this.backgroundActive,
    required this.applyLayoutFromBackground,
  });

  final EditStudioTool tool;
  final bool hasCanvas;
  final bool backgroundActive;
  final bool applyLayoutFromBackground;

  @override
  Widget build(BuildContext context) {
    return switch (tool) {
      EditStudioTool.filter => const SingleChildScrollView(
          child: FilterSelector(),
        ),
      EditStudioTool.background => backgroundActive
          ? _CanvasPhotoPickerOrBackgroundPanel(
              applyLayout: applyLayoutFromBackground,
            )
          : hasCanvas
              ? const StudioLayoutPanel()
              : const _Hint(text: 'Selesaikan tab Latar dulu.'),
      EditStudioTool.stickers => hasCanvas
          ? const StickerSelector()
          : const _Hint(text: 'Pilih latar dulu di tab Latar.'),
    };
  }
}

class _CanvasPhotoPickerOrBackgroundPanel extends ConsumerWidget {
  const _CanvasPhotoPickerOrBackgroundPanel({required this.applyLayout});

  final bool applyLayout;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCanvasPhoto = ref.watch(
      editingViewmodelProvider.select((state) => state.ui.selectedCanvasPhoto),
    );

    if (selectedCanvasPhoto == null) {
      return StudioBackgroundPanel(applyLayout: applyLayout);
    }

    return Row(
      spacing: 16.h,
      children: [
        Expanded(
          child: _AvailablePhotoPicker(
            selectedCanvasPhoto: selectedCanvasPhoto,
          ),
        ),
        const Expanded(child: CanvasPhotoSettings()),
      ],
    );
  }
}

class _AvailablePhotoPicker extends ConsumerWidget {
  const _AvailablePhotoPicker({required this.selectedCanvasPhoto});

  final UiSelectedCanvasPhotoModel selectedCanvasPhoto;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photos = ref.watch(editingViewmodelProvider.select(
      (state) => state.filteredSelectedPhotos ?? state.selectedPhotos,
    ));

    return MyCard(
      padding: EdgeInsets.all(24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16.h,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Pilih foto untuk slot ini',
                  style: TextStyle(
                    fontSize: 22.h,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => ref
                    .read(editingViewmodelProvider.notifier)
                    .setUiSelectedCanvasPhoto(null),
                child: const Text('Kembali ke latar'),
              ),
            ],
          ),
          Expanded(
            child: photos.isEmpty
                ? const Center(child: Text('Belum ada foto yang dipilih.'))
                : GridView.builder(
                    itemCount: photos.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 12.h,
                      mainAxisSpacing: 12.h,
                      childAspectRatio: .8,
                    ),
                    itemBuilder: (context, index) {
                      final photo = photos[index];
                      return Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            ref.read(editingViewmodelProvider.notifier)
                              .setCanvasPhoto(
                                selectedCanvasPhoto.canvasIndex,
                                CanvasPhotoModel(
                                  id: selectedCanvasPhoto.photoIndex,
                                  imageByte: photo.fileBytes,
                                  settings: const CanvasPhotoSettingsModel(),
                                ),
                              );
                          },
                          borderRadius: BorderRadius.circular(12.h),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12.h),
                            child: Image.memory(
                              photo.fileBytes,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => const ColoredBox(
                                color: Color(0xFFE5E7EB),
                                child: Icon(Icons.broken_image_outlined),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _ToolTabs extends StatelessWidget {
  const _ToolTabs({
    required this.tools,
    required this.active,
    required this.incomplete,
    required this.onSelected,
  });

  final List<EditStudioTool> tools;
  final EditStudioTool active;
  final Set<EditStudioTool> incomplete;
  final ValueChanged<EditStudioTool> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(6.h),
      decoration: BoxDecoration(
        color: StudioColors.paperDark,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        spacing: 6.h,
        children: [
          for (final tool in tools)
            Expanded(
              child: _ToolTab(
                tool: tool,
                selected: tool == active,
                showDot: incomplete.contains(tool),
                onTap: () => onSelected(tool),
              ),
            ),
        ],
      ),
    );
  }
}

class _ToolTab extends StatelessWidget {
  const _ToolTab({
    required this.tool,
    required this.selected,
    required this.showDot,
    required this.onTap,
  });

  final EditStudioTool tool;
  final bool selected;
  final bool showDot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? StudioColors.paper : StudioColors.ink;

    return Semantics(
      button: true,
      selected: selected,
      label: tool.label,
      child: Material(
        color: selected ? StudioColors.ink : Colors.transparent,
        borderRadius: BorderRadius.circular(999),
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onTap,
          child: SizedBox(
            height: 64.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10.h,
              children: [
                Container(
                  width: 34.h,
                  height: 34.h,
                  decoration: BoxDecoration(
                    color: selected ? tool.color : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    tool.icon,
                    size: 22.h,
                    color: selected ? StudioColors.ink : foreground,
                  ),
                ),
                Text(
                  tool.label,
                  style: TextStyle(
                    color: foreground,
                    fontSize: 20.h,
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  ),
                ),
                if (showDot)
                  Container(
                    width: 10.h,
                    height: 10.h,
                    decoration: const BoxDecoration(
                      color: StudioColors.record,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({
    required this.activeTool,
    required this.tools,
    required this.onSelectTool,
    required this.hint,
    required this.hintIsWarning,
    required this.nextButtonTitle,
    required this.onPressedBeforeProceed,
  });

  final EditStudioTool? activeTool;
  final List<EditStudioTool> tools;
  final ValueChanged<EditStudioTool> onSelectTool;
  final String hint;
  final bool hintIsWarning;
  final String? nextButtonTitle;
  final Future<bool> Function() onPressedBeforeProceed;

  @override
  Widget build(BuildContext context) {
    final activeIndex = activeTool == null ? -1 : tools.indexOf(activeTool!);
    final previousTool = activeIndex > 0 ? tools[activeIndex - 1] : null;

    return Row(
      spacing: 24.h,
      children: [
        PrevButton(
          currentPath: AppPaths.editStudio.path,
          titleOverride:
              previousTool == null ? null : 'Kembali: ${previousTool.label}',
          onPressedOverride: previousTool == null
              ? null
              : () => onSelectTool(previousTool),
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10.h,
            children: [
              Icon(
                hintIsWarning
                    ? Icons.info_outline_rounded
                    : Icons.check_circle_outline_rounded,
                size: 26.h,
                color: hintIsWarning ? StudioColors.record : StudioColors.ink,
              ),
              Flexible(
                child: Text(
                  hint,
                  style: TextStyle(
                    color: StudioColors.inkSoft,
                    fontSize: 18.h,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        NextButton(
          currentPath: AppPaths.editStudio.path,
          onPressedBeforeProceed: onPressedBeforeProceed,
          nextPageNameOverride: nextButtonTitle,
        ),
      ],
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.all(24.h),
      decoration: BoxDecoration(
        color: StudioColors.paperDark,
        borderRadius: BorderRadius.circular(12.h),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: StudioColors.inkSoft,
          fontSize: 20.h,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Pill toolbar kecil yang mengambang di bawah pratinjau kanvas saat sebuah foto dipilih:
/// geser/cubit langsung pada foto di kanvas, Reset untuk kembali ke posisi awal, Selesai untuk
/// melepas pilihan. Tidak memakan ruang layout.
class _PhotoAdjustBar extends ConsumerWidget {
  const _PhotoAdjustBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(
        editingViewmodelProvider.select((v) => v.ui.selectedCanvasPhoto));
    if (selected == null) return const SizedBox.shrink();

    final settings = ref.watch(editingViewmodelProvider.select((v) => v
        .canvases
        .elementAtOrNull(selected.canvasIndex)
        ?.photos[selected.photoIndex]
        ?.settings));
    if (settings == null) return const SizedBox.shrink();

    final hasChanges = (settings.scale - 1).abs() > .001 ||
        settings.rotation.abs() > .001 ||
        settings.offset.distance > .5;

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6).h,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .96),
          borderRadius: BorderRadius.circular(999),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6.h,
          children: [
            Icon(Icons.open_with_rounded, size: 18.h, color: StudioColors.ink),
            Text(
              'Geser / cubit foto',
              style: TextStyle(
                color: StudioColors.ink,
                fontSize: 13.h,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 2.h),
            _AdjustAction(
              label: 'Reset',
              onTap: hasChanges
                  ? () => ref
                      .read(editingViewmodelProvider.notifier)
                      .setCanvasPhotoSettings(
                        selected.canvasIndex,
                        selected.photoIndex,
                        (old) => old.copyWith(
                          scale: 1.0,
                          rotation: 0.0,
                          offset: Offset.zero,
                        ),
                      )
                  : null,
            ),
            _AdjustAction(
              label: 'Selesai',
              primary: true,
              onTap: () => ref
                  .read(editingViewmodelProvider.notifier)
                  .setUiSelectedCanvasPhoto(null),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdjustAction extends StatelessWidget {
  const _AdjustAction({
    required this.label,
    this.onTap,
    this.primary = false,
  });

  final String label;
  final VoidCallback? onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor:
            primary ? StudioColors.paper : (enabled ? StudioColors.ink : null),
        backgroundColor: primary
            ? StudioColors.ink
            : (enabled ? StudioColors.paperDark : null),
        disabledForegroundColor: StudioColors.muted,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6).h,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: const StadiumBorder(),
        textStyle: TextStyle(fontSize: 13.h, fontWeight: FontWeight.w700),
      ),
      child: Text(label),
    );
  }
}
