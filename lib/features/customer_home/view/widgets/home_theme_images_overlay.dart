import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/constants/http.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/features/customer_home/model/home_theme.dart';

class HomeThemeImagesOverlay extends ConsumerWidget {
  const HomeThemeImagesOverlay({
    super.key,
    this.page = 'home',
    this.imagesOverride,
  });

  final String page;
  final List<HomeImage>? imagesOverride;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branchId = ref.watch(
      branchNotifierProvider.select((branch) => branch?.branchId ?? 0),
    );
    final theme = ref.watch(homeThemeProvider(branchId)).valueOrNull ??
        HomeTheme.defaults;
    final headers =
        ref.watch(requiredHttpHeadersProvider).valueOrNull ?? const {};
    final images = [...(imagesOverride ?? theme.imagesForPage(page))]
      ..sort((a, b) => a.zIndex.compareTo(b.zIndex));
    debugPrint(
      '[home-theme] overlay page=$page active=${theme.activeTheme} '
      'images=${images.map((image) => image.url).join(', ')}',
    );

    return IgnorePointer(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;
          final defaultSize = math.min(width, height);
          final imageSetKey = images
              .map((image) =>
                  '${image.url}:${image.x}:${image.y}:${image.scale}:${image.width}:${image.height}:${image.rotation}:${image.zIndex}')
              .join('|');

          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            switchInCurve: Curves.easeIn,
            switchOutCurve: Curves.easeOut,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            child: SizedBox.expand(
              key: ValueKey(imageSetKey),
              child: Stack(
                fit: StackFit.expand,
                children: images.map((image) {
                  final size = defaultSize * image.scale * .7;
                  return Positioned(
                    left: image.x * width,
                    top: image.y * height,
                    child: FractionalTranslation(
                      translation: const Offset(-.5, -.5),
                      child: Transform.rotate(
                        angle: image.rotation * math.pi / 180,
                        child: Image.network(
                          image.url,
                          width:
                              image.width != null ? width * image.width! : size,
                          height: image.height != null
                              ? height * image.height!
                              : size,
                          fit: BoxFit.contain,
                          headers: headers,
                          frameBuilder: (context, child, frame, _) =>
                              AnimatedOpacity(
                            opacity: frame == null ? 0 : 1,
                            duration: const Duration(milliseconds: 450),
                            curve: Curves.easeIn,
                            child: child,
                          ),
                          errorBuilder: (_, error, stackTrace) {
                            debugPrint(
                              '[home-theme] image failed page=$page url=${image.url}: $error',
                            );
                            return const SizedBox.shrink();
                          },
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          );
        },
      ),
    );
  }
}
