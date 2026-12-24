import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class NextButton extends ConsumerWidget {
  const NextButton({
    super.key,
    required this.currentPath,
    this.enabled = true,
    this.onPressedBeforeProceed,
    this.nextPageNameOverride,
  });

  final String currentPath;
  final bool enabled;
  final FutureOr<bool> Function()? onPressedBeforeProceed;
  final String? nextPageNameOverride;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editingPageSequence = ref.watch(getEditingPageSequenceProvider);

    final currentPageIndex =
        editingPageSequence.indexWhere((page) => page.path == currentPath);
    final nextPage = editingPageSequence
        .getRange(currentPageIndex + 1, editingPageSequence.length)
        .firstWhereOrNull((page) => page.enabled);

    final canGoNext = nextPage != null;
    final nextPageName = nextPageNameOverride ??
        (nextPage == null ? 'Lanjut' : 'Lanjut: ${nextPage.pageName}');

    return ThemedButton.primary(
      onPressed: enabled && canGoNext
          ? () async {
              if (onPressedBeforeProceed == null) {
                context.pushNamed(nextPage.path);
              } else {
                final shouldProceed = await onPressedBeforeProceed?.call();
                if (shouldProceed == true && context.mounted) {
                  context.pushNamed(nextPage.path);
                }
              }
            }
          : null,
      title: nextPageName,
      iconBuilder: (_, size, color) => Icon(
        Icons.arrow_forward,
        size: size,
        color: color,
      ),
      iconAlignment: IconAlignment.end,
    );
  }
}
