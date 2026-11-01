import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';

const _animationDuration = Duration(milliseconds: 100);
const _selectedColor = MyColors.lightWisteria;

class FilterCard extends ConsumerWidget {
  const FilterCard({
    super.key,
    required this.name,
    this.filterPreview,
    this.isSelected = false,
  });

  final String name;
  final Uint8List? filterPreview;
  final bool isSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnimatedContainer(
      height: 140.h,
      duration: _animationDuration,
      decoration: BoxDecoration(
        color: MyColors.white,
        border: Border.all(
          color: isSelected ? _selectedColor : Colors.transparent,
          width: 2.h,
        ),
        boxShadow: textShadow,
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(10).h,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 10.h,
              children: [
                Expanded(
                  child: filterPreview == null
                      ? const _DefaultImage()
                      : Image.memory(
                          filterPreview!,
                          width: 140.h,
                          cacheWidth: (140.h *
                                  MediaQuery.devicePixelRatioOf(context))
                              .round(),
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const _DefaultImage(),
                        ),
                ),
                Text(
                  name,
                  maxLines: 1,
                  style: TextStyle(
                    color: MyColors.mineSharft,
                    fontSize: 16.h,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Positioned.fill(
            child: AnimatedContainer(
              duration: _animationDuration,
              color: _selectedColor.withValues(alpha: isSelected ? .2 : 0),
            ),
          ),
        ],
      ),
    );
  }
}

class _DefaultImage extends StatelessWidget {
  const _DefaultImage();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      ImageAssets.stockFilter1,
      width: 160.h,
      fit: BoxFit.cover,
    );
  }
}
