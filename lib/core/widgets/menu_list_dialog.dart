import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/env.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/auth.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

Future<T?> showMenuListDialog<T>(BuildContext context) {
  return showDialog<T>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: .2),
    builder: (ctx) => const MenuListDialog(),
  );
}

class MenuListDialog extends ConsumerWidget {
  const MenuListDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SimpleDialog(
      titlePadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.zero,
      insetPadding: EdgeInsets.zero,
      elevation: 0,
      backgroundColor: Colors.transparent,
      children: [
        MyCard(
          padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 30).h,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (Env.APP_ENV == 'development') ...[
                _MenuItem(
                  title: 'Photos Capture (dev)',
                  onTap: () => context
                      .pushNamed(AppPaths.prePhotosCaptureQrCodeScan.path),
                ),
              ],
              _MenuItem(
                title: 'Configurations',
                onTap: () => context.pushNamed(AppPaths.configurations.path),
              ),
              _MenuItem(
                title: 'System Status',
                onTap: () => context.pushNamed(AppPaths.systemStatus.path),
              ),
              Divider(
                height: 15.h,
                thickness: 1.h,
                color: const Color(0xFF303030).withValues(alpha: .3),
              ),
              _MenuItem(
                title: 'Logout',
                onTap: () => logout(ref),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;

  const _MenuItem({
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15).h,
        child: Text(
          title,
          style: TextStyle(
            color: MyColors.mineSharft,
            fontSize: 24.h,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
