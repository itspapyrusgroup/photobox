import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/footer_with_2_children.dart';
import 'package:papyrusphotobox/features/editing/view/widget/next_button.dart';
import 'package:papyrusphotobox/features/editing/view/widget/prev_button.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class Footer extends ConsumerWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canNext = ref.watch(
        editingViewmodelProvider.select((v) => v.isBackgroundPageCompleted));

    return FooterWith2Children(
      leftChild: PrevButton(currentPath: AppPaths.chooseBackground.path),
      rightChild: NextButton(
        enabled: canNext,
        currentPath: AppPaths.chooseBackground.path,
      ),
    );
  }
}
