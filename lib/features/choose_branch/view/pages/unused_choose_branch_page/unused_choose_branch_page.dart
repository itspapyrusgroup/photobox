import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/choose_branch/view/pages/unused_choose_branch_page/widgets/branch_list.dart';
import 'package:papyrusphotobox/features/choose_branch/view/pages/unused_choose_branch_page/widgets/headline.dart';
import 'package:papyrusphotobox/features/choose_branch/view/pages/unused_choose_branch_page/widgets/instruction.dart';

class UnusedChooseBranchPage extends StatelessWidget {
  const UnusedChooseBranchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageWrapper(
      child: Align(
        alignment: Alignment.center,
        child: SingleChildScrollView(
          child: Column(
            spacing: 50.h,
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(ImageAssets.papyrusLogoWide, height: 60.h),
              Column(
                spacing: 24.h,
                children: [
                  const Headline(),
                  const Instruction(),
                ],
              ),
              const BranchList(),
            ],
          ),
        ),
      ),
    );
  }
}
