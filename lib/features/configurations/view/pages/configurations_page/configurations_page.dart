import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/utils/fullscreen.dart';
import 'package:papyrusphotobox/core/widgets/page_header_with_back_button.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/camera_configurations_body.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/environment_configurations_body.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/navigation_buttons.dart';
import 'package:papyrusphotobox/features/configurations/view/pages/configurations_page/widgets/printer_configurations_body.dart';
import 'package:papyrusphotobox/features/configurations/viewmodel/configurations_viewmodel.dart';

class ConfigurationsPage extends ConsumerStatefulWidget {
  const ConfigurationsPage({super.key});

  @override
  ConsumerState<ConfigurationsPage> createState() => _ConfigurationsPageState();
}

class _ConfigurationsPageState extends ConsumerState<ConfigurationsPage> {
  bool _fullscreenLocked = false;

  Future<void> _toggleFullscreen() async {
    if (_fullscreenLocked) {
      final active = await isFullscreenActive();
      if (!active) {
        setState(() => _fullscreenLocked = false);
        return;
      }
    }
    await toggleFullscreen();
    final isActive = await isFullscreenActive();
    if (mounted) setState(() => _fullscreenLocked = isActive);
  }

  @override
  Widget build(BuildContext context) {
    final isWideScreen = MediaQuery.sizeOf(context).width.h > 1080.h;

    final activeTabIndex = ref.watch(
        configurationsViewmodelProvider.select((s) => s.ui.activeTabIndex));

    return PopScope(
      canPop: !_fullscreenLocked,
      child: PageWrapper(
        padding: const EdgeInsets.only(top: 30).h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 30).h,
              child: Row(
                children: [
                  const Expanded(child: PageHeaderWithBackButton()),
                  OutlinedButton.icon(
                    onPressed: _toggleFullscreen,
                    icon: Icon(_fullscreenLocked ? Icons.fullscreen_exit : Icons.fullscreen),
                    label: Text(_fullscreenLocked ? 'Matikan fullscreen' : 'Fullscreen'),
                  ),
                ],
              ),
            ),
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
      ),
    );
  }
}
