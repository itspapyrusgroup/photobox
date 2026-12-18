import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/utils/image.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/core/widgets/base_dialog.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order/model/package_model.dart';
import 'package:papyrusphotobox/features/order/view/pages/choose_product_page/widgets/order_form.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

class PackageCard extends ConsumerWidget {
  const PackageCard({
    super.key,
    required this.package,
  });

  final PackageModel package;

  Future<void> _showOrderFormDialog(BuildContext context, WidgetRef ref) async {
    ref.read(orderViewmodelProvider.notifier).setPackage(package);
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => BaseDialog(
        children: [
          SizedBox(
            width: 1206.h,
            height: 800.h,
            child: const OrderForm(),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDiscounted = package.promotion != null;

    final card = LimitedBox(
      maxHeight: 456.h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          MyCard(
            borderRadius: BorderRadius.circular(16),
            child: Row(
              spacing: 30.h,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 396.h,
                  height: 456.h,
                  child: _buildPackageImage(),
                ),
                SizedBox(
                  width: 430.h,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        package.packageName,
                        style: TextStyle(
                          color: MyColors.mineSharft,
                          fontSize: 32.h,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 15.h),
                      Expanded(
                        child: Column(
                          spacing: 10.h,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              package.description,
                              style: TextStyle(
                                color: const Color(0xFF5F5F5F),
                                fontSize: 18.h,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Row(
                              spacing: 10.h,
                              children: [
                                if (isDiscounted)
                                  Text(
                                    (package.price -
                                            getDiscountInNominal(
                                              package.promotion,
                                              package.price,
                                            ))
                                        .toIdr,
                                    style: TextStyle(
                                      color: MyColors.lightWisteria,
                                      fontSize: 32.h,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                Text(
                                  package.price.toIdr,
                                  style: TextStyle(
                                    color: MyColors.raisiniBlack.withValues(
                                      alpha: isDiscounted ? 0.5 : 1,
                                    ),
                                    fontSize: isDiscounted ? 24.h : 32.h,
                                    fontWeight: FontWeight.w600,
                                    decoration: isDiscounted
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30.h),
                      FractionallySizedBox(
                        widthFactor: 1,
                        child: ThemedButton.primary(
                          title: 'Pilih paket ini',
                          onPressed: () => _showOrderFormDialog(context, ref),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          if (isDiscounted) _buildDiscountIndicator(),
        ],
      ),
    );

    return card;
  }

  Widget _buildPackageImage() {
    final image = package.image?.trim();
    if (image == null || image.isEmpty) return _packagePlaceholder();

    final uri = Uri.tryParse(image);
    if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
      return Image.network(
        image,
        width: 396.h,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _packagePlaceholder(),
      );
    }

    final bytes = convertBase64ImageToBytes(image);
    if (bytes == null || bytes.isEmpty) return _packagePlaceholder();
    return Image.memory(
      bytes,
      width: 396.h,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _packagePlaceholder(),
    );
  }

  Widget _packagePlaceholder() => Image.asset(
        ImageAssets.placeholder,
        width: 396.h,
        fit: BoxFit.cover,
      );

  Positioned _buildDiscountIndicator() {
    return Positioned(
      top: -40.h,
      left: -40.h,
      child: Animate(
        onPlay: (controller) => controller.repeat(),
        effects: [
          ShakeEffect(
            curve: Curves.easeInOutCubic,
            delay: 4.seconds,
            duration: 2000.ms,
            hz: 1,
            rotation: 0.5,
          ),
        ],
        child: SvgPicture.asset(
          SvgAssets.discount,
          width: 180.h,
        ),
      ),
    );
  }
}
