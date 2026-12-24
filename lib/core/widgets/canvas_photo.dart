import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/features/editing/model/editing_viewmodel_state_model.dart';

class CanvasPhoto extends StatefulWidget {
  const CanvasPhoto({
    super.key,
    required this.bytes,
    this.height,
    this.width,
    this.settings,
    this.onSettingsUpdated,
  });

  final Uint8List bytes;
  final double? height;
  final double? width;
  final CanvasPhotoSettingsModel? settings;
  final void Function(CanvasPhotoSettingsModel settings)? onSettingsUpdated;

  @override
  State<CanvasPhoto> createState() => _CanvasPhotoState();
}

class _CanvasPhotoState extends State<CanvasPhoto> {
  double _scale = 1.0;
  double _rotation = 0.0;
  Offset _offset = Offset.zero;

  // For gesture detection
  double _baseScaleFactor = 1.0;
  double _baseRotation = 0.0;
  Offset _startFocalPoint = Offset.zero;

  @override
  Widget build(BuildContext context) {
    final settings = widget.settings;

    if (settings == null) {
      return Image.memory(
        widget.bytes,
        height: widget.height,
        width: widget.width,
        fit: BoxFit.cover,
      );
    }

    final transformed = Transform(
      transform: Matrix4.identity()
        ..translate(settings.offset.dx, settings.offset.dy)
        ..scale(settings.scale)
        ..rotateZ(settings.rotation),
      alignment: Alignment.center,
      child: Image.memory(
        widget.bytes,
        height: widget.height,
        width: widget.width,
        fit: BoxFit.cover,
      ),
    );

    // Tanpa callback pengaturan (mis. pratinjau Latar/Stiker), jangan pasang GestureDetector:
    // ia menangkap gesture scale/drag dan membuat drag tukar foto terasa berat/tertunda.
    if (widget.onSettingsUpdated == null) {
      return ClipRect(clipBehavior: Clip.hardEdge, child: transformed);
    }

    return ClipRect(
      clipBehavior: Clip.hardEdge,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onScaleStart: (details) {
          _baseScaleFactor = settings.scale;
          _baseRotation = settings.rotation;
          _startFocalPoint = details.focalPoint;

          _scale = _baseScaleFactor;
          _rotation = _baseRotation;
          _offset = settings.offset;
        },
        onScaleUpdate: (details) {
          setState(() {
            // Update scale
            if (details.scale != 1.0) {
              _scale = (_baseScaleFactor * details.scale).clamp(0.5, 3.0);
            }

            // Update rotation
            if (details.rotation != 0.0) {
              _rotation = _baseRotation + details.rotation;
            }

            // Update position (pan)
            if (details.pointerCount == 1) {
              final delta = details.focalPoint - _startFocalPoint;
              _offset = _offset + (delta / 1.h);
              _startFocalPoint = details.focalPoint;
            }

            final newSettings = CanvasPhotoSettingsModel(
              scale: _scale,
              rotation: _rotation,
              offset: _offset,
            );
            widget.onSettingsUpdated?.call(newSettings);
          });
        },
        child: transformed,
      ),
    );
  }
}
