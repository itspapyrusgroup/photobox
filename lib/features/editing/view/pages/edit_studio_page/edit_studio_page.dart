import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/canvas_view.dart';
import 'package:papyrusphotobox/core/widgets/editor_header.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/editing/model/edit_studio_tool.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_background_page/widgets/background_selector.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/filter_selector.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/filtered_photo_list.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/canvas_photo_settings.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/layout_list.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/photo_list.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_stickers_page/widgets/sticker_selector.dart';
import 'package:papyrusphotobox/features/editing/view/widget/editor_page_wrapper.dart';
import 'package:papyrusphotobox/features/editing/view/widget/next_button.dart';
import 'package:papyrusphotobox/features/editing/view/widget/prev_button.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

/// Satu layar edit dengan tab Filter / Layout / Latar / Stiker (konsep "Studio Kertas").
///
/// Menggantikan 4 halaman terpisah: pelanggan bisa bolak-balik antar alat tanpa pindah halaman, pratinjau selalu
/// terlihat di kiri. Widget tiap alat memakai ulang widget halaman lama, jadi perilakunya (filter LUT, drag foto ke
/// slot, background per layout, stiker) tetap sama. Hanya isi tab yang sedang aktif yang dibangun, supaya memori tab
/// tidak menampung keempat alat sekaligus.
class EditStudioPage extends ConsumerStatefulWidget {
  const EditStudioPage({super.key});

  @override
  ConsumerState<EditStudioPage> createState() => _EditStudioPageState();
}

class _EditStudioPageState extends ConsumerState<EditStudioPage> {
  EditStudioTool? _active;
  final Set<EditStudioTool> _started = {};
  int? _backgroundListenerLayoutId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final tools = ref.read(editStudioToolsProvider);
      // Layout bawaan untuk setiap kanvas dipasang saat daftar layout termuat (sama seperti halaman layout lama).
      if (tools.contains(EditStudioTool.layout)) {
        ref.read(editingViewmodelProvider.notifier).startLayoutsListener();
        _started.add(EditStudioTool.layout);
      }
      if (tools.isNotEmpty) _activate(tools.first);
    });
  }

  void _activate(EditStudioTool tool) {
    final notifier = ref.read(editingViewmodelProvider.notifier);

    if (!_started.contains(tool)) {
      switch (tool) {
        case EditStudioTool.filter:
          notifier.startFilterCategoriesListener();
          _started.add(tool);
        case EditStudioTool.stickers:
          notifier.startStickerCategoriesListener();
          _started.add(tool);
        case EditStudioTool.layout:
          notifier.startLayoutsListener();
          _started.add(tool);
        case EditStudioTool.background:
          // Dipasang di bawah, per layout.
          break;
      }
    }

    // Kategori background bergantung pada layout kanvas: pasang ulang bila layout berubah sejak terakhir dibuka.
    if (tool == EditStudioTool.background) {
      final state = ref.read(editingViewmodelProvider);
      final layoutId = state.canvases
          .elementAtOrNull(state.ui.selectedCanvasIndex)
          ?.layout
          .layoutId;
      if (layoutId != null && layoutId != _backgroundListenerLayoutId) {
        notifier.startBackgroundCategoriesListener();
        _backgroundListenerLayoutId = layoutId;
      }
    }

    if (_active != tool) setState(() => _active = tool);
  }

  @override
  Widget build(BuildContext context) {
    final tools = ref.watch(editStudioToolsProvider);
    final active = _active ?? (tools.isEmpty ? null : tools.first);
    final (layoutDone, backgroundDone, hasCanvas, hasSelectedCanvasPhoto) =
        ref.watch(editingViewmodelProvider.select((v) => (
              v.isLayoutPageCompleted,
              v.isBackgroundPageCompleted,
              v.canvases.isNotEmpty,
              v.ui.selectedCanvasPhoto != null,
            )));

    final needsLayout = tools.contains(EditStudioTool.layout) && !layoutDone;
    final needsBackground =
        tools.contains(EditStudioTool.background) && !backgroundDone;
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
                        LimitedBox(
                          maxWidth: screenWidth / 3,
                          child: _Preview(tool: active),
                        ),
                        if (active == EditStudioTool.layout &&
                            hasSelectedCanvasPhoto)
                          SizedBox(
                            width: 300.h,
                            child: const CanvasPhotoSettings(),
                          ),
                        Expanded(
                          child: Column(
                            spacing: 20.h,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _ToolTabs(
                                tools: tools,
                                active: active,
                                incomplete: {
                                  if (needsLayout) EditStudioTool.layout,
                                  if (needsBackground)
                                    EditStudioTool.background,
                                },
                                onSelected: _activate,
                              ),
                              Expanded(
                                child: _ToolPanel(
                                  tool: active,
                                  hasCanvas: hasCanvas,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
            _Footer(
              canProceed: !needsLayout && !needsBackground,
              hint: needsLayout
                  ? 'Lengkapi semua slot foto di tab Layout'
                  : needsBackground
                      ? 'Pilih latar di tab Latar'
                      : 'Semua siap. Lanjutkan kalau sudah puas.',
              hintIsWarning: needsLayout || needsBackground,
            ),
          ],
        ),
      ),
    );
  }
}

/// Pratinjau di kiri. Filter: foto terpilih dengan filter aktif (layout belum tentu terisi). Alat lain: kanvas.
class _Preview extends StatelessWidget {
  const _Preview({required this.tool});

  final EditStudioTool tool;

  @override
  Widget build(BuildContext context) {
    return switch (tool) {
      EditStudioTool.filter => Container(
          decoration: BoxDecoration(
            color: StudioColors.paperDark,
            borderRadius: BorderRadius.circular(12.h),
          ),
          padding: EdgeInsets.symmetric(vertical: 24.h),
          child: const FilteredPhotoList(),
        ),
      EditStudioTool.layout => const CanvasView(
          showBackground: false,
          showPlaceholder: true,
          showStickers: false,
          enablePhotoSetting: true,
          enablePhotoRemove: true,
        ),
      EditStudioTool.background => const CanvasView(showStickers: false),
      EditStudioTool.stickers => const CanvasView(),
    };
  }
}

class _ToolPanel extends StatelessWidget {
  const _ToolPanel({required this.tool, required this.hasCanvas});

  final EditStudioTool tool;
  final bool hasCanvas;

  @override
  Widget build(BuildContext context) {
    return switch (tool) {
      EditStudioTool.filter => const SingleChildScrollView(
          child: FilterSelector(),
        ),
      EditStudioTool.layout => Column(
          spacing: 15.h,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            LayoutList(),
            Expanded(child: PhotoList()),
          ],
        ),
      EditStudioTool.background => hasCanvas
          ? const BackgroundSelector()
          : const _Hint(text: 'Pilih layout dulu di tab Layout.'),
      EditStudioTool.stickers => hasCanvas
          ? const StickerSelector()
          : const _Hint(text: 'Pilih layout dulu di tab Layout.'),
    };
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
    required this.canProceed,
    required this.hint,
    required this.hintIsWarning,
  });

  final bool canProceed;
  final String hint;
  final bool hintIsWarning;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 24.h,
      children: [
        PrevButton(currentPath: AppPaths.editStudio.path),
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
          enabled: canProceed,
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
