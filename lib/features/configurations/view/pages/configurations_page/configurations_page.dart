import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/page_header_with_back_button.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/camera_configurations_body.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/environment_configurations_body.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/navigation_buttons.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/printer_configurations_body.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';

class ConfigurationsPage extends ConsumerWidget {
  const ConfigurationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isWideScreen = MediaQuery.sizeOf(context).width.h > 1080.h;

    final activeTabIndex = ref.watch(
        configurationsViewmodelProvider.select((s) => s.ui.activeTabIndex));

    return PageWrapper(
      padding: const EdgeInsets.only(top: 30).h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PageHeaderWithBackButton(),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                NavigationButtons(liteModel: !isWideScreen),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(30).h,
                    child: const [
                      EnvironmentConfigurationsBody(),
                      CameraConfigurationsBody(),
                      PrinterConfigurationsBody(),
                    ].elementAt(activeTabIndex),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
