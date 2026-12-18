import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:papyrusphotobox/core/constants/build_info.dart';
import 'package:papyrusphotobox/core/constants/env.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/fullscreen.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/widgets/menu_list_dialog.dart';
import 'package:papyrusphotobox/core/widgets/multi_gesture_button.dart';
import 'package:papyrusphotobox/core/widgets/studio/motion.dart';
import 'package:papyrusphotobox/core/widgets/studio/paper_logo.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';

/// Beranda (konsep "Studio Kertas"): satu pertanyaan, pilihan besar berupa kartu kertas.
/// Logo tetap menyimpan gerakan rahasia untuk staf (ketuk cepat = layar penuh, tekan lama = menu).
class Content extends ConsumerWidget {
  const Content({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isMobile = isCustomerPlatform;
    final isDesktop = isDesktopFlowPlatform;
    final directOrder = ref.watch(deviceConfigurationsNotifierProvider
        .select((v) => v.serviceType?.directOrder ?? false));
    final isDev = Env.APP_ENV == 'development';

    final choices = <_Choice>[
      if (isMobile || directOrder || isDev)
        _Choice(
          color: StudioColors.pink,
          angle: -1,
          icon: Icons.photo_camera_outlined,
          title: 'Mulai sesi foto',
          description:
              'Pilih paket dan bayar di sini. Kode untuk masuk booth dikirim ke WhatsApp kamu.',
          action: 'Pilih paket',
          onTap: () => context.pushNamed(AppPaths.chooseProduct.path),
        ),
      if (isDesktop)
        _Choice(
          color: StudioColors.lilac,
          angle: 1,
          icon: Icons.camera_alt_outlined,
          title: 'Mulai foto',
          description:
              'Sudah bayar? Masukkan kode dari WhatsApp untuk memulai sesi foto.',
          action: 'Masukkan kode',
          onTap: () =>
              context.pushNamed(AppPaths.prePhotosCaptureQrCodeScan.path),
        ),
      if (isMobile || isDev)
        _Choice(
          color: StudioColors.mint,
          angle: 1,
          icon: Icons.edit_outlined,
          title: 'Sudah foto? Edit sekarang',
          description:
              'Masukkan kode transaksi atau scan QR dari WhatsApp, fotomu langsung muncul.',
          action: 'Masukkan kode',
          onTap: () => context.pushNamed(AppPaths.preEditingQrCodeScan.path),
        ),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MultiGestureButton(
          onRapidTaps: toggleFullscreen,
          onLongPress: () => showMenuListDialog(context),
          child: const EntranceAnimation(child: PaperLogo()),
        ),
        SizedBox(height: 44.h),
        EntranceAnimation(
          delay: const Duration(milliseconds: 150),
          child: Text('Halo! Mau ngapain hari ini?',
              style: StudioText.display(64.h)),
        ),
        SizedBox(height: 40.h),
        Row(
          spacing: 32.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (i, choice) in choices.indexed)
              Expanded(
                child: EntranceAnimation(
                  delay: Duration(milliseconds: 320 + 140 * i),
                  fromScale: 0.94,
                  child: _ChoiceCard(choice: choice, pulse: i == 0),
                ),
              ),
          ],
        ),
        if (isMobile) ...[
          SizedBox(height: 40.h),
          Wrap(
            spacing: 14.h,
            runSpacing: 8.h,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('CARA KERJA', style: StudioText.eyebrow(14.h)),
              for (final (i, step) in const [
                'Bayar di tab',
                'Kode di WhatsApp',
                'Foto di booth',
                'Edit di tab',
                'Cetakan di kasir',
              ].indexed) ...[
                if (i > 0)
                  Icon(Icons.arrow_forward_rounded,
                      size: 18.h, color: StudioColors.muted),
                Text(step,
                    style: StudioText.body(16.h, weight: FontWeight.w700)),
              ],
            ],
          ),
        ],
        SizedBox(height: 28.h),
        const _BuildLabel(),
      ],
    );
  }
}

/// Versi + commit build di beranda, supaya mudah memastikan build mana yang sedang terpasang.
class _BuildLabel extends StatelessWidget {
  const _BuildLabel();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        final info = snapshot.data;
        final version =
            info == null ? '' : 'Versi ${info.version}+${info.buildNumber} · ';
        return Text(
          '$version$buildGitSha',
          style: StudioText.body(13.h, color: StudioColors.muted),
        );
      },
    );
  }
}

class _Choice {
  const _Choice({
    required this.color,
    required this.angle,
    required this.icon,
    required this.title,
    required this.description,
    required this.action,
    required this.onTap,
  });

  final Color color;
  final double angle;
  final IconData icon;
  final String title;
  final String description;
  final String action;
  final VoidCallback onTap;
}

class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({required this.choice, this.pulse = false});

  final _Choice choice;

  /// Tombol aksi berdenyut (ajakan untuk pilihan utama).
  final bool pulse;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: choice.title,
      child: PaperTile(
        color: choice.color,
        angle: choice.angle,
        onTap: choice.onTap,
        padding: EdgeInsets.all(36.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 14.h,
          children: [
            Icon(choice.icon, size: 52.h, color: StudioColors.ink),
            Text(choice.title, style: StudioText.display(42.h)),
            Text(
              choice.description,
              style: StudioText.body(19.h, color: StudioColors.ink),
            ),
            SizedBox(height: 6.h),
            _MaybePulse(
              pulse: pulse,
              child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 30, vertical: 16).h,
              decoration: BoxDecoration(
                color: StudioColors.ink,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 12.h,
                children: [
                  Text(
                    choice.action,
                    style: StudioText.body(
                      20.h,
                      weight: FontWeight.w800,
                      color: StudioColors.paper,
                      height: 1.2,
                    ),
                  ),
                  Icon(Icons.arrow_forward_rounded,
                      size: 22.h, color: StudioColors.paper),
                ],
              ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MaybePulse extends StatelessWidget {
  const _MaybePulse({required this.pulse, required this.child});

  final bool pulse;
  final Widget child;

  @override
  Widget build(BuildContext context) => pulse ? PulseRing(child: child) : child;
}
