import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class BackgroundCard extends ConsumerWidget {
  const BackgroundCard({
    super.key,
    required this.imagePath,
  });

  final String imagePath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getDocumentProvider(imagePath);

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () => ref.invalidate(provider),
      skipLoadingOnRefresh: true,
      data: (data) => Image.memory(
        data!,
        width: 220.h,
        cacheWidth: 220.h.toInt(),
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => Image.asset(
          ImageAssets.placeholder,
          width: 220.h,
          cacheWidth: 220.h.toInt(),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
