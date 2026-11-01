import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/tab_button.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';

class NavigationButtons extends ConsumerWidget {
  const NavigationButtons({
    super.key,
    this.liteModel = false,
  });

  final bool liteModel;

  void _onTap(WidgetRef ref, int index) {
    ref
        .read(configurationsViewmodelProvider.notifier)
        .setUiActiveTabIndex(index);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeTabIndex = ref.watch(
        configurationsViewmodelProvider.select((s) => s.ui.activeTabIndex));

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(30, 30, 0, 30).h,
      child: Column(
        spacing: 15.h,
        children: [
          TabButton(
            onTap: () => _onTap(ref, 0),
            icon: Icons.insert_link,
            title: 'ENVIRONMENT',
            liteMode: liteModel,
            isActive: activeTabIndex == 0,
          ),
          TabButton(
            onTap: () => _onTap(ref, 1),
            icon: Icons.photo_camera_back,
            title: 'CAMERA',
            liteMode: liteModel,
            isActive: activeTabIndex == 1,
          ),
          TabButton(
            onTap: () => _onTap(ref, 2),
            icon: Icons.print,
            title: 'PRINTER',
            liteMode: liteModel,
            isActive: activeTabIndex == 2,
          ),
        ],
      ),
    );
  }
}
