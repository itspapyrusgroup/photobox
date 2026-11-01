import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/app_version.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/branch_name.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/camera_status.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/device_name.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/internet_status.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/local_network_status.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/operating_system.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/printer_status.dart';
import 'package:papyrusphotobox/features/system_status/view/system_status_page/widgets/section.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';

class Body extends ConsumerWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final widgets = [
      const BranchName(),
      const DeviceName(),
      const LocalNetworkStatus(),
      const InternetStatus(),
      if (isDesktopPlatform) const CameraStatus(),
      const PrinterStatus(),
      const AppVersion(),
      const OperatingSystem(),
    ];

    return Section(
      title: 'System Status',
      child: ListView.separated(
        itemBuilder: (context, index) => widgets[index],
        separatorBuilder: (_, __) => Divider(
          height: 60.h,
          thickness: 1.h,
          color: const Color(0xFF303030).withValues(alpha: .3),
        ),
        itemCount: widgets.length,
      ),
    );
  }
}
