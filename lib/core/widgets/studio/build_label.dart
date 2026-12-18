import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:papyrusphotobox/core/constants/build_info.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/widgets/studio/motion.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';

/// Versi + commit build + status animasi, supaya mudah memastikan build mana yang terpasang dan apakah
/// animasinya berjalan di perangkat ini.
class BuildLabel extends StatelessWidget {
  const BuildLabel({super.key});

  @override
  Widget build(BuildContext context) {
    final animations = studioAnimationsEnabled(context) ? 'aktif' : 'mati';

    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        final info = snapshot.data;
        final version =
            info == null ? '' : 'Versi ${info.version}+${info.buildNumber} · ';
        return Text(
          '$version$buildGitSha · animasi $animations',
          style: StudioText.body(13.h, color: StudioColors.muted),
        );
      },
    );
  }
}
