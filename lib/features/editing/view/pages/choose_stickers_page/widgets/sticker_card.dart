import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class StickerCard extends ConsumerWidget {
  const StickerCard({
    super.key,
    required this.imagePath,
    this.onTap,
  });

  final String imagePath;
  final void Function(Uint8List imageBytes)? onTap;

  // Inside your _StickerEditorState class or ConsumerWidget
  void _onDragUpdate(WidgetRef ref, DragUpdateDetails details) {
    final RenderBox? renderBox = ref.context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    // Convert global position to local coordinates
    final localPosition = renderBox.globalToLocal(details.globalPosition);

    // Then pass the converted position to your notifier
    ref
        .read(editingViewmodelProvider.notifier)
        .setUiSelectedStickerDragPosition(localPosition);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getDocumentProvider(imagePath);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: MyColors.white,
        border: Border.all(
          color: MyColors.jumbo.withValues(alpha: 0.12),
          width: 1.h,
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 24.h,
            color: Colors.black.withValues(alpha: .05),
            offset: Offset(0.h, 0.h),
            spreadRadius: 0.h,
          ),
        ],
      ),
      child: AspectRatio(
        aspectRatio: 1 / 1,
        child: AsyncValueWidget(
          value: ref.watch(provider),
          refreshAction: () => ref.invalidate(provider),
          skipLoadingOnRefresh: true,
          data: (data) => Padding(
            padding: const EdgeInsets.all(44).h,
            child: GestureDetector(
              onTap: () => onTap?.call(data),
              child: LongPressDraggable<Uint8List>(
                data: data!,
                feedback: Image.memory(
                  data,
                  width: 120.h,
                  height: 120.h,
                  cacheWidth: 120.h.toInt(),
                  cacheHeight: 120.h.toInt(),
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Image.asset(
                    ImageAssets.placeholder,
                    width: 120.h,
                    height: 120.h,
                    fit: BoxFit.cover,
                  ),
                ),
                childWhenDragging: Opacity(
                  opacity: 0.2,
                  child: Image.memory(
                    data,
                    width: 120.h,
                    height: 120.h,
                    cacheWidth: 120.h.toInt(),
                    cacheHeight: 120.h.toInt(),
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => Image.asset(
                      ImageAssets.placeholder,
                      width: 120.h,
                      height: 120.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                onDragUpdate: (details) => _onDragUpdate(ref, details),
                child: Image.memory(
                  data,
                  width: 120.h,
                  height: 120.h,
                  cacheWidth: 120.h.toInt(),
                  cacheHeight: 120.h.toInt(),
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Image.asset(
                    ImageAssets.placeholder,
                    width: 120.h,
                    height: 120.h,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
