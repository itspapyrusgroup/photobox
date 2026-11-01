import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/clear_persistent_data_dialog.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/features/choose_branch/view/pages/choose_branch_page/widgets/body.dart';

class ChooseBranchPage extends StatelessWidget {
  const ChooseBranchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: PageWrapper(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(80).h,
              child: Center(
                child: SizedBox(
                  width: 800.h,
                  child: const Body(),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 40.h,
          left: 40.h,
          child: Pressable(
            onTap: () => showClearPersistentDataDialog(context),
            slop: const EdgeInsets.all(15).h,
            child: Icon(CupertinoIcons.gear, size: 40.h),
          ),
        ),
      ],
    );
  }
}
