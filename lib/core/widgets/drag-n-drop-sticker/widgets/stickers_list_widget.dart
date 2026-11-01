import 'package:flutter/material.dart';

/// Widget that displays a horizontal list of draggable stickers
class StickersListWidget extends StatelessWidget {
  /// List of asset paths to the sticker images
  final List<String> stickerAssets;

  /// Callback for when a sticker is being dragged
  final ValueChanged<DragUpdateDetails> onDragUpdate;

  /// Creates a new stickers list widget
  ///
  /// [stickerAssets] is a list of asset paths to the sticker images
  /// [onDragUpdate] is called when a sticker is being dragged
  const StickersListWidget({
    super.key,
    required this.stickerAssets,
    required this.onDragUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: stickerAssets.length,
        itemBuilder: (context, index) {
          final assetPath = stickerAssets[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Draggable<String>(
              data: assetPath,
              feedback: Material(
                child: Image.asset(assetPath, width: 64, height: 64),
              ),
              childWhenDragging: Opacity(
                opacity: 0.5,
                child: Image.asset(assetPath, width: 64, height: 64),
              ),
              onDragUpdate: onDragUpdate,
              child: Image.asset(assetPath, width: 64, height: 64),
            ),
          );
        },
      ),
    );
  }
}
