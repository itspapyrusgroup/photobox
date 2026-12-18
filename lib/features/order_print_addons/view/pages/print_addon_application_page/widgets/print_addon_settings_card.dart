import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/image.dart';
import 'package:papyrusphotobox/core/constants/layout.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class PrintAddonSettingsCard extends ConsumerStatefulWidget {
  const PrintAddonSettingsCard({
    super.key,
    required this.photoUrl,
    this.initialPhotoPaperQty,
    this.initialStickerQty,
    this.initialKeyChainQty,
    this.initialPosterQty,
    this.onPhotoPaperQtyChanged,
    this.onStickerQtyChanged,
    this.onKeyChainQtyChanged,
    this.onPosterQtyChanged,
  });

  final String photoUrl;
  final int? initialPhotoPaperQty;
  final int? initialStickerQty;
  final int? initialKeyChainQty;
  final int? initialPosterQty;
  final void Function(int qty)? onPhotoPaperQtyChanged;
  final void Function(int qty)? onStickerQtyChanged;
  final void Function(int qty)? onKeyChainQtyChanged;
  final void Function(int qty)? onPosterQtyChanged;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PrintAddonSettingsCardState();
}

class _PrintAddonSettingsCardState
    extends ConsumerState<PrintAddonSettingsCard> {
  int photoPaperQty = 0;
  int stickerQty = 0;
  int keyChainQty = 0;
  int posterQty = 0;

  @override
  initState() {
    super.initState();
    photoPaperQty = widget.initialPhotoPaperQty ?? 0;
    stickerQty = widget.initialStickerQty ?? 0;
    keyChainQty = widget.initialKeyChainQty ?? 0;
    posterQty = widget.initialPosterQty ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final provider = getPhotoBytesProvider(widget.photoUrl);

    final photoPaperQuota = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.photoPaperQuota));
    final stickerQuota = ref
        .watch(orderPrintAddonsViewmodelProvider.select((v) => v.stickerQuota));
    final keyChainQuota = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.keyChainQuota));
    final posterQuota = ref
        .watch(orderPrintAddonsViewmodelProvider.select((v) => v.posterQuota));

    final reachesPhotoPaperQuota = ref.watch(orderPrintAddonsViewmodelProvider
        .select((v) => v.appliedPhotoPaperQty >= photoPaperQuota));
    final reachesStickerQuota = ref.watch(orderPrintAddonsViewmodelProvider
        .select((v) => v.appliedStickerQty >= stickerQuota));
    final reachesKeyChainQuota = ref.watch(orderPrintAddonsViewmodelProvider
        .select((v) => v.appliedKeyChainQty >= keyChainQuota));
    final reachesPosterQuota = ref.watch(orderPrintAddonsViewmodelProvider
        .select((v) => v.appliedPosterQty >= posterQuota));

    return DecoratedBox(
      decoration: BoxDecoration(boxShadow: boxShadow),
      child: Stack(
        children: [
          AsyncValueWidget(
            value: ref.watch(provider),
            refreshAction: () => ref.invalidate(provider),
            skipLoadingOnRefresh: true,
            loading: (defaultWidget) => SizedBox(
              height: 560.h,
              child: AspectRatio(
                aspectRatio: photoAspectRatio,
                child: defaultWidget,
              ),
            ),
            error: (error, stackTrace, defaultWidget) => SizedBox(
              height: 560.h,
              child: AspectRatio(
                aspectRatio: photoAspectRatio,
                child: defaultWidget,
              ),
            ),
            data: (data) => Image.memory(
              data!.fileBytes,
              height: 560.h,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Image.asset(
                ImageAssets.placeholder,
                height: 560.h,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned.fill(
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(30).h,
                decoration: BoxDecoration(
                  borderRadius: radiiMedium,
                  boxShadow: boxShadow,
                  color: Colors.white,
                ),
                child: Column(
                  spacing: 20.h,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (photoPaperQuota > 0)
                      Column(
                        spacing: 10.h,
                        children: [
                          const _PrintTypeText(text: 'Kertas foto'),
                          Row(
                            spacing: 15.h,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              InkWell(
                                onTap: photoPaperQty > 0
                                    ? () => setState(() {
                                          photoPaperQty = photoPaperQty - 1;
                                          widget.onPhotoPaperQtyChanged
                                              ?.call(photoPaperQty);
                                        })
                                    : null,
                                // slop: const EdgeInsets.all(15).h,
                                child: SvgPicture.asset(
                                  SvgAssets.minusSquare,
                                  width: 30.h,
                                ),
                              ),
                              _QtyText(text: '$photoPaperQty'),
                              InkWell(
                                onTap: reachesPhotoPaperQuota
                                    ? null
                                    : () => setState(() {
                                          photoPaperQty = photoPaperQty + 1;
                                          widget.onPhotoPaperQtyChanged
                                              ?.call(photoPaperQty);
                                        }),
                                // slop: const EdgeInsets.all(15).h,
                                child: SvgPicture.asset(
                                  SvgAssets.plusSquare,
                                  width: 30.h,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    if (stickerQuota > 0)
                      Column(
                        spacing: 10.h,
                        children: [
                          const _PrintTypeText(text: 'Stiker'),
                          Row(
                            spacing: 15.h,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              InkWell(
                                onTap: stickerQty > 0
                                    ? () => setState(() {
                                          stickerQty = stickerQty - 1;
                                          widget.onStickerQtyChanged
                                              ?.call(stickerQty);
                                        })
                                    : null,
                                // slop: const EdgeInsets.all(15).h,
                                child: SvgPicture.asset(
                                  SvgAssets.minusSquare,
                                  width: 30.h,
                                ),
                              ),
                              _QtyText(text: '$stickerQty'),
                              InkWell(
                                onTap: reachesStickerQuota
                                    ? null
                                    : () => setState(() {
                                          stickerQty = stickerQty + 1;
                                          widget.onStickerQtyChanged
                                              ?.call(stickerQty);
                                        }),
                                // slop: const EdgeInsets.all(15).h,
                                child: SvgPicture.asset(
                                  SvgAssets.plusSquare,
                                  width: 30.h,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    if (keyChainQuota > 0)
                      Column(
                        spacing: 10.h,
                        children: [
                          const _PrintTypeText(text: 'Gantungan kunci'),
                          Row(
                            spacing: 15.h,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              InkWell(
                                onTap: keyChainQty > 0
                                    ? () => setState(() {
                                          keyChainQty = keyChainQty - 1;
                                          widget.onKeyChainQtyChanged
                                              ?.call(keyChainQty);
                                        })
                                    : null,
                                // slop: const EdgeInsets.all(15).h,
                                child: SvgPicture.asset(
                                  SvgAssets.minusSquare,
                                  width: 30.h,
                                ),
                              ),
                              _QtyText(text: '$keyChainQty'),
                              InkWell(
                                onTap: reachesKeyChainQuota
                                    ? null
                                    : () => setState(() {
                                          keyChainQty = keyChainQty + 1;
                                          widget.onKeyChainQtyChanged
                                              ?.call(keyChainQty);
                                        }),
                                // slop: const EdgeInsets.all(15).h,
                                child: SvgPicture.asset(
                                  SvgAssets.plusSquare,
                                  width: 30.h,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    if (posterQuota > 0)
                      Column(
                        spacing: 10.h,
                        children: [
                          const _PrintTypeText(text: 'Poster'),
                          Row(
                            spacing: 15.h,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              InkWell(
                                onTap: posterQty > 0
                                    ? () => setState(() {
                                          posterQty = posterQty - 1;
                                          widget.onPosterQtyChanged
                                              ?.call(posterQty);
                                        })
                                    : null,
                                // slop: const EdgeInsets.all(15).h,
                                child: SvgPicture.asset(
                                  SvgAssets.minusSquare,
                                  width: 30.h,
                                ),
                              ),
                              _QtyText(text: '$posterQty'),
                              InkWell(
                                onTap: reachesPosterQuota
                                    ? null
                                    : () => setState(() {
                                          posterQty = posterQty + 1;
                                          widget.onPosterQtyChanged
                                              ?.call(posterQty);
                                        }),
                                // slop: const EdgeInsets.all(15).h,
                                child: SvgPicture.asset(
                                  SvgAssets.plusSquare,
                                  width: 30.h,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrintTypeText extends StatelessWidget {
  const _PrintTypeText({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: MyColors.mineSharft,
        fontSize: 24.h,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}

class _QtyText extends StatelessWidget {
  const _QtyText({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: MyColors.mineSharft,
        fontSize: 24.h,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
