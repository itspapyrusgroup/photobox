import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/footer_with_2_children.dart';
import 'package:papyrusphotobox/features/editing/view/widget/prev_button.dart';
import 'package:papyrusphotobox/features/editing/view/widget/next_button.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return FooterWith2Children(
      leftChild: PrevButton(currentPath: AppPaths.chooseStickers.path),
      rightChild: NextButton(currentPath: AppPaths.chooseStickers.path),
    );
  }
}
