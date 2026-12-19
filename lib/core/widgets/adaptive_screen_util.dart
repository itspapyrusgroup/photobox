import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Skala layar yang menyesuaikan orientasi, sehingga seluruh aplikasi (semua `.h`) bisa landscape maupun portrait.
///
/// - Landscape: desain 1194x834 (iPad Pro 11"), skala = tinggi layar / 834 (SAMA seperti sebelumnya).
/// - Portrait (mis. booth CCTV 1080x1920): desain 834 x (834 * tinggi / lebar). Skala = lebar layar / 834.
///   Tanpa ini, skala tinggi (2,3x di layar 1920 px) membuat dialog, judul, dan tombol lebih lebar dari layar
///   sehingga terpotong.
///
/// Orientasi ditentukan dari ukuran jendela. Saat berganti (mis. jendela awal landscape lalu layar penuh portrait),
/// ScreenUtilInit dibuat ulang dengan desain baru; isi aplikasi dipertahankan (GlobalKey) dan semua widget
/// ditandai untuk dibangun ulang agar memakai skala baru.
class AdaptiveScreenUtil extends StatefulWidget {
  const AdaptiveScreenUtil({super.key, required this.child});

  final Widget child;

  @override
  State<AdaptiveScreenUtil> createState() => _AdaptiveScreenUtilState();
}

class _AdaptiveScreenUtilState extends State<AdaptiveScreenUtil>
    with WidgetsBindingObserver {
  static const _landscapeDesign = Size(1194, 834);
  static const _portraitDesignWidth = 834.0;

  final _childKey = GlobalKey();

  late bool _portrait;
  late Size _design;

  Size? _windowSize() {
    final views = WidgetsBinding.instance.platformDispatcher.views;
    if (views.isEmpty) return null;
    final view = views.first;
    final size = view.physicalSize / view.devicePixelRatio;
    return size.isEmpty ? null : size;
  }

  Size _designFor(Size window) => window.height > window.width
      ? Size(_portraitDesignWidth, _portraitDesignWidth * window.height / window.width)
      : _landscapeDesign;

  @override
  void initState() {
    super.initState();
    final window = _windowSize();
    _portrait = window != null && window.height > window.width;
    _design = window == null ? _landscapeDesign : _designFor(window);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    final window = _windowSize();
    if (window == null) return;
    final portrait = window.height > window.width;
    if (portrait == _portrait) return;

    setState(() {
      _portrait = portrait;
      _design = _designFor(window);
    });
    // Setelah frame dengan ScreenUtilInit baru, tandai semua widget agar dibangun ulang dengan skala baru.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      void mark(Element element) {
        element.markNeedsBuild();
        element.visitChildren(mark);
      }

      (context as Element).visitChildren(mark);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      // Kunci per orientasi: desain baru diterapkan pada inisialisasi yang bersih.
      key: ValueKey(_portrait),
      designSize: _design,
      rebuildFactor: (old, data) {
        // Only rebuild when window height changes because we only use [.h] in the app.
        return old.size.height != data.size.height;
      },
      fontSizeResolver: FontSizeResolvers.height,
      // GlobalKey: isi aplikasi (router, state) tidak hilang saat ScreenUtilInit dibuat ulang.
      child: KeyedSubtree(key: _childKey, child: widget.child),
    );
  }
}
