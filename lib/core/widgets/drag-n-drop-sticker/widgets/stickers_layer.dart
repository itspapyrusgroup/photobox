import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/models/canvas_sticker_model.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/painters/image_canvas_painter.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/utils/geometry_utils.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

/// A transparent layer widget that handles stickers placement, movement, resizing and rotation
/// Can be used in a Stack to overlay stickers on any background
class StickersLayer extends ConsumerStatefulWidget {
  /// Width of the canvas
  final double? width;

  /// Height of the canvas
  final double? height;

  /// Initial list of stickers (optional)
  final List<CanvasStickerModel>? initialStickers;

  /// Callback when a sticker is selected
  /// Returns the selected sticker's index and data
  final void Function(int index, CanvasStickerModel? sticker)?
      onStickerSelected;

  /// Callback when a sticker is moved
  /// Returns the sticker's index and updated position
  final void Function(int index, Offset position)? onStickerMoved;

  /// Callback when a sticker is resized
  /// Returns the sticker's index and new size
  final void Function(int index, Size size)? onStickerResized;

  /// Callback when a sticker is rotated
  /// Returns the sticker's index and new rotation angle in radians
  final void Function(int index, double rotation)? onStickerRotated;

  /// Callback when a sticker is added to the canvas
  /// Returns the sticker's index and the new sticker's data
  final void Function(int index, CanvasStickerModel sticker)? onStickerAdded;

  /// Callback when stickers list is updated (added, removed, reordered)
  /// Returns the complete list of stickers
  final void Function(List<CanvasStickerModel> stickers)? onStickersUpdated;

  /// Callback when a sticker is deleted
  /// Returns the index of the deleted sticker
  final void Function(int index)? onStickerDeleted;

  /// Creates a new stickers layer widget
  ///
  /// [width] is the width of the layer
  /// [height] is the height of the layer
  /// [initialStickers] is an optional list of stickers to show initially
  /// [onStickerSelected] callback when a sticker is selected
  /// [onStickerMoved] callback when a sticker is moved
  /// [onStickerResized] callback when a sticker is resized
  /// [onStickerRotated] callback when a sticker is rotated
  /// [onStickerAdded] callback when a sticker is added
  /// [onStickersUpdated] callback when stickers list is updated
  const StickersLayer({
    super.key,
    this.width,
    this.height,
    this.initialStickers,
    this.onStickerSelected,
    this.onStickerMoved,
    this.onStickerResized,
    this.onStickerRotated,
    this.onStickerAdded,
    this.onStickersUpdated,
    this.onStickerDeleted,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _StickersLayerState();
}

class _StickersLayerState extends ConsumerState<StickersLayer> {
  // List to store image items on the canvas
  late final List<CanvasStickerModel> _imageItems;

  // Currently selected image index, -1 means no selection
  int _selectedImageIndex = -1;

  /// Get the current list of stickers
  List<CanvasStickerModel> get stickers =>
      List<CanvasStickerModel>.from(_imageItems);

  /// Get the currently selected sticker index
  int get selectedStickerIndex => _selectedImageIndex;

  // Store initial position, size, and rotation for gesture transformations
  Offset? _initialPosition;
  Size? _initialSize;
  double? _initialRotation;
  double? _initialScale; // For pinch-to-zoom

  // Key for the canvas to calculate local positions
  final GlobalKey _canvasKey = GlobalKey();

  // Utility instance for geometry calculations
  late final GeometryUtils _geometryUtils;

  // Store initial focal point for scaling to adjust position correctly
  Offset? _initialFocalPoint;

  // Index of the sticker pending deletion, -1 if none
  int _pendingDeleteIndex = -1;

  @override
  void initState() {
    super.initState();

    _geometryUtils = GeometryUtils();
    _imageItems = widget.initialStickers != null
        ? List<CanvasStickerModel>.from(widget.initialStickers!)
        : [];

    // Load images for all initial stickers
    if (widget.initialStickers != null && widget.initialStickers!.isNotEmpty) {
      for (final sticker in _imageItems) {
        _loadImageAndUpdateSize(sticker);
      }
    }
  }

  /// Add a sticker programmatically
  ///
  /// [imageBytes] is the image data as Uint8List
  /// [position] is the position on the canvas
  /// [size] is the initial size (default: 80x80)
  /// [rotation] is the initial rotation in radians (default: 0)
  /// [select] whether to select the new sticker (default: true)
  void addSticker({
    required Uint8List imageBytes,
    Offset? position,
    Size? size,
    double rotation = 0.0,
    bool select = true,
  }) {
    final pos = position ??
        // Center
        (widget.width != null && widget.height != null
            ? Offset(
                widget.width! / 2 - (size?.width ?? 100),
                widget.height! / 2 - (size?.height ?? 100),
              )
            : null) ??
        // Top-left
        const Offset(0, 0);

    // Create new sticker
    final newItem = CanvasStickerModel(
      id: math.Random().nextInt(1000).toString(),
      imageBytes: imageBytes,
      position: pos,
      size: size ?? const Size(200, 200),
      rotation: rotation,
    );

    setState(() {
      _imageItems.add(newItem);
      if (select) {
        _selectedImageIndex = _imageItems.length - 1;
      }
    });

    // Load the image and update its size
    _loadImageAndUpdateSize(newItem, isNewImage: true);

    // Call callbacks
    widget.onStickerAdded?.call(_imageItems.length - 1, newItem);
    widget.onStickersUpdated?.call(List<CanvasStickerModel>.from(_imageItems));
    if (select) {
      widget.onStickerSelected?.call(_selectedImageIndex, newItem);
    }
  }

  /// Remove a sticker by index
  void removeSticker(int index) {
    if (index < 0 || index >= _imageItems.length) return;

    setState(() {
      _imageItems.removeAt(index);

      // Update selected index if needed
      if (_selectedImageIndex == index) {
        _selectedImageIndex = -1;
      } else if (_selectedImageIndex > index) {
        _selectedImageIndex--;
      }
    });

    // Call callbacks
    widget.onStickerDeleted?.call(index);
    widget.onStickersUpdated?.call(List<CanvasStickerModel>.from(_imageItems));
    if (_selectedImageIndex == -1) {
      widget.onStickerSelected?.call(-1, null);
    }
  }

  /// Update a sticker's properties
  void updateSticker({
    required int index,
    Offset? position,
    Size? size,
    double? rotation,
  }) {
    if (index < 0 || index >= _imageItems.length) return;

    final sticker = _imageItems[index];

    setState(() {
      if (position != null) sticker.position = position;
      if (size != null) sticker.size = size;
      if (rotation != null) sticker.rotation = rotation;
    });

    // Call callbacks
    if (position != null) {
      widget.onStickerMoved?.call(index, sticker.position);
    }
    if (size != null) {
      widget.onStickerResized?.call(index, sticker.size);
    }
    if (rotation != null) {
      widget.onStickerRotated?.call(index, sticker.rotation);
    }
    widget.onStickersUpdated?.call(List<CanvasStickerModel>.from(_imageItems));
  }

  /// Select a sticker by index
  void selectSticker(int index) {
    if (index < 0 || index >= _imageItems.length) {
      setState(() {
        _selectedImageIndex = -1;
      });
      widget.onStickerSelected?.call(-1, null);
      return;
    }

    setState(() {
      _selectedImageIndex = index;

      // Move the selected image to the end of the list (top-most)
      if (index < _imageItems.length - 1) {
        final selectedItem = _imageItems.removeAt(index);
        _imageItems.add(selectedItem);
        // Update selected index to reflect new position
        _selectedImageIndex = _imageItems.length - 1;
      }
    });

    // Call callbacks
    widget.onStickerSelected?.call(
      _selectedImageIndex,
      _imageItems[_selectedImageIndex],
    );
    widget.onStickersUpdated?.call(List<CanvasStickerModel>.from(_imageItems));
  }

  /// Clear all stickers from the canvas
  void clearStickers() {
    setState(() {
      _imageItems.clear();
      _selectedImageIndex = -1;
    });

    // Call callbacks
    widget.onStickerSelected?.call(-1, null);
    widget.onStickersUpdated?.call([]);
  }

  // Load image and adjust its size based on aspect ratio
  void _loadImageAndUpdateSize(
    CanvasStickerModel item, {
    bool isNewImage = false,
  }) async {
    // Decode dibatasi 1280 px (tetap proporsional, tidak pernah diperbesar). Stiker di kanvas hanya tampil
    // ±200-600 px; decode resolusi penuh (mis. 2000x2000 = 16 MB per stiker) memperlambat penggambaran dan
    // menghabiskan memori tab.
    final ImageProvider imageProvider = ResizeImage(
      MemoryImage(item.imageBytes),
      width: 1280,
      height: 1280,
      policy: ResizeImagePolicy.fit,
    );

    // Create ImageStream
    final ImageStream stream =
        imageProvider.resolve(const ImageConfiguration());

    // Add listener to get image info when loaded
    stream.addListener(
      ImageStreamListener((ImageInfo info, bool _) {
        final aspectRatio = info.image.width / info.image.height;
        final isPortrait = info.image.width < info.image.height;

        setState(() {
          // Store the image
          item.image = info.image;

          // Update size to maintain aspect ratio
          if (isNewImage) {
            if (isPortrait) {
              item.size = Size(
                item.size.height * aspectRatio,
                item.size.height,
              );
            } else {
              item.size = Size(
                item.size.width,
                item.size.width / aspectRatio,
              );
            }
          }
        });
      }),
    );
  }

  // Handle tap down on the canvas
  void _handleTapDown(TapDownDetails details) {
    final tappedPosition = details.localPosition;
    bool tappedOnImage = false;

    // Check if delete icon was tapped on a selected image
    if (_selectedImageIndex != -1) {
      final painter = ImageCanvasPainter(
        imageItems: _imageItems,
        selectedImageIndex: _selectedImageIndex,
      );

      if (painter.isPointInDeleteIcon(tappedPosition, _selectedImageIndex)) {
        // Mark for deletion, actual deletion happens on tap up
        setState(() => _pendingDeleteIndex = _selectedImageIndex);
        return; // Don't process other tap logic if delete icon is pressed
      }
    }

    // Check if an image was tapped, starting from top-most (last in list)
    for (int i = _imageItems.length - 1; i >= 0; i--) {
      if (_isPointInsideImage(tappedPosition, _imageItems[i])) {
        setState(() {
          // Set as selected image
          _selectedImageIndex = i;

          // Move the selected image to the end of the list (top-most)
          if (i < _imageItems.length - 1) {
            final selectedItem = _imageItems.removeAt(i);
            _imageItems.add(selectedItem);
            // Update selected index to reflect new position
            _selectedImageIndex = _imageItems.length - 1;
          }
        });

        // Call selection callback
        widget.onStickerSelected?.call(
          _selectedImageIndex,
          _imageItems[_selectedImageIndex],
        );

        // Notify about stickers list update due to reordering
        widget.onStickersUpdated
            ?.call(List<CanvasStickerModel>.from(_imageItems));

        tappedOnImage = true;
        break;
      }
    }

    // If no image was tapped, deselect any selected image
    if (!tappedOnImage && _selectedImageIndex != -1) {
      setState(() {
        _selectedImageIndex = -1;
      });

      // Call selection callback with null to indicate deselection
      widget.onStickerSelected?.call(-1, null);
    }
  }

  // Handle tap up on the canvas
  void _handleTapUp(TapUpDetails details) {
    if (_pendingDeleteIndex != -1) {
      final tappedPosition = details.localPosition;
      final painter = ImageCanvasPainter(
        imageItems: _imageItems,
        selectedImageIndex:
            _pendingDeleteIndex, // Check against the originally selected item for delete
      );

      // Confirm that the tap up is still on the delete icon of the pending sticker
      if (painter.isPointInDeleteIcon(tappedPosition, _pendingDeleteIndex)) {
        removeSticker(_pendingDeleteIndex);
      }
      setState(() {
        _pendingDeleteIndex = -1; // Reset pending delete status
      });
      return; // Consumed the tap up for delete action
    }

    // If not a delete action, and if a tap down didn't select an image (e.g. tapped on empty space),
    // and an image was previously selected, this tap up might be to deselect.
    // However, deselection is primarily handled in _handleTapDown if no image is tapped.
    // This part can be kept minimal or removed if _handleTapDown covers all deselection scenarios.
  }

  // _handleDragStart, _handleDragUpdate, and _handleDragEnd are removed as their functionality
  // will be merged into _handleScaleStart, _handleScaleUpdate, and _handleScaleEnd.

  // Check if a point is inside an image (considering rotation)
  bool _isPointInsideImage(Offset point, CanvasStickerModel item) {
    // Get the center of the image
    final centerX = item.position.dx + item.size.width / 2;
    final centerY = item.position.dy + item.size.height / 2;
    final center = Offset(centerX, centerY);

    // If there's rotation, we need to transform the point
    if (item.rotation != 0) {
      // Translate point to origin (center of rotation)
      final translatedPoint = Offset(
        point.dx - center.dx,
        point.dy - center.dy,
      );

      // Rotate point in the opposite direction of image rotation
      final rotatedPoint = _geometryUtils.rotatePoint(
        translatedPoint,
        -item.rotation, // Rotate by negative angle
      );

      // Translate back
      final transformedPoint = Offset(
        rotatedPoint.dx + center.dx,
        rotatedPoint.dy + center.dy,
      );

      // Now check if the transformed point is inside the non-rotated rectangle
      return transformedPoint.dx >= item.position.dx &&
          transformedPoint.dx <= item.position.dx + item.size.width &&
          transformedPoint.dy >= item.position.dy &&
          transformedPoint.dy <= item.position.dy + item.size.height;
    } else {
      // No rotation, simple rectangle check
      return point.dx >= item.position.dx &&
          point.dx <= item.position.dx + item.size.width &&
          point.dy >= item.position.dy &&
          point.dy <= item.position.dy + item.size.height;
    }
  }

  /// Handle when a sticker is dropped on the canvas
  void onStickerDrop(Uint8List imageBytes, Offset position) {
    // Create a new sticker at the drop position
    addSticker(
      imageBytes: imageBytes,
      position: position,
      size: const Size.square(240),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      clipBehavior: Clip.hardEdge,
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: GestureDetector(
          key: _canvasKey,
          onTapDown: _handleTapDown,
          onTapUp: _handleTapUp,
          // onPanStart: _handleDragStart, // Removed
          // onPanUpdate: _handleDragUpdate, // Removed
          // onPanEnd: _handleDragEnd, // Removed
          onScaleStart: _handleScaleStart,
          onScaleUpdate: _handleScaleUpdate,
          onScaleEnd: _handleScaleEnd,
          child: DragTarget<Uint8List>(
            builder: (context, candidateData, rejectedData) {
              return CustomPaint(
                painter: ImageCanvasPainter(
                  imageItems: _imageItems,
                  selectedImageIndex: _selectedImageIndex,
                  // onDeleteTapped is now handled by _handleTapUp
                ),
                // size: Size(widget.width / 3, widget.height / 3),
              );
            },
            onAcceptWithDetails: (details) {
              // When a sticker is dropped, add it at the current drag position
              final Uint8List bytes = details.data;

              // Convert the global position to local position relative to the canvas
              final RenderBox renderBox =
                  _canvasKey.currentContext?.findRenderObject() as RenderBox;
              final localPosition = renderBox.globalToLocal(details.offset);

              // Use the converted position for sticker placement
              onStickerDrop(bytes, localPosition);
              updateDragPosition(null);
            },
          ),
        ),
      ),
    );
  }

  // Track the current drag position for sticker placement
  // Offset? _currentDragPosition;

  /// Update the current drag position (called from parent when dragging over)
  void updateDragPosition(Offset? position) {
    // _currentDragPosition = position;
    ref
        .read(editingViewmodelProvider.notifier)
        .setUiSelectedStickerDragPosition(position);
  }

  // Handle gesture start (scale/rotate/drag)
  void _handleScaleStart(ScaleStartDetails details) {
    // If a scale/drag gesture starts, cancel any pending delete operation
    if (_pendingDeleteIndex != -1) {
      setState(() => _pendingDeleteIndex = -1);
    }

    final pointerPosition =
        details.localFocalPoint; // Use localFocalPoint for consistency

    // Check if we're starting a gesture on an image
    bool imageFoundAndSelected = false;
    for (int i = _imageItems.length - 1; i >= 0; i--) {
      if (_isPointInsideImage(pointerPosition, _imageItems[i])) {
        if (_selectedImageIndex != i) {
          // If not already selected, select it now.
          setState(() {
            _selectedImageIndex = i;
            // Move to top if not already
            if (i < _imageItems.length - 1) {
              final selectedItemToMove = _imageItems.removeAt(i);
              _imageItems.add(selectedItemToMove);
              _selectedImageIndex = _imageItems.length - 1;
            }
          });
          widget.onStickerSelected?.call(
            _selectedImageIndex,
            _imageItems[_selectedImageIndex],
          );
          widget.onStickersUpdated
              ?.call(List<CanvasStickerModel>.from(_imageItems));
        }
        imageFoundAndSelected = true;
        break;
      }
    }

    if (!imageFoundAndSelected && _selectedImageIndex != -1) {
      // If gesture starts outside any image but an image is selected,
      // it might be a gesture on the selected image. This case is less common
      // for starting a drag/scale, usually tap deselects.
      // For now, we only proceed if an image was directly under the focal point.
    } else if (!imageFoundAndSelected && _selectedImageIndex == -1) {
      // No image selected and gesture started outside any image, do nothing.
      return;
    }

    // If an image is selected (either newly or previously), store its initial state
    if (_selectedImageIndex != -1) {
      final selectedItem = _imageItems[_selectedImageIndex];
      setState(() {
        _initialFocalPoint = details.localFocalPoint;
        _initialPosition = selectedItem.position;
        _initialSize = selectedItem.size;
        _initialRotation = selectedItem.rotation;
        _initialScale = 1.0; // Reset scale factor for scaling/rotation
        _lastPanDelta = Offset.zero; // For tracking drag
      });
    }
  }

  // Stores the last pan delta to calculate relative movement
  Offset? _lastPanDelta;

  // Handle gesture update (scale/rotate/drag)
  void _handleScaleUpdate(ScaleUpdateDetails details) {
    if (_selectedImageIndex == -1 ||
        _initialSize == null ||
        _initialRotation == null ||
        // _initialScale is used for scaling, not strictly needed for drag check
        _initialPosition == null ||
        _initialFocalPoint == null) return;

    final selectedItem = _imageItems[_selectedImageIndex];

    // Differentiate between pan (drag) and scale/rotate
    // details.pointerCount might not be reliable on all devices/simulators for single touch drag inside onScaleUpdate
    // A common way is to check if scale and rotation are (close to) identity
    final bool isPanning =
        (details.scale - 1.0).abs() < 0.05 && details.rotation.abs() < 0.05;

    if (isPanning || details.pointerCount == 1) {
      // Handle as Pan (Drag)
      // Calculate delta based on focalPoint change since last update or start
      // For simple drag, details.focalPointDelta can be used if available and reliable,
      // otherwise, track position manually.
      // Using focalPointDelta for simplicity here.
      setState(() {
        selectedItem.position += details.focalPointDelta;
        // Update _initialFocalPoint to current for next delta calculation if needed, or rely on details.focalPointDelta
      });
      widget.onStickerMoved?.call(_selectedImageIndex, selectedItem.position);
    } else {
      // Handle as Scale/Rotate
      final currentScale = details.scale;
      final currentRotation = details.rotation;

      setState(() {
        // Apply scaling
        final newWidth = _initialSize!.width * currentScale;
        final newHeight = _initialSize!.height * currentScale;
        selectedItem.size = Size(
          math.max(newWidth, 30), // Minimum width 30
          math.max(newHeight, 30), // Minimum height 30
        );

        // Apply rotation
        selectedItem.rotation = _initialRotation! + currentRotation;

        // Adjust position to keep the focal point stationary relative to the sticker
        final initialCenterX = _initialPosition!.dx + _initialSize!.width / 2;
        final initialCenterY = _initialPosition!.dy + _initialSize!.height / 2;
        final initialCenter = Offset(initialCenterX, initialCenterY);

        final initialVectorToFocal = _initialFocalPoint! - initialCenter;
        final rotatedVectorToFocal =
            _geometryUtils.rotatePoint(initialVectorToFocal, currentRotation);
        final scaledAndRotatedVectorToFocal =
            rotatedVectorToFocal * currentScale;
        final newCenter =
            details.localFocalPoint - scaledAndRotatedVectorToFocal;

        selectedItem.position = Offset(
          newCenter.dx - selectedItem.size.width / 2,
          newCenter.dy - selectedItem.size.height / 2,
        );
      });

      widget.onStickerResized?.call(_selectedImageIndex, selectedItem.size);
      widget.onStickerRotated?.call(_selectedImageIndex, selectedItem.rotation);
      widget.onStickerMoved?.call(_selectedImageIndex, selectedItem.position);
    }
  }

  // Handle gesture end (scale/rotate/drag)
  void _handleScaleEnd(ScaleEndDetails details) {
    if (_selectedImageIndex != -1) {
      widget.onStickersUpdated
          ?.call(List<CanvasStickerModel>.from(_imageItems));
    }
    // Reset initial values
    _initialFocalPoint = null;
    _initialPosition = null;
    _initialSize = null;
    _initialRotation = null;
    _initialScale = null;
    _lastPanDelta = null; // Reset pan delta tracker
  }
}
