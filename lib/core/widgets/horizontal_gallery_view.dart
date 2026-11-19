import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';

class HorizontalGalleryView extends StatelessWidget {
  const HorizontalGalleryView({
    super.key,
    required this.photos,
    this.crossAxisCount = 2,
    this.separator,
    this.padding,
    this.clipBehavior = Clip.hardEdge,
    this.cacheExtent,
  });

  final List<Widget> photos;
  final int crossAxisCount;
  final Widget? separator;
  final EdgeInsetsGeometry? padding;
  final Clip clipBehavior;
  final double? cacheExtent;

  @override
  Widget build(BuildContext context) {
    final outterList = transposeByRows(photos, crossAxisCount);
    final spacer = separator ?? const SizedBox.square(dimension: 0);

    return ListView.separated(
      itemBuilder: (context, index) {
        final innerList = outterList[index];
        final remainingSlots = crossAxisCount - innerList.length;

        return Column(
          children: [
            ...innerList,
            ...List.generate(remainingSlots, (_) => const SizedBox.shrink()),
          ]
              .map<Widget>((photo) => Expanded(child: photo))
              .insertBetween(spacer)
              .toList(),
        );
      },
      separatorBuilder: (_, __) => spacer,
      padding: padding,
      itemCount: outterList.length,
      scrollDirection: Axis.horizontal,
      clipBehavior: clipBehavior,
      cacheExtent: cacheExtent,
    );
  }
}
