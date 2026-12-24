import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class PrevButton extends ConsumerWidget {
  const PrevButton({
    super.key,
    required this.currentPath,
    this.enabled = true,
    this.titleOverride,
    this.onPressedOverride,
  });

  final String currentPath;
  final bool enabled;
  final String? titleOverride;
  final VoidCallback? onPressedOverride;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editingPageSequence = ref.watch(getEditingPageSequenceProvider);

    final currentPageIndex =
        editingPageSequence.indexWhere((page) => page.path == currentPath);
    final prevPage = editingPageSequence
        .getRange(0, currentPageIndex)
        .lastWhereOrNull((page) => page.enabled);

    final prevPageName = titleOverride ??
        (prevPage == null ? 'Kembali' : 'Kembali ke ${prevPage.pageName}');

    return ThemedButton.primary(
      onPressed: enabled
          ? (onPressedOverride ?? () => context.pop())
          : null,
      title: prevPageName,
      iconBuilder: (_, size, color) => Icon(
        Icons.arrow_back,
        size: size,
        color: color,
      ),
    );
  }
}
