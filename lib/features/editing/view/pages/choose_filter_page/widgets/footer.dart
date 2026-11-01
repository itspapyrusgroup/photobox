import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/footer_with_2_children.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/editing/view/widget/next_button.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(30, 0, 30, 30).h,
      child: FooterWith2Children(
        leftChild: ThemedButton.primary(
          onPressed: context.pop,
          title: 'BACK TO CHOOSE PHOTOS',
          iconBuilder: (_, size, color) => Icon(
            Icons.arrow_back,
            size: size,
            color: color,
          ),
        ),
        rightChild: NextButton(currentPath: AppPaths.chooseFilter.path),
      ),
    );
  }
}
