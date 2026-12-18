import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';

/// Logo "PAPYRUS" dari potongan kertas pastel yang sedikit miring (meniru logo Papyrus).
class PaperLogo extends StatelessWidget {
  const PaperLogo({super.key, this.tileHeight});

  /// Tinggi satu potongan kertas; default `52.h`.
  final double? tileHeight;

  static const _letters = ['P', 'A', 'P', 'Y', 'R', 'U', 'S'];
  static const _colors = [
    StudioColors.pink,
    StudioColors.lilac,
    StudioColors.sky,
    StudioColors.mint,
    StudioColors.powder,
    StudioColors.butter,
    StudioColors.rose,
  ];
  static const _angles = [-4.0, 3.0, -2.0, 4.0, -3.0, 2.0, -3.0];

  @override
  Widget build(BuildContext context) {
    final height = tileHeight ?? 52.h;
    final width = height * 0.84;

    return Semantics(
      label: 'Papyrus',
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: height * 0.11,
          children: [
            for (var i = 0; i < _letters.length; i++)
              Transform.rotate(
                angle: _angles[i] * 3.14159 / 180,
                child: Container(
                  width: width,
                  height: height,
                  alignment: Alignment.center,
                  color: _colors[i],
                  child: Text(
                    _letters[i],
                    style: StudioText.display(height * 0.66),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Kartu "kertas" pastel yang sedikit miring (dipakai untuk pilihan besar, langkah, info).
class PaperTile extends StatelessWidget {
  const PaperTile({
    super.key,
    required this.child,
    this.color = StudioColors.pink,
    this.angle = 0,
    this.padding,
    this.onTap,
  });

  final Widget child;
  final Color color;

  /// Kemiringan dalam derajat (mis. -1 atau 1).
  final double angle;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(10.h);
    final content = Padding(
      padding: padding ?? EdgeInsets.all(32.h),
      child: child,
    );

    return Transform.rotate(
      angle: angle * 3.14159 / 180,
      child: Material(
        color: color,
        borderRadius: radius,
        child: onTap == null
            ? content
            : InkWell(borderRadius: radius, onTap: onTap, child: content),
      ),
    );
  }
}
