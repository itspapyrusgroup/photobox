import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/widgets/canvas_view.dart';
import 'package:papyrusphotobox/core/widgets/editor_header.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/core/widgets/studio/paper_logo.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';
import 'package:papyrusphotobox/features/editing/view/pages/review_page/widgets/footer.dart';
import 'package:papyrusphotobox/features/editing/view/pages/review_page/widgets/uploading_dialog.dart';
import 'package:papyrusphotobox/features/editing/view/widget/editor_page_wrapper.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class ReviewPage extends ConsumerWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isUploadingAndSubmittingCanvas =
        ref.watch(canvasUploadAndSubmissionViewmodelProvider).isLoading;

    return EditorPageWrapper(
      child: Stack(
        fit: StackFit.expand,
        children: [
          PageWrapper(
            padding: const EdgeInsets.all(30).h,
            child: Column(
              spacing: 30.h,
              children: [
                const EditorHeader(),
                Expanded(
                  child: Row(
                    spacing: 40.h,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Expanded(child: CanvasView(viewMode: true)),
                      SizedBox(width: 460.h, child: const _WhatsNext()),
                    ],
                  ),
                ),
                const Footer(),
              ],
            ),
          ),
          if (isUploadingAndSubmittingCanvas) const UploadingDialog(),
        ],
      ),
    );
  }
}

/// Panel "apa selanjutnya" di sebelah pratinjau akhir (konsep "Studio Kertas").
class _WhatsNext extends StatelessWidget {
  const _WhatsNext();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 20.h,
        children: [
          Text('Cantik banget! Sudah yakin?', style: StudioText.display(48.h)),
          Text(
            'Setelah kamu simpan, hasil edit dikunci dan langsung diproses:',
            style: StudioText.body(18.h),
          ),
          const _InfoTile(
            color: StudioColors.pink,
            angle: -0.6,
            icon: Icons.print_outlined,
            title: 'Cetakan fisik: ambil di kasir',
            body: 'Sebutkan kode transaksimu ke kasir.',
          ),
          const _InfoTile(
            color: StudioColors.butter,
            angle: 0.6,
            icon: Icons.phone_iphone_outlined,
            title: 'Soft file: link dikirim ke WhatsApp',
            body: 'Unduh semua foto asli dan hasil edit dari landing page Papyrus.',
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.color,
    required this.angle,
    required this.icon,
    required this.title,
    required this.body,
  });

  final Color color;
  final double angle;
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return PaperTile(
      color: color,
      angle: angle,
      padding: EdgeInsets.all(22.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16.h,
        children: [
          Icon(icon, size: 34.h, color: StudioColors.ink),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4.h,
              children: [
                Text(
                  title,
                  style: StudioText.body(
                    20.h,
                    weight: FontWeight.w800,
                    color: StudioColors.ink,
                  ),
                ),
                Text(
                  body,
                  style: StudioText.body(17.h, color: StudioColors.ink),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
