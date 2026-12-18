import 'package:flutter/material.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';

class PageWrapper extends StatelessWidget {
  const PageWrapper({
    super.key,
    required this.child,
    this.bodyDecoration,
    this.padding,
    this.safeArea = true,
  });

  final Widget child;
  final Decoration? bodyDecoration;
  final EdgeInsetsGeometry? padding;
  final bool? safeArea;

  @override
  Widget build(BuildContext context) {
    final body = Padding(
      padding: padding ?? EdgeInsets.zero,
      child: child,
    );

    // Latar "kertas" polos (konsep Studio Kertas) menggantikan gradien berputar: tenang, foto pelanggan menonjol,
    // dan tidak ada animasi latar yang terus menggambar ulang layar.
    return Scaffold(
      backgroundColor: StudioColors.paper,
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration:
              bodyDecoration ?? const BoxDecoration(color: StudioColors.paper),
          // Material transparan di atas latar: ListTile/InkWell di halaman tetap punya permukaan Material untuk
          // efek sentuh (tanpa ini Flutter memberi peringatan "ListTile ... wrapped in a DecoratedBox").
          child: Material(
            type: MaterialType.transparency,
            child: safeArea == true ? SafeArea(child: body) : body,
          ),
        ),
      ),
    );
  }
}
